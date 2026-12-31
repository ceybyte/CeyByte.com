import editions from "../content/retail-guides.json";

// For offline previews only. Once imported, the CMS owns the published copy.
export const retailGuides = editions.map(({ translation_key: slug, ...copy }, i) => ({
  id: `retail-${slug}-${copy.locale}`,
  translation_key: slug,
  slug,
  ...copy,
  tags: ["guides"],
  status: "published",
  reading_minutes: 1,
  published_at: Date.UTC(2026, 11, 31) - Math.floor(i / 3) * 1000,
}));
