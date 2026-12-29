"""Refresh seeded chapters only. Never recreate deleted articles or replace CMS edits."""
import json
from pathlib import Path

def quote(text):
    return "'" + text.replace("'", "''") + "'"

for chapter in json.loads((Path(__file__).resolve().parents[1] / 'content/user-guide.json').read_text()):
    assert chapter['id'].startswith('manual-')
    fields = ', '.join(key + '=' + quote(chapter[key]) for key in ('title', 'summary', 'body_md'))
    print(f"UPDATE docs_articles SET {fields} WHERE id={quote(chapter['id'])} "
          "AND status='published' AND created_at=updated_at;")
