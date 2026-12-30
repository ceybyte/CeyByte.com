"""Refresh published seed content without touching CMS edits or deleted articles."""
import json
from pathlib import Path


def quote(text):
    return "'" + text.replace("'", "''") + "'"


for chapter in json.loads((Path(__file__).resolve().parents[1] / 'content/user-guide.json').read_text()):
    if not chapter['id'].startswith('manual-'):
        raise ValueError("Expected a manual chapter")
    values = ', '.join(quote(chapter[key]) for key in ('title', 'summary', 'body_md'))
    # Keep the seed timestamps for future syncs. Skip identical rows on content rebuilds.
    print(f"UPDATE docs_articles SET (title, summary, body_md) = ({values}) "
          f"WHERE id={quote(chapter['id'])} AND status='published' AND created_at=updated_at "
          f"AND (title, summary, body_md) <> ({values});")
