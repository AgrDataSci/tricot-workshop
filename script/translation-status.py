"""Report which translations are missing or behind their English source.

Each translated file names its English source and the commit it was
translated from in its front matter, for example

    source: slides/01-workshop-objectives.qmd
    source-commit: 7df7d00
    translation: draft

Run from the repository root: python3 script/translation-status.py
A file is "behind" when its source changed after source-commit.
"""
import glob, re, subprocess

LANGS = ['fr', 'es', 'pt', 'sw', 'nb']
SOURCES = ['index.qmd'] + sorted(glob.glob('slides/[0-9]*.qmd'))


def front(path):
    text = open(path, encoding='utf-8').read()
    m = re.match(r'---\n(.*?)\n---', text, re.S)
    meta = {}
    for line in (m.group(1).splitlines() if m else []):
        k, _, v = line.partition(':')
        if v and not line.startswith(' '):
            meta[k.strip()] = v.strip().strip('"')
    return meta


def changed_since(src, commit):
    out = subprocess.run(['git', 'log', '--format=%h', f'{commit}..HEAD', '--', src],
                         capture_output=True, text=True)
    return [c for c in out.stdout.split() if c]


for lang in LANGS:
    print(f'\n{lang}')
    for src in SOURCES:
        path = f'{lang}/{src}'
        try:
            meta = front(path)
        except FileNotFoundError:
            print(f'  missing  {src}')
            continue
        status = meta.get('translation', 'draft')
        commit = meta.get('source-commit')
        if not commit:
            print(f'  {status:8} {src} (no source-commit)')
            continue
        later = changed_since(src, commit)
        note = f'behind by {len(later)} commit(s)' if later else 'current'
        print(f'  {status:8} {src} {note}')
