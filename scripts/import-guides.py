"""Run python3 scripts/import-guides.py ../CB-POS after a guide release."""
import html, json, re, shutil, sys
from pathlib import Path

root = Path(__file__).resolve().parents[1]
project = Path(sys.argv[1])
version = re.search(r'^version\s*=\s*"([0-9]+\.[0-9]+\.[0-9]+)"', (project / "pyproject.toml").read_text(), re.M)[1]
if len(sys.argv)>2 and version!=sys.argv[2]:
    raise ValueError("The guide version does not match the release")
docs = project / 'docs'
source = docs / 'user_guide'
public = root / 'apps/web/public/guides'
public.mkdir(exist_ok=True)
topics = 'getting-started getting-started cashiering cashiering products-inventory products-inventory purchasing customers products-inventory warranty receipts reports administration hardware backup-restore cashiering troubleshooting'.split()
slugs = 'setup-wizard dashboard checkout shifts product-catalog stock-control purchase-orders credit-and-loyalty pricing warranty-claims invoices reports users-and-roles settings network-and-backup workflows troubleshooting'.split()

def clean(text):
    return ' '.join(html.unescape(re.sub('<[^>]*>', ' ', text)).split()).replace('{{VERSION}}',version)

articles = []
for lang in ('en','si','ta'):
    pdf = docs / ('UserGuide' + ('' if lang == 'en' else '_'+lang) + '.pdf')
    if not pdf.read_bytes().startswith(b'%PDF-'):
        raise ValueError(f'Invalid guide: {lang}')
    raw = '\n'.join(p.read_text() for p in sorted((source/lang).glob('chapters*.html')))
    chapters = re.split(r'<section[^>]*id="ch-([0-9]+)"[^>]*>',raw)[1:]
    assert len(chapters)==34, lang
    for num,chapter in zip(chapters[::2],chapters[1::2]):
        idx=int(num)-1
        title=clean(re.search(r'<h[12][^>]*>(.*?)</h[12]>',chapter,re.S)[1])
        chapter=re.split('</h[12]>',chapter,maxsplit=1)[1]
        chapter=re.sub(r'\s+',' ',chapter)
        chapter=re.sub(r'<(figure|svg|style|script)\b.*?</\1>|<p class="ch-quote">.*?</p>','',chapter,flags=re.S)
        chapter=re.sub(r'<h[234][^>]*>',r'\n## ',chapter)
        chapter=re.sub(r'<li[^>]*>',r'\n- ',chapter)
        chapter=re.sub(r'</t[dh]>', ' / ', chapter)
        chapter=re.sub(r'</(?:p|h[234]|tr|li|div|aside|section)>|<br\s*/?>','\n',chapter)
        lines=[clean(line).rstrip(' /') for line in chapter.split('\n')]
        lines=[line for line in lines if line and not line.isdigit() and '{{' not in line]
        slug=slugs[idx]
        articles.append(dict(id='manual-'+slug+'-'+lang,translation_key='manual-'+slug,locale=lang,category_slug=topics[idx],slug=slug,title=title,summary=next((x for x in lines if len(x)>55),title)[:180],body_md='\n\n'.join(lines),status='published',sort_order=100+idx))
if len(set(a['id'] for a in articles))!=51:
    raise ValueError("Expected 17 distinct chapters per language")
for lang in ('en','si','ta'):
    pdf = docs / ('UserGuide' + ('' if lang == 'en' else '_'+lang) + '.pdf')
    shutil.copyfile(pdf,public/(lang+'.pdf'))
(root/'content/user-guide.json').write_text(json.dumps(articles,ensure_ascii=False,indent=2)+'\n')

(root/'apps/web/src/lib/guide-version.json').write_text('{ "version": "' + version + '" }\n')
