import { releaseCopy } from "../packages/shared/src/release-copy";
/// <reference types="bun-types" />
// scripts/build-content.ts
// Extracts categories, docs articles, blog posts, and releases from D1 (or fallback fixtures).
// Emits static json into apps/web/.content/{categories,docs,blog,releases}.json for the build pipeline (02-TRD §6).

import { retailGuides } from "./retail-guides";
import stable from "../packages/shared/src/stable.json";
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

import {
  processMarkdown,
  calculateReadingTime,
  extractPlainText,
} from "../packages/shared/src/markdown/index";

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

const ROOT_DIR = resolve(__dirname, "..");
const CONTENT_DIR = resolve(ROOT_DIR, "apps/web/.content");
const FIXTURES_FILE = resolve(CONTENT_DIR, "fixtures.json");

if (!existsSync(CONTENT_DIR)) {
  mkdirSync(CONTENT_DIR, { recursive: true });
}

const args = new Set(process.argv.slice(2));

if (args.has("--if-missing")) {
  const reqFiles = ["categories.json", "docs.json", "blog.json", "releases.json"];
  if (reqFiles.every((f) => existsSync(resolve(CONTENT_DIR, f)))) {
    process.exit(0);
  }
}

const target =
  args.has("--remote") || process.env.CBPOS_REMOTE_BUILD === "1"
    ? "production"
    : args.has("--preview")
      ? "preview"
      : "local";
const db = target === "preview" ? "cbpos-db-preview" : "cbpos-db";
const flags = { local: ["--local"], preview: ["--remote", "--env", "preview"], production: ["--remote"] }[
  target
];

type FallbackData = {
  categories?: unknown[];
  docs?: Array<Record<string, unknown> & { locale?: string }>;
  blog?: Array<Record<string, unknown> & { locale?: string }>;
  releases?: unknown[];
};

let d1Failed = false;

async function queryD1<T>(query: string): Promise<T[] | null> {
  if (d1Failed) return null;
  try {
    const proc = Bun.spawn(
      ["bunx", "wrangler", "d1", "execute", db, ...flags, "--command", query, "--json"],
      {
        cwd: resolve(ROOT_DIR, "apps/api"),
        stdout: "pipe",
        stderr: "pipe",
      },
    );
    const stdout = await new Response(proc.stdout).text();
    const code = await proc.exited;
    if (code !== 0) {
      d1Failed = true;
      return null;
    }

    const parsed = JSON.parse(stdout);
    if (Array.isArray(parsed) && parsed[0]?.results) {
      return parsed[0].results as T[];
    }
    d1Failed = true;
    return null;
  } catch {
    d1Failed = true;
    return null;
  }
}

async function run() {
  console.log(`[build-content] Extracting content for target: ${target}`);

  let fallbackData: FallbackData | null = null;
  if (existsSync(FIXTURES_FILE)) {
    try {
      fallbackData = JSON.parse(readFileSync(FIXTURES_FILE, "utf-8")) as FallbackData;
    } catch {
      // ignore fixture read failure
    }
  }

  // 1. Categories
  const categoriesQuery =
    "SELECT id, slug, parent_id, title_en, title_si, title_ta, description_en, description_si, description_ta, icon, sort_order FROM docs_categories ORDER BY sort_order ASC;";
  const rawCategories = await queryD1(categoriesQuery);
  const categories: unknown[] =
    rawCategories && rawCategories.length > 0 ? rawCategories : (fallbackData?.categories ?? []);

  // 2. Docs Articles (published or non-prod drafts)
  const statusFilter =
    target === "production" ? "WHERE status = 'published'" : "WHERE status IN ('published', 'draft')";
  const docsQuery = `SELECT a.id, a.translation_key, a.locale, a.category_id, c.slug as category_slug, a.slug, a.title, a.summary, a.body_md, a.status, a.sort_order, a.published_at, a.app_version_min, a.created_at, a.updated_at FROM docs_articles a LEFT JOIN docs_categories c ON a.category_id = c.id ${statusFilter} ORDER BY a.sort_order ASC;`;
  const rawDocs = await queryD1<Record<string, unknown> & { locale?: string }>(docsQuery);
  if (target === "production" && (!rawDocs || !rawCategories))
    throw new Error("Could not read the production documentation CMS");
  const docs: Array<Record<string, unknown> & { locale?: string }> =
    rawDocs && (target === "production" || rawDocs.length > 0) ? [...rawDocs] : (fallbackData?.docs ?? []);
  if (target !== "production" && fallbackData?.docs) {
    const presentLocales = new Set(docs.map((d) => d.locale));
    for (const loc of ["en", "si", "ta"]) {
      if (!presentLocales.has(loc)) {
        const missing = fallbackData.docs.filter((d) => d.locale === loc);
        docs.push(...missing);
      }
    }
  }

  const manual = JSON.parse(readFileSync(resolve(ROOT_DIR, "content/user-guide.json"), "utf8")) as Array<{
    id: string;
    title: string;
    summary: string;
    slug: string;
    locale: string;
    category_slug: string;
    body_md: string;
  }>;
  for (const chapter of target === "production" ? [] : manual) {
    const existing = docs.find((d) => d.locale === chapter.locale && d.slug === chapter.slug);
    if (!existing) docs.push(chapter);
    // Mirror the deployment refresh without writing to a developer's local CMS.
    else if (
      target === "local" &&
      existing.id === chapter.id &&
      existing.status === "published" &&
      existing.created_at != null &&
      existing.created_at === existing.updated_at
    ) {
      const { title, summary, body_md } = chapter;
      Object.assign(existing, { title, summary, body_md });
    }
  }
  for (const [slug, title_en, title_si, title_ta] of [
    ["purchasing", "Purchasing", "මිලදී ගැනීම්", "கொள்முதல்"],
    ["customers", "Customer credit", "පාරිභෝගික ණය", "வாடிக்கையாளர் கடன்"],
    ["warranty", "Warranty and repairs", "වගකීම් හා අලුත්වැඩියා", "உத்தரவாதம் மற்றும் பழுது"],
    ["reports", "Reports", "වාර්තා", "அறிக்கைகள்"],
    ["administration", "Staff and permissions", "කාර්ය මණ්ඩලය සහ අවසර", "பணியாளர்கள் மற்றும் அனுமதிகள்"],
  ]) {
    if (!categories.some((c) => (c as { slug: string }).slug === slug))
      categories.push({
        id: "manual-" + slug,
        slug,
        title_en,
        title_si,
        title_ta,
        sort_order: 100 + categories.length,
        icon: "BookOpen",
      });
  }
  // 4. Releases
  const releasesQuery =
    "SELECT id, version, channel, min_os, release_date, exe_url as download_url, notes_md as changelog, min_version, exe_size, exe_sha256 as sha256, is_latest, is_yanked, published_at FROM releases WHERE is_yanked = 0 ORDER BY published_at DESC;";
  const rawReleases = await queryD1<typeof stable>(releasesQuery);
  const current = rawReleases?.find((r) => r.channel === "stable" && r.is_latest && !r.is_yanked);
  if (
    target === "production" &&
    (!current || !/^[a-f0-9]{64}$/.test(current.sha256) || !/^\d+\.\d+\.\d+$/.test(current.version))
  ) {
    throw new Error("Missing production stable release. Sync releases before deployment.");
  }
  const releases = current && current.version !== "0.0.0-dev" ? rawReleases : [stable];

  // Prefer published editorial translations. Only supplement a source that is in this build.
  type Row = Record<string, unknown> & { locale?: string };
  type Copy = { title: string; lead: string; body: string; sections?: string[]; screen?: string };
  function localize(rows: Row[], kind: "docs" | "blog") {
    for (const locale of ["si", "ta"]) {
      const translations = JSON.parse(
        readFileSync(resolve(ROOT_DIR, "content/articles." + locale + ".json"), "utf8"),
      ) as Record<string, Copy>;
      for (const original of rows.filter((r) => r.locale === "en")) {
        const slug = String(original.slug);
        const copy = translations[slug];
        if (
          !copy ||
          Boolean(copy.screen) !== (kind === "blog") ||
          rows.some(
            (r) => r.locale === locale && r.slug === slug && r.category_slug === original.category_slug,
          )
        )
          continue;
        const body = [copy.body];
        for (const ref of copy.sections ?? []) {
          const [chapter, indices] = ref.split(":");
          const source = manual.find((m) => m.locale === locale && m.slug === chapter);
          if (!source || !indices) throw new Error("Missing translated guide: " + ref);
          const parts = source.body_md.split(/^## /m).slice(1);
          for (const index of indices.split(",")) {
            const section = parts[Number(index)]?.trim();
            if (!section) throw new Error("Missing translated section: " + ref);
            body.push("## " + section);
          }
        }
        rows.push({
          ...original,
          id: original.id + "-" + locale,
          locale,
          title: copy.title,
          summary: copy.lead,
          excerpt: copy.lead,
          body_md: body.join("\n\n"),
          cover_image_key: copy.screen,
          cover_alt: copy.title,
          seo_title: copy.title,
          seo_description: copy.lead,
          reading_minutes: null,
        });
      }
    }
  }
  if (target !== "production") localize(docs, "docs");
  const stableBuild = current && current.version !== "0.0.0-dev" ? current : stable;
  for (const doc of docs) {
    for (const key of ["body_md", "bodyMd", "summary", "title"]) {
      if (typeof doc[key] === "string")
        doc[key] = releaseCopy(doc[key], stableBuild, doc.category_slug !== "release-notes");
    }
  }
  // 3. Blog Posts (Strict schedule enforcement: future scheduled posts must never be included in production)
  const nowMs = Date.now();
  const blogStatusFilter =
    target === "production"
      ? "WHERE (status = 'published' AND (published_at IS NULL OR published_at <= " +
        nowMs +
        ")) OR (status = 'scheduled' AND published_at <= " +
        nowMs +
        ")"
      : "WHERE status IN ('published', 'draft', 'scheduled')";
  const blogQuery = `SELECT id, translation_key, locale, slug, title, excerpt, body_md, body_hast, toc_json, cover_image_key, cover_alt, og_image_key, tags, status, reading_minutes, seo_title, seo_description, published_at, created_at, updated_at FROM blog_posts ${blogStatusFilter} ORDER BY published_at DESC;`;
  const rawBlog = await queryD1<Record<string, unknown> & { locale?: string }>(blogQuery);
  if (target === "production" && rawBlog === null)
    throw new Error("Cannot read production blog posts from D1");
  const blogPool: Array<Record<string, unknown> & { locale?: string }> = rawBlog ?? [
    ...(fallbackData?.blog ?? []),
    ...retailGuides,
  ];

  // Offline development only. A successful CMS query, even an empty list, is authoritative.
  const founder = { name: "Akash Hasendra", url: "https://github.com/HMAHD" };
  const articles = [
    ...[
      "customer-credit",
      "second-billing-counter",
      "supplier-warranty-returns",
      "encrypted-shop-backups",
      "profit-and-stock-value",
      "scanner-and-printer",
      "pharmacy-batch-setup",
    ].map((slug, index) => ({ slug, tags: ["guides"], hour: 3, publishedAt: 1798426800000 + index * 60000 })),
    {
      slug: "why-i-built-cb-pos",
      tags: ["stories"],
      hour: 17,
    },
    { slug: "close-a-cash-drawer", tags: ["guides"], hour: 16 },
    { slug: "buy-by-the-carton-sell-by-the-piece", tags: ["guides"], hour: 16 },
    ...["recover-an-unfinished-bill", "daily-price-board", "expiry-order-at-checkout"].map((slug) => ({
      slug,
      tags: ["guides", "releases"],
      hour: 0,
    })),
  ];
  for (const articleInfo of rawBlog === null ? articles : []) {
    const { slug, tags, hour } = articleInfo;
    if (blogPool.some((post) => post.locale === "en" && post.slug === slug)) continue;
    const article = readFileSync(resolve(ROOT_DIR, "content/blog", slug + ".md"), "utf8");
    const [heading, ...paragraphs] = article.trim().split("\n\n");
    blogPool.push({
      id: "guide-" + slug,
      translation_key: slug,
      locale: "en",
      slug,
      title: heading!.replace(/^# /, ""),
      excerpt: paragraphs[0],
      cover_image_key: article.match(/!\[[^\]]*\]\((\/pos\/[a-z0-9_-]+\.png)\)/i)?.[1],
      body_md: paragraphs.slice(1).join("\n\n"),
      tags,
      status: "published",
      published_at: "publishedAt" in articleInfo ? articleInfo.publishedAt : Date.UTC(2026, 11, 27, hour),
    });
  }

  // Filter out any future scheduled posts if using fixtures in production
  const filteredBlog =
    target === "production"
      ? blogPool.filter((p) => {
          if (p.status === "scheduled" || p.status === "published") {
            if (p.published_at && typeof p.published_at === "number" && p.published_at > nowMs) {
              return false;
            }
          }
          return p.status === "published" || p.status === "scheduled";
        })
      : blogPool;

  if (target !== "production") localize(filteredBlog, "blog");
  // Process markdown AST and TOC for each blog post
  const blog = [];
  for (const raw of filteredBlog) {
    const bodyMd = releaseCopy(String(raw.body_md || raw.bodyMd || ""), stableBuild, false);
    const locale = String(raw.locale || "en");
    const proc = await processMarkdown(bodyMd, { locale });
    const plain = extractPlainText(bodyMd);
    const readingMinutes = Number(raw.reading_minutes || raw.readingMinutes) || calculateReadingTime(plain);

    let tags: string[] = [];
    if (Array.isArray(raw.tags)) {
      tags = raw.tags as string[];
    } else if (typeof raw.tags === "string") {
      try {
        const parsedTags = JSON.parse(raw.tags);
        tags = Array.isArray(parsedTags) ? parsedTags : [raw.tags];
      } catch {
        tags = raw.tags
          .split(",")
          .map((t) => t.trim())
          .filter(Boolean);
      }
    }

    blog.push({
      id: raw.id,
      translationKey: raw.translation_key || raw.translationKey,
      translation_key: raw.translation_key || raw.translationKey,
      locale,
      slug: raw.slug,
      title: raw.title,
      author: raw.translation_key === "why-i-built-cb-pos" ? founder : raw.author,
      excerpt: raw.excerpt,
      bodyMd,
      body_md: bodyMd,
      html: proc.html,
      bodyHast: proc.html,
      body_hast: proc.html,
      toc: proc.toc,
      tocJson: proc.toc,
      toc_json: proc.toc,
      coverImageKey: raw.cover_image_key || raw.coverImageKey || null,
      cover_image_key: raw.cover_image_key || raw.coverImageKey || null,
      coverAlt: raw.cover_alt || raw.coverAlt || null,
      cover_alt: raw.cover_alt || raw.coverAlt || null,
      ogImageKey: raw.og_image_key || raw.ogImageKey || null,
      og_image_key: raw.og_image_key || raw.ogImageKey || null,
      tags,
      status: raw.status || "published",
      readingMinutes,
      reading_minutes: readingMinutes,
      seoTitle: raw.seo_title || raw.seoTitle || null,
      seoDescription: raw.seo_description || raw.seoDescription || null,
      publishedAt: raw.published_at || raw.publishedAt || null,
      published_at: raw.published_at || raw.publishedAt || null,
      createdAt: raw.created_at || raw.createdAt || null,
      updatedAt: raw.updated_at || raw.updatedAt || null,
    });
  }

  writeFileSync(resolve(CONTENT_DIR, "categories.json"), JSON.stringify(categories, null, 2) + "\n");
  writeFileSync(resolve(CONTENT_DIR, "docs.json"), JSON.stringify(docs, null, 2) + "\n");
  writeFileSync(resolve(CONTENT_DIR, "blog.json"), JSON.stringify(blog, null, 2) + "\n");
  writeFileSync(resolve(CONTENT_DIR, "releases.json"), JSON.stringify(releases, null, 2) + "\n");

  console.log(`[build-content] Emitted:
  - categories.json (${categories.length} entries)
  - docs.json (${docs.length} entries)
  - blog.json (${blog.length} entries)
  - releases.json (${releases.length} entries)`);
}

run().catch((err) => {
  console.error("[build-content] Error:", err);
  process.exit(1);
});
