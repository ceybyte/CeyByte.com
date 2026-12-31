import { expect, test } from "bun:test";
import { blogModifiedAt, getBlogPostBySlug } from "@/features/blog/source";
import sitemap from "@/app/sitemap";
import { getArticles } from "@/features/docs/source";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "./metadata";

test("each advertised translation links back to its own canonical URL", () => {
  const entries = sitemap();
  const urls = new Set(entries.map(({ url }) => url));
  expect(urls.size).toBe(entries.length);
  for (const { url, alternates } of entries) {
    const pathname = new URL(url).pathname;
    expect(pathname).not.toMatch(/^\/\w+\/(login|dashboard|feedback\/new)\//);
    expect(pathname.endsWith("/")).toBe(true);
    const locale = pathname.split("/")[1]!;
    const path = pathname.slice(locale.length + 1, -1) || "/";
    const meta = buildMetadata({ locale, path, title: "CB POS", description: "Test" });
    expect(meta.alternates?.canonical).toBe(url);
    expect(meta.alternates?.languages).toEqual(alternates?.languages);
    for (const target of Object.values(alternates?.languages ?? {}))
      expect(urls.has(String(target))).toBe(true);
  }
});

test("localized download pages and all guide chapters are discoverable", () => {
  const paths = new Set(sitemap().map(({ url }) => new URL(url).pathname));
  for (const locale of routing.locales) {
    expect(paths.has(`/${locale}/download/`)).toBe(true);
    for (const article of getArticles("en")) {
      expect(paths.has(`/${locale}/docs/${article.categorySlug}/${article.slug}/`)).toBe(true);
    }
  }
});

test("blog URLs use the individual translation's timestamp, never the build date", () => {
  expect(blogModifiedAt({ publishedAt: 2000, updatedAt: 1000 })).toBe("1970-01-01T00:00:02.000Z");
  expect(blogModifiedAt({ publishedAt: 1000, updatedAt: 3000 })).toBe("1970-01-01T00:00:03.000Z");
  expect(blogModifiedAt({ updatedAt: "invalid" })).toBeUndefined();
  for (const entry of sitemap()) {
    const [, locale, section, slug] = new URL(entry.url).pathname.split("/");
    if (section !== "blog" || !slug) continue;
    const post = getBlogPostBySlug(slug, locale);
    expect(post).toBeDefined();
    expect(entry.lastModified).toBe(blogModifiedAt(post!));
  }
});
