import { expect, test } from "bun:test";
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
