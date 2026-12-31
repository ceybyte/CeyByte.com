import { writeFileSync } from "node:fs";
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

// One-time seed migration. Never rewrite it after deployment.
export function seedSQL() {
  const sql = (value: string) => "'" + value.replaceAll("'", "''") + "'";
  const statements = retailGuides.map(({ published_at, tags, ...copy }, index) => {
    const data = { ...copy, tags: JSON.stringify(tags) };
    const values = Object.values(data).map((v) => (typeof v === "number" ? v : sql(v)));
    const stamp = "unixepoch() * 1000 - " + Math.floor(index / 3);
    return `INSERT INTO blog_posts (${Object.keys(data).join(",")},published_at,created_at,updated_at)
VALUES (${values.join(",")},${stamp},${stamp},${stamp})
ON CONFLICT DO NOTHING;`;
  });
  return (
    "-- Retail guides. Preserve matching drafts, translations and edited posts.\n" +
    statements.join("\n\n") +
    "\n"
  );
}
if (import.meta.main)
  writeFileSync(new URL("../apps/api/drizzle/0010_retail_guides.sql", import.meta.url), seedSQL());
