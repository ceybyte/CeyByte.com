import { shopKeys } from "@/components/features/shops";
// Static sitemap generated at build time covering all known routes × 3 locales.
export const dynamic = "force-static";

import type { MetadataRoute } from "next";
import { getArticles } from "@/features/docs/source";
import { getAllBlogSlugs, getBlogPostBySlug, blogModifiedAt } from "@/features/blog/source";
import { routing } from "@/i18n/routing";

const SITE_URL = process.env.NEXT_PUBLIC_SITE_URL ?? "https://ceybyte.com";

const STATIC_PATHS = [
  "/",
  "/map/",
  "/roadmap/",
  "/demo/",
  "/features/",
  ...shopKeys.map((shop) => "/features/" + shop + "/"),
  "/docs/",
  "/docs/shortcuts/print/",
  "/releases/",
  "/feedback/",
  "/donate/",
  "/blog/",
  "/download/",
  "/legal/eula/",
  "/legal/terms/",
  "/legal/privacy/",
  "/legal/tax-disclaimer/",
  "/legal/data-safety/",
  "/legal/cookies/",
];

export default function sitemap(): MetadataRoute.Sitemap {
  const paths = new Set(STATIC_PATHS);
  // Match the static parameters exported by the article and blog routes.
  for (const article of getArticles("en")) {
    paths.add(`/docs/${article.categorySlug}/${article.slug}/`);
  }
  for (const { slug } of getAllBlogSlugs()) paths.add(`/blog/${slug}/`);

  return Array.from(paths).flatMap((path) => {
    const languages = Object.fromEntries(
      routing.locales.map((locale) => [locale, `${SITE_URL}/${locale}${path}`]),
    );
    languages["x-default"] = `${SITE_URL}/en${path}`;
    const slug = path.match(/^\/blog\/([^/]+)\/$/)?.[1];
    return routing.locales.map((locale) => {
      const post = slug ? getBlogPostBySlug(slug, locale) : undefined;
      return {
        url: `${SITE_URL}/${locale}${path}`,
        lastModified: post ? blogModifiedAt(post) : undefined,
        alternates: { languages },
      };
    });
  });
}
