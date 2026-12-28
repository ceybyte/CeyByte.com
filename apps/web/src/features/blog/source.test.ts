import { expect, test } from "bun:test";
import { getBlogPosts, getBlogPostBySlug } from "./source";

test("published articles have localized titles and copy in each language", () => {
  for (const article of getBlogPosts("en")) {
    for (const locale of ["si", "ta"]) {
      const translated = getBlogPostBySlug(article.slug, locale);
      const script = locale === "si" ? /[඀-෿]/ : /[஀-௿]/;
      expect(translated?.locale).toBe(locale);
      expect(translated?.title).toMatch(script);
      expect(translated?.excerpt).toMatch(script);
      expect(translated?.bodyMd).toMatch(script);
    }
  }
});
