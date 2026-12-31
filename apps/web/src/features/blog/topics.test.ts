import { expect, test } from "bun:test";
import { getBlogPosts, getRelatedPosts } from "./source";
import { chapterExamples, taskLinks } from "./topics";
import editions from "../../../../../content/retail-guides.json";

test("each retail question has a route from documentation and a related follow-up", () => {
  const examples = Object.values(chapterExamples).flat();
  for (const { translation_key: key } of editions) {
    expect(examples).toContain(key);
    expect(taskLinks(key).length).toBeGreaterThan(0);
    expect(taskLinks(key)).not.toContain(key);
  }
});

test("recommendations stay local, unique and relevant when translations are published", () => {
  for (const locale of ["en", "si", "ta"]) {
    const posts = getBlogPosts(locale);
    for (const post of posts) {
      const related = getRelatedPosts(post.slug, post.tags, locale, 3);
      expect(new Set(related.map((p) => p.slug)).size).toBe(related.length);
      expect(related.every((p) => p.locale === locale && p.slug !== post.slug)).toBe(true);
      const next = taskLinks(post.translationKey).find((key) => posts.some((p) => p.translationKey === key));
      if (next) expect(related[0]?.translationKey).toBe(next);
    }
  }
});
