"""Draw the session 21 figures as SVG.

    21/pairs-vs-rankings.svg  one tricot answer as three pairs or as one ranking
    21/assumptions.svg        the three assumptions of the Plackett-Luce model
    21/incomplete-blocks.svg  each farm an incomplete block of three options
    21/worth.svg              worth and log-worth from a simulated tricot trial

The first two are illustrations with their words kept as text. Their labels
live in LABELS, one entry per language, and each language gets
figure.<lang>.svg. worth.svg is a data plot, so it stays in English.

The simulation draws 300 tricot answers on six options with known worth,
fits the Plackett-Luce model with pyPlackettLuce, and reports log-worth
relative to the check with 95% intervals from quasi standard errors, as the
use case "which-varieties-do-participants-prefer" in tricot-analysis-workflows
does. Install the ports at the pinned commits, then run from the repository
root:
    pip install -r ../tricot-analysis-workflows/requirements-python.txt
    pip install --no-deps -r ../tricot-analysis-workflows/requirements-pygosset.txt
    python3 script/session21-figures-svg.py ../tricot-analysis-workflows
"""
import os, re, sys
import numpy as np
import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

taw = os.path.abspath(sys.argv[1])
out = os.path.abspath('assets/img/figures/21')
os.makedirs(out, exist_ok=True)

GREEN, MID, LIGHT, LIGHT2, INK = '#34512f', '#5f7f58', '#e6ede3', '#cfdcca', '#18231a'
TEAL, ORANGE, GREY = '#1b9e77', '#d95f02', '#666666'

LABELS = {
    'en': {
        'farms': 'Farms', 'options': 'Options', 'block': 'Each farm, a block of 3 options out of 6',
        'bt': 'Bradley-Terry', 'pl': 'Plackett-Luce',
        'answer': 'One answer', 'pairs': 'Three separate pairs',
        'lost': 'The link between the pairs is lost',
        'first': 'First, from three', 'then': 'Then, from two',
        'kept': 'One ranking, kept whole',
        'indep': 'Independent', 'indep_t': 'One answer per participant',
        'iia': 'No third option', 'iia_t': 'A over B, whatever comes third',
        'same': 'same odds',
        'scale': 'One scale', 'scale_t': 'One worth per option for everyone',
    },
    'fr': {
        'farms': 'Exploitations', 'options': 'Options', 'block': 'Chaque exploitation, un bloc de 3 options sur 6',
        'bt': 'Bradley-Terry', 'pl': 'Plackett-Luce',
        'answer': 'Une réponse', 'pairs': 'Trois paires séparées',
        'lost': 'Le lien entre les paires est perdu',
        'first': "D'abord, parmi trois", 'then': 'Puis, parmi deux',
        'kept': 'Un classement, gardé entier',
        'indep': 'Indépendance', 'indep_t': 'Une réponse par participant',
        'iia': 'Pas de troisième option', 'iia_t': 'A face à B, quelle que soit la troisième',
        'same': 'mêmes chances',
        'scale': 'Une seule échelle', 'scale_t': 'Une valeur par option pour tous',
    },
    'es': {
        'farms': 'Fincas', 'options': 'Opciones', 'block': 'Cada finca, un bloque de 3 opciones de 6',
        'bt': 'Bradley-Terry', 'pl': 'Plackett-Luce',
        'answer': 'Una respuesta', 'pairs': 'Tres pares separados',
        'lost': 'Se pierde el vínculo entre los pares',
        'first': 'Primero, entre tres', 'then': 'Luego, entre dos',
        'kept': 'Una clasificación, entera',
        'indep': 'Independencia', 'indep_t': 'Una respuesta por participante',
        'iia': 'Sin tercera opción', 'iia_t': 'A frente a B, sea cual sea la tercera',
        'same': 'mismas chances',
        'scale': 'Una sola escala', 'scale_t': 'Un valor por opción para todos',
    },
    'pt': {
        'farms': 'Propriedades', 'options': 'Opções', 'block': 'Cada propriedade, um bloco de 3 opções de 6',
        'bt': 'Bradley-Terry', 'pl': 'Plackett-Luce',
        'answer': 'Uma resposta', 'pairs': 'Três pares separados',
        'lost': 'O vínculo entre os pares se perde',
        'first': 'Primeiro, entre três', 'then': 'Depois, entre dois',
        'kept': 'Um ranking, inteiro',
        'indep': 'Independência', 'indep_t': 'Uma resposta por participante',
        'iia': 'Sem terceira opção', 'iia_t': 'A contra B, seja qual for a terceira',
        'same': 'mesmas chances',
        'scale': 'Uma só escala', 'scale_t': 'Um valor por opção para todos',
    },
    'sw': {
        'farms': 'Mashamba', 'options': 'Machaguo', 'block': 'Kila shamba, kitalu cha machaguo 3 kati ya 6',
        'bt': 'Bradley-Terry', 'pl': 'Plackett-Luce',
        'answer': 'Jibu moja', 'pairs': 'Jozi tatu tofauti',
        'lost': 'Uhusiano kati ya jozi unapotea',
        'first': 'Kwanza, kati ya tatu', 'then': 'Kisha, kati ya mbili',
        'kept': 'Upangaji mmoja, kamili',
        'indep': 'Majibu huru', 'indep_t': 'Jibu moja kwa kila mshiriki',
        'iia': 'Hakuna chaguo la tatu', 'iia_t': 'A dhidi ya B, bila kujali la tatu',
        'same': 'nafasi sawa',
        'scale': 'Kipimo kimoja', 'scale_t': 'Thamani moja kwa kila chaguo kwa wote',
    },    'nb': {
        'farms': 'Gårder', 'options': 'Alternativer', 'block': 'Hver gård, en blokk med 3 av 6 alternativer',
        'bt': 'Bradley-Terry', 'pl': 'Plackett-Luce',
        'answer': 'Ett svar', 'pairs': 'Tre separate par',
        'lost': 'Koblingen mellom parene går tapt',
        'first': 'Først, blant tre', 'then': 'Så, blant to',
        'kept': 'Én rangering, hel',
        'indep': 'Uavhengighet', 'indep_t': 'Ett svar per deltaker',
        'iia': 'Intet tredje alternativ', 'iia_t': 'A mot B, uansett det tredje',
        'same': 'samme odds',
        'scale': 'Én skala', 'scale_t': 'Én verdi per alternativ for alle',
    },
}


def esc(s):
    return s.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')


def text(x, y, s, size=26, weight='normal', fill=INK, anchor='start'):
    return (f'<text x="{x}" y="{y}" font-family="Inter, Arial, sans-serif" font-size="{size}" '
            f'font-weight="{weight}" fill="{fill}" text-anchor="{anchor}">{esc(s)}</text>')


def tile(x, y, letter, size=64, fill=TEAL):
    return (f'<rect x="{x}" y="{y}" width="{size}" height="{size}" rx="12" fill="{fill}"/>'
            + text(x + size / 2, y + size * 0.68, letter, int(size * 0.5), 'bold', '#ffffff', 'middle'))


def gt(x, y, size=34):
    """A chevron drawn as a path, read as 'is preferred over'. No font needed."""
    h = size * 0.42
    yc = y - size * 0.3
    return (f'<path d="M{x - h * 0.6} {yc - h} L{x + h * 0.6} {yc} L{x - h * 0.6} {yc + h}" '
            f'fill="none" stroke="{INK}" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>')


def svg(w, h, body):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}">\n'
            + '\n'.join(body) + '\n</svg>\n')


def write(name, lang, content):
    suffix = '' if lang == 'en' else '.' + lang
    open(os.path.join(out, name + suffix + '.svg'), 'w', encoding='utf-8').write(content)


# ---- pairs-vs-rankings.svg --------------------------------------------------
for lang, L in LABELS.items():
    b = []
    # left, Bradley-Terry
    b.append(f'<rect x="10" y="10" width="680" height="560" rx="26" fill="#f3f4f2" stroke="#4b5a4e" stroke-width="3"/>')
    b.append(text(350, 66, L['bt'], 36, 'bold', '#4b5a4e', 'middle'))
    b.append(text(60, 128, L['answer'], 24, 'bold', '#4b5a4e'))
    b += [tile(60, 148, 'C'), gt(158, 192), tile(186, 148, 'B'), gt(284, 192), tile(312, 148, 'A')]
    b.append(text(60, 290, L['pairs'], 24, 'bold', '#4b5a4e'))
    for k, (a, c) in enumerate([('C', 'B'), ('C', 'A'), ('B', 'A')]):
        x = 60 + k * 205
        b.append(f'<rect x="{x - 10}" y="310" width="190" height="96" rx="14" fill="#ffffff" stroke="#b8bdb6" stroke-width="2"/>')
        b += [tile(x + 4, 326, a, 56), gt(x + 84, 364, 30), tile(x + 110, 326, c, 56)]
    b.append(text(60, 480, L['lost'], 26, 'normal', '#4b5a4e'))
    # right, Plackett-Luce
    b.append(f'<rect x="730" y="10" width="680" height="560" rx="26" fill="{LIGHT}" stroke="{GREEN}" stroke-width="3"/>')
    b.append(text(1070, 66, L['pl'], 36, 'bold', GREEN, 'middle'))
    b.append(text(780, 128, L['answer'], 24, 'bold', GREEN))
    b += [tile(780, 148, 'C'), gt(878, 192), tile(906, 148, 'B'), gt(1004, 192), tile(1032, 148, 'A')]
    b.append(text(780, 290, L['first'], 24, 'bold', GREEN))
    b += [tile(780, 310, 'C', 56), tile(846, 310, 'B', 56, LIGHT2), tile(912, 310, 'A', 56, LIGHT2)]
    b.append(f'<rect x="776" y="306" width="64" height="64" rx="14" fill="none" stroke="{GREEN}" stroke-width="4"/>')
    b.append(text(1010, 290, L['then'], 24, 'bold', GREEN))
    b += [tile(1010, 310, 'B', 56), tile(1076, 310, 'A', 56, LIGHT2)]
    b.append(f'<rect x="1006" y="306" width="64" height="64" rx="14" fill="none" stroke="{GREEN}" stroke-width="4"/>')
    b.append(text(780, 480, L['kept'], 26, 'normal', GREEN))
    write('pairs-vs-rankings', lang, svg(1420, 580, b))


# ---- assumptions.svg --------------------------------------------------------
def person(cx, cy, fill=MID):
    return (f'<circle cx="{cx}" cy="{cy}" r="18" fill="{fill}"/>'
            f'<path d="M{cx - 30} {cy + 62} a30 34 0 0 1 60 0 z" fill="{fill}"/>')


for lang, L in LABELS.items():
    b = []
    for k, (h, t) in enumerate([('indep', 'indep_t'), ('iia', 'iia_t'), ('scale', 'scale_t')]):
        x0 = 10 + k * 470
        b.append(f'<rect x="{x0}" y="10" width="450" height="500" rx="26" fill="{LIGHT}" stroke="{GREEN}" stroke-width="2"/>')
        b.append(text(x0 + 225, 62, L[h], 30, 'bold', GREEN, 'middle'))
        b.append(text(x0 + 225, 480, L[t], 21, 'normal', INK, 'middle'))
    # 1. three participants, each with their own three options
    for j in range(3):
        cx = 85 + j * 140
        b.append(person(cx, 120))
        b.append(f'<line x1="{cx}" y1="190" x2="{cx}" y2="226" stroke="{GREEN}" stroke-width="2"/>')
        for m, letter in enumerate('ABC'):
            b.append(tile(cx - 57 + m * 39, 234, letter, 36))
    # 2. A over B, the same odds with C or D as the third option
    x0 = 480
    for r, third in enumerate(['C', 'D']):
        y = 130 + r * 140
        b += [tile(x0 + 40, y, 'A', 60), tile(x0 + 110, y, 'B', 60), tile(x0 + 180, y, third, 60, '#b8bdb6')]
    b.append(text(x0 + 110, 245, L['same'], 22, 'bold', GREEN, 'middle'))
    b.append(f'<path d="M{x0 + 270} 160 q50 0 50 50 v20 q0 50 -50 50" fill="none" stroke="{GREEN}" stroke-width="3"/>')
    # 3. two groups of people, one scale of worth
    x0 = 950
    for j, fill in enumerate([MID, '#7f9b78', MID, '#7f9b78']):
        b.append(person(x0 + 80 + j * 95, 110, fill))
    b.append(f'<line x1="{x0 + 50}" y1="300" x2="{x0 + 400}" y2="300" stroke="{INK}" stroke-width="3"/>')
    for m, (letter, px) in enumerate([('A', 0.2), ('B', 0.5), ('C', 0.85)]):
        x = x0 + 50 + px * 350
        b.append(tile(x - 22, 318, letter, 44))
        b.append(f'<circle cx="{x}" cy="300" r="9" fill="{TEAL}"/>')
    write('assumptions', lang, svg(1420, 520, b))


# ---- incomplete-blocks.svg --------------------------------------------------
# Eight farms, six options, three options per farm. Every pair of options meets
# on at least one farm, and each option goes to four farms, so the network of
# comparisons is connected and balanced.
BLOCKS = ['ABE', 'CDE', 'BCD', 'AEF', 'ABD', 'CEF', 'BDF', 'ACF']
for lang, L in LABELS.items():
    b = []
    x0, y0, c = 250, 110, 76
    b.append(text(x0 + 3 * c, 50, L['options'], 28, 'bold', GREEN, 'middle'))
    for j, letter in enumerate('ABCDEF'):
        b.append(text(x0 + j * c + c / 2, 92, letter, 26, 'bold', INK, 'middle'))
    b.append(text(40, y0 + 4 * c * 0.82, L['farms'], 28, 'bold', GREEN))
    for i, blk in enumerate(BLOCKS):
        y = y0 + i * c * 0.82
        b.append(text(x0 - 20, y + 42, str(i + 1), 22, 'normal', GREY, 'end'))
        for j, letter in enumerate('ABCDEF'):
            x = x0 + j * c
            if letter in blk:
                b.append(tile(x + 8, y + 4, letter, 54))
            else:
                b.append(f'<rect x="{x + 8}" y="{y + 4}" width="54" height="54" rx="12" fill="#ffffff" stroke="#b8bdb6" stroke-width="2"/>')
    b.append(text(x0 + 3 * c, y0 + 8 * c * 0.82 + 40, L['block'], 24, 'normal', INK, 'middle'))
    write('incomplete-blocks', lang, svg(760, 700, b))


# ---- worth.svg, from a simulated tricot trial -------------------------------
# Six options, one of them the check, with known worth. 300 participants each
# receive three options at random and rank them as the Plackett-Luce model
# predicts (Gumbel draws on the log-worth).
sys.path.insert(0, os.path.join(taw, 'use-cases/which-varieties-do-participants-prefer/script/python'))
import pyplackettluce as pl
import pygosset as pg
from functions import worth_table

rng = np.random.default_rng(2026)
true = {'Check': 0.0, 'Option 1': 0.9, 'Option 2': 0.5, 'Option 3': 0.2, 'Option 4': -0.3, 'Option 5': -0.8}
names = list(true)
rows = []
for i in range(300):
    trio = rng.choice(names, 3, replace=False)
    score = np.array([true[n] for n in trio]) + rng.gumbel(size=3)
    order = np.argsort(-score)
    rows.append({'item_A': trio[0], 'item_B': trio[1], 'item_C': trio[2],
                 'overall_pos': 'ABC'[order[0]], 'overall_neg': 'ABC'[order[2]]})
dat = pd.DataFrame(rows)
R = pg.rank_tricot(dat, ['item_A', 'item_B', 'item_C'], ['overall_pos', 'overall_neg'], validate_rankings=True)
mod = pl.PlackettLuce(R)
wt = worth_table(mod, ref='Check').sort_values('log_worth')
worth = pl.coef(mod, log=False).reindex(wt['item'])

plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 22, 'axes.spines.top': False,
                     'axes.spines.right': False, 'svg.fonttype': 'none', 'svg.hashsalt': 'tricot-workshop'})
col = [ORANGE if i == 'Check' else TEAL for i in wt['item']]
fig, (a1, a2) = plt.subplots(1, 2, figsize=(13, 6), sharey=True)
y = range(len(wt))
a1.barh(list(y), worth.to_numpy(), color=col, height=0.65)
a1.set_xlabel('Worth, sums to 1')
a1.set_yticks(list(y))
a1.set_yticklabels(wt['item'])
a2.errorbar(wt.log_worth, list(y), xerr=[wt.log_worth - wt.lower, wt.upper - wt.log_worth], fmt='none',
            ecolor=GREY, capsize=3, lw=1.2)
a2.scatter(wt.log_worth, list(y), c=col, s=110, zorder=3)
a2.axvline(0, color='#4d4d4d', lw=1.5, ls='--')
a2.set_xlabel('Log-worth, check = 0')
fig.tight_layout()
path = os.path.join(out, 'worth.svg')
fig.savefig(path, metadata={'Date': None})
svgtext = open(path).read().replace("font-family: 'DejaVu Sans'", "font-family: 'DejaVu Sans', Arial, sans-serif")
parts = re.split(r'(>[^<]*<)', svgtext)
open(path, 'w').write(''.join(p if p.startswith('>') else re.sub(r'(\d+\.\d)\d+', r'\1', p) for p in parts))
print(wt[['item', 'log_worth', 'lower', 'upper']].round(2).to_string(index=False))
print('worth sums to', round(float(worth.sum()), 3))
