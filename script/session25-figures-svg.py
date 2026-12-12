"""Draw the Tricot menu of R-Instat as SVG for session 25.

    25/rinstat-tricot-menu.svg

The menu labels are copied from the R-Instat source (instat/frmMain.Designer.vb,
IDEMSInternational/R-Instat, commit cfc96bf, 8 Dec 2026). They are the words
of the R-Instat interface, which is in English, so the figure is not
translated. The right column names the R function each dialog runs, read
from the dialog code. Run from the repository root:
    python3 script/session25-figures-svg.py
"""
import os

out = os.path.abspath('assets/img/figures/25')
os.makedirs(out, exist_ok=True)
GREEN, MID, LIGHT, INK, GREY = '#34512f', '#5f7f58', '#e6ede3', '#18231a', '#666666'

MENU = [
    ('Import from ClimMob...', 'ClimMobTools::getDataCM()'),
    (None, None),
    ('Examine Data', ''),
    ('Tidy Data', ''),
    ('Transform and Define as Tricot...', ''),
    ('Define as Tricot...', ''),
    (None, None),
    ('Describe', ''),
    ('   Traits...', ''),
    ('   Correlations...', 'gosset::kendallTau()'),
    ('Model (Plackett-Luce)', ''),
    ('   No Covariates...', 'PlackettLuce()'),
    ('   Tree...', 'PlackettLuce::pltree()'),
    ('   Model (One Covariate)...', 'PlackettLuce::pladmm()'),
    ('   Model (General)...', 'PlackettLuce::pladmm()'),
]


def esc(s):
    return s.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')


def text(x, y, s, size=24, weight='normal', fill=INK, anchor='start', mono=False):
    fam = "'DejaVu Sans Mono', monospace" if mono else 'Inter, Arial, sans-serif'
    return (f'<text x="{x}" y="{y}" font-family="{fam}" font-size="{size}" font-weight="{weight}" '
            f'fill="{fill}" text-anchor="{anchor}" xml:space="preserve">{esc(s)}</text>')


ROW = 42
h = 120 + sum(14 if m is None else ROW for m, _ in MENU) + 30
b = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1090 {h}" width="1090" height="{h}">']
# menu bar
b.append(f'<rect x="10" y="10" width="1070" height="56" rx="10" fill="#f3f4f2" stroke="#b8bdb6" stroke-width="2"/>')
x = 34
# a subset of the menu bar, enough to place the Tricot menu
for item in ['File', 'Edit', 'Prepare', 'Describe', 'Model', 'Climatic', 'Tricot', 'Help']:
    w = 22 + 13 * len(item)
    if item == 'Tricot':
        b.append(f'<rect x="{x - 12}" y="18" width="{w}" height="40" rx="8" fill="{GREEN}"/>')
        b.append(text(x, 46, item, 24, 'bold', '#ffffff'))
        tab = (x - 12, w)
    else:
        b.append(text(x, 46, item, 24, 'normal', GREY))
    x += w + 12
# drop-down, anchored left so the R functions fit on its right
tx = 40
y0 = 80
b.append(f'<path d="M{tab[0] + tab[1] / 2} 58 L{tab[0] + tab[1] / 2} 70 L{tx + 280} 70 L{tx + 280} {y0}" fill="none" stroke="{GREEN}" stroke-width="2"/>')
dh = h - y0 - 20
b.append(f'<rect x="{tx}" y="{y0}" width="560" height="{dh}" rx="10" fill="#ffffff" stroke="#b8bdb6" stroke-width="2"/>')
y = y0 + 10
for label, fn in MENU:
    if label is None:
        b.append(f'<line x1="{tx + 16}" y1="{y + 7}" x2="{tx + 544}" y2="{y + 7}" stroke="#d5ddd2" stroke-width="2"/>')
        y += 14
        continue
    head = not label.startswith('   ')
    b.append(text(tx + 24, y + 30, label, 23, 'bold' if head and not label.endswith('...') else 'normal', INK))
    if fn:
        b.append(f'<line x1="{tx + 560}" y1="{y + 22}" x2="{tx + 640}" y2="{y + 22}" stroke="{MID}" stroke-width="2"/>')
        b.append(f'<rect x="{tx + 640}" y="{y + 2}" width="{20 + 14 * len(fn)}" height="40" rx="8" fill="{LIGHT}"/>')
        b.append(text(tx + 652, y + 30, fn, 22, 'normal', GREEN, mono=True))
    y += ROW
b.append('</svg>')
open(os.path.join(out, 'rinstat-tricot-menu.svg'), 'w', encoding='utf-8').write('\n'.join(b) + '\n')
print('ok')
