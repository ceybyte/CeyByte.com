"""Run python3 scripts/test_guides.py against an isolated copy of the website schema."""
import json
from pathlib import Path
import sqlite3
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]


class GuideSync(unittest.TestCase):
    def test_refresh(self):
        db = sqlite3.connect(':memory:')
        self.addCleanup(db.close)
        for migration in sorted((ROOT / 'apps/api/drizzle').glob('*.sql')):
            db.executescript(migration.read_text())
        sql = subprocess.check_output([sys.executable, ROOT / 'scripts/guide-updates.py'], text=True)
        db.execute("UPDATE docs_articles SET title='CMS', updated_at=created_at+1 WHERE id='manual-pricing-en'")
        db.execute("UPDATE docs_articles SET status='draft' WHERE id='manual-settings-si'")
        db.execute("DELETE FROM docs_articles WHERE id='manual-checkout-ta'")
        protected = "SELECT * FROM docs_articles WHERE id IN ('manual-pricing-en','manual-settings-si','manual-checkout-ta') ORDER BY id"
        before = db.execute(protected).fetchall()
        self.assertEqual(len(before), 2)
        db.executescript(sql)
        self.assertEqual(db.execute(protected).fetchall(), before)
        self.assertEqual(db.execute("SELECT body_md FROM docs_articles WHERE id='manual-checkout-en'").fetchone()[0],
                         next(c['body_md'] for c in self.chapters() if c['id']=='manual-checkout-en'))
        changes = db.total_changes
        db.executescript(sql)
        self.assertEqual(db.total_changes, changes)

    def chapters(self):
        return json.loads((ROOT / 'content/user-guide.json').read_text())

    def test_localized_assets(self):
        public = ROOT / 'apps/web/public'
        for locale in ('en', 'si', 'ta'):
            chapters = {c['slug']: c['body_md'] for c in self.chapters() if c['locale'] == locale}
            self.assertEqual(len(chapters), 17)
            with (public / 'guides' / (locale + '.pdf')).open('rb') as pdf:
                self.assertEqual(pdf.read(5), b'%PDF-')
            for slug, screen in [('checkout','04_pos_checkout'), ('pricing','27_pricelists'), ('settings','40_settings_receipt')]:
                path = f'pos/{locale}-{screen}.png'
                self.assertIn('/'+path, chapters[slug])
                self.assertTrue((public / path).is_file())
            self.assertIn('Enter', chapters['checkout'])
            self.assertIn({'en':'filter by status', 'si':'තත්ත්වය අනුව', 'ta':'நிலைப்படி'}[locale], chapters['pricing'])


if __name__ == '__main__':
    unittest.main()
