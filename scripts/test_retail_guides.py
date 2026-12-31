"""Exercise the one-time retail article import on an isolated SQLite database."""
import json
import sqlite3
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MIGRATIONS = ROOT / "apps/api/drizzle"
SEED = MIGRATIONS / "0010_retail_guides.sql"
UPDATE = MIGRATIONS / "0011_cbpos_answers.sql"


class RetailGuides(unittest.TestCase):
    def setUp(self):
        db = sqlite3.connect(":memory:")
        self.addCleanup(db.close)
        db.row_factory = sqlite3.Row
        for path in sorted(MIGRATIONS.glob("*.sql")):
            if path > SEED:
                break
            db.executescript(path.read_text(encoding="utf-8"))

        self.db = db

    def test_preserve_cms_changes(self):
        db = self.db
        db.execute("UPDATE blog_posts SET excerpt='Custom' WHERE id='retail-choose-free-pos-en'")
        db.execute("UPDATE blog_posts SET status='draft' WHERE id='retail-choose-free-pos-si'")
        db.execute("UPDATE blog_posts SET updated_at=created_at+1 WHERE id='retail-choose-free-pos-ta'")
        query = "SELECT * FROM blog_posts WHERE slug='choose-free-pos' ORDER BY locale"
        original = db.execute(query).fetchall()
        db.executescript(UPDATE.read_text(encoding="utf-8"))
        self.assertEqual(db.execute(query).fetchall(), original)

    def test_import(self):
        db = self.db
        update = UPDATE.read_text(encoding="utf-8")
        db.executescript(update)
        db.executescript(update)

        editions = json.loads((ROOT / "content/retail-guides.json").read_text(encoding="utf-8"))
        groups = {}
        for item in editions:
            slug, locale = item["translation_key"], item["locale"]
            groups.setdefault(slug, set()).add(locale)
            row = db.execute("SELECT * FROM blog_posts WHERE slug=? AND locale=?", (slug, locale)).fetchone()
            self.assertIsNotNone(row)
            self.assertEqual(row["status"], "published")
            for field, value in item.items():
                self.assertEqual(row[field], value)
            self.assertIn("CB POS", row["excerpt"])
            self.assertRegex(row["body_md"], rf"CB POS.*\]\(/{locale}/(demo|download)/\)$")
            self.assertIn(f"](/{locale}/", row["body_md"])
            self.assertTrue((ROOT / "apps/web/public" / row["cover_image_key"].lstrip("/")).is_file())
        self.assertEqual(len(editions), 45)
        self.assertEqual(len(groups), 15)
        for languages in groups.values():
            self.assertEqual(languages, {"en", "si", "ta"})

        before = db.execute("SELECT count(*) FROM blog_posts").fetchone()[0]
        key = ("choose-free-pos", "si")
        db.execute("UPDATE blog_posts SET title='Edited', status='draft' WHERE slug=? AND locale=?", key)
        db.executescript(SEED.read_text(encoding="utf-8"))
        row = db.execute("SELECT title,status FROM blog_posts WHERE slug=? AND locale=?", key).fetchone()
        self.assertEqual(tuple(row), ("Edited", "draft"))
        self.assertEqual(db.execute("SELECT count(*) FROM blog_posts").fetchone()[0], before)


if __name__ == "__main__":
    unittest.main()
