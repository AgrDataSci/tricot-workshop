"""Redraw Fig. 4A and 4B of Moyo et al. (2021) as SVG, so the text is large and translatable.

Plackett-Luce estimates (log-worth) of boiled sweetpotato genotypes in Ghana, from
central tasting (A) and home tasting (B), with their intervals and the letters of
the paper. The values were read from the published figure at about +/- 0.02 on
the log-worth scale (118 px per unit), not recomputed. Order, letters and
genotype names follow the paper.

Moyo et al. (2021) Front. Sustain. Food Syst. https://doi.org/10.3389/fsufs.2021.620363

Run from the repository root:
    python3 script/moyo-fig4.py
Writes assets/img/figures/04/moyo-fig4ab.svg and moyo-fig4ab.<lang>.svg.
"""
from xml.sax.saxutils import escape

OUT = 'assets/img/figures/04/moyo-fig4ab'
INK, GRY, OPT = '#18231a', '#4b5a4e', '#1b9e77'
FONT = "font-family=\"Inter, 'Helvetica Neue', Arial, sans-serif\""

# genotype, central (est, lo, hi, letters), home (est, lo, hi, letters)
ROWS = [
    ('PG17136-N1', (0.36, 0.03, 0.71, 'a'), (1.04, 0.10, 1.97, 'a')),
    ('SARI-Nan', (0.01, -0.22, 0.23, 'ab'), (-0.05, -0.65, 0.54, 'abc')),
    ('SARI-Nyumingre (Obare)', (0.00, -0.22, 0.22, 'ab'), (0.00, -0.62, 0.62, 'abc')),
    ('PG17305-N1', (-0.21, -0.53, 0.11, 'bc'), (-0.22, -1.10, 0.68, 'abc')),
    ('CIP442162', (-0.25, -0.58, 0.07, 'bcd'), (0.32, -0.52, 1.18, 'abc')),
    ('PG17362-N1', (-0.42, -0.76, -0.10, 'cdef'), (0.11, -0.81, 1.03, 'abc')),
    ('CRI-Ligri', (-0.43, -0.65, -0.22, 'cde'), (-0.65, -1.25, -0.06, 'c')),
    ('PG17265-N1', (-0.45, -0.77, -0.13, 'cdef'), (-0.63, -1.49, 0.23, 'c')),
    ('PGN16021-39', (-0.52, -0.84, -0.20, 'cdef'), (-0.67, -1.53, 0.20, 'c')),
    ('PGN16024-28', (-0.58, -0.89, -0.27, 'cdef'), (-0.45, -1.39, 0.49, 'bc')),
    ('PGN14011-24', (-0.59, -0.91, -0.27, 'cdef'), (-1.06, -2.16, 0.04, 'c')),
    ('PGN16092-6', (-0.62, -0.94, -0.29, 'cdef'), (-0.39, -1.34, 0.54, 'bc')),
    ('PGN16130-4', (-0.64, -0.94, -0.33, 'cdef'), (-0.44, -1.64, 0.77, 'abc')),
    ('PGN16203-18', (-0.67, -0.99, -0.36, 'def'), (-0.91, -1.95, 0.13, 'c')),
    ('PGN16024-27', (-0.70, -1.02, -0.38, 'def'), (-0.80, -1.66, 0.05, 'c')),
    ('SARI-Diedi (Tu-Purple)', (-0.71, -0.93, -0.49, 'ef'), (-0.70, -1.32, -0.08, 'c')),
    ('CRI-Apomuden', (-0.74, -0.96, -0.52, 'f'), (-0.16, -0.74, 0.41, 'bc')),
    ('PG17206-N5', (-0.78, -1.11, -0.45, 'efg'), (0.66, -0.19, 1.51, 'ab')),
    ('PG17412-N2', (-0.86, -1.19, -0.53, 'fgh'), (-0.50, -1.38, 0.36, 'bc')),
    ('PGN16030-30', (-1.19, -1.53, -0.84, 'gh'), (0.10, -0.84, 1.04, 'abc')),
    ('PG17140-N2', (-1.28, -1.65, -0.92, 'h'), (-0.35, -1.19, 0.50, 'bc')),
]

LABELS = {
    'en': dict(a='A. Central tasting', b='B. Home tasting', x='Log-worth'),
    'fr': dict(a='A. Dégustation centrale', b='B. Dégustation à domicile', x='Log-valeur'),
    'es': dict(a='A. Degustación central', b='B. Degustación en casa', x='Log-worth'),
    'pt': dict(a='A. Degustação central', b='B. Degustação em casa', x='Log-worth'),
    'sw': dict(a='A. Uonjaji wa pamoja', b='B. Uonjaji nyumbani', x='Log ya thamani'),
    'nb': dict(a='A. Smaking på et felles sted', b='B. Smaking hjemme', x='Log-verdi'),
}


def txt(x, y, s, size, fill=INK, weight=400, anchor='start'):
    return (f'<text x="{x:.1f}" y="{y:.1f}" {FONT} font-size="{size}" font-weight="{weight}" '
            f'fill="{fill}" text-anchor="{anchor}">{escape(s)}</text>')


def draw(L):
    W, NAME, GAP, PW = 1500, 340, 30, 545
    TOP, ROW = 76, 31
    bot = TOP + ROW * len(ROWS)
    lo, hi = -2.3, 2.45
    b = ''
    for k, (key, col) in enumerate((('a', 1), ('b', 2))):
        x0 = NAME + 20 + k * (PW + GAP)
        sx = lambda v, x0=x0: x0 + (v - lo) / (hi - lo) * PW
        b += txt(x0, 42, L[key], 30, INK, 800)
        b += f'<rect x="{x0}" y="{TOP - 14}" width="{PW}" height="{bot - TOP + 8}" fill="white" stroke="{INK}" stroke-width="1.5"/>'
        b += f'<line x1="{sx(0):.1f}" y1="{TOP - 14}" x2="{sx(0):.1f}" y2="{bot - 6}" stroke="#bbbbbb" stroke-width="2"/>'
        for t in (-2, -1, 0, 1, 2):
            b += f'<line x1="{sx(t):.1f}" y1="{bot - 6}" x2="{sx(t):.1f}" y2="{bot + 2}" stroke="{INK}" stroke-width="1.5"/>'
            b += txt(sx(t), bot + 30, f'{t:g}'.replace('-', '−'), 26, INK, 400, 'middle')
        b += txt(x0 + PW / 2, bot + 66, L['x'], 27, INK, 700, 'middle')
        for i, row in enumerate(ROWS):
            est, l, h, let = row[col]
            y = TOP + i * ROW + 4
            b += f'<line x1="{sx(l):.1f}" y1="{y}" x2="{sx(h):.1f}" y2="{y}" stroke="{INK}" stroke-width="2.5"/>'
            b += f'<circle cx="{sx(est):.1f}" cy="{y}" r="8.5" fill="{OPT}" stroke="{INK}" stroke-width="1.2"/>'
            b += txt(sx(h) + 7, y + 7, let, 21, GRY, 400, 'start')
    for i, row in enumerate(ROWS):
        b += txt(NAME + 10, TOP + i * ROW + 12, row[0], 24, INK, 700, 'end')
    H = bot + 82
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}">'
            f'<rect width="{W}" height="{H}" fill="white"/>{b}</svg>\n')


for lang, L in LABELS.items():
    sfx = '' if lang == 'en' else '.' + lang
    with open(f'{OUT}{sfx}.svg', 'w', encoding='utf-8') as f:
        f.write(draw(L))
print('wrote moyo-fig4ab.svg in five languages')
