"""Draw the figures of the analysis track (sessions 20 to 24) as SVG from the
checked Python translations of tricot-analysis-workflows.

Each figure is what a participant gets when they run the use case on its
synthetic data in the hands-on part of the session. The use cases carry an R
script, the source of truth, and a Python translation checked against R by
tests/test_python_parity.py.

    23/log-worth.svg         which-varieties-do-participants-prefer
    23/trait-drivers.svg     which-traits-drive-preference
    24/climate-tree.svg      how-does-climate-shape-performance
    24/climate-window.svg    how-does-climate-shape-performance, one plot
    24/extrapolation.svg     how-does-climate-shape-performance, target sites
    20/project-vs-script.svg an illustration, no data

Figures with words keep their labels in LABELS or PROJECT, one entry per
language, so translated decks can get figure.<lang>.svg.

Install the ports at the commits the parity tests passed with, then run from
the repository root:
    pip install -r ../tricot-analysis-workflows/requirements-python.txt
    pip install --no-deps -r ../tricot-analysis-workflows/requirements-pygosset.txt
    python3 script/analysis-track-figures-svg.py ../tricot-analysis-workflows

Data: synthetic data shipped with each use case.
"""
import os, re, subprocess, sys
import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

taw = os.path.abspath(sys.argv[1])
root = os.path.abspath('assets/img/figures')
uc = lambda name: os.path.join(taw, 'use-cases', name)

CHECK = 'Check'
# Colour-blind safe, ColorBrewer Dark2 by role: options teal, check orange.
TEAL, ORANGE, GREY = '#1b9e77', '#d95f02', '#666666'
plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 22, 'axes.spines.top': False,
                     'axes.spines.right': False, 'svg.fonttype': 'none',
                     'svg.hashsalt': 'tricot-workshop'})


def run(name):
    subprocess.run([sys.executable, 'script/python/01-analysis.py'], cwd=uc(name), check=True,
                   stdout=subprocess.DEVNULL)


def save(fig, session, name):
    out = os.path.join(root, session)
    os.makedirs(out, exist_ok=True)
    fig.tight_layout()
    path = os.path.join(out, name + '.svg')
    fig.savefig(path, metadata={'Date': None})
    plt.close(fig)
    svg = open(path).read()
    # a fallback, so the text still shows where the plotting font is not installed
    svg = svg.replace("font-family: 'DejaVu Sans'", "font-family: 'DejaVu Sans', Arial, sans-serif")
    parts = re.split(r'(>[^<]*<)', svg)
    svg = ''.join(p if p.startswith('>') else re.sub(r'(\d+\.\d)\d+', r'\1', p) for p in parts)
    open(path, 'w').write(svg)


def role(items):
    return [ORANGE if i == CHECK else TEAL for i in items]


# ---- Session 23, which varieties do participants prefer ---------------------
# Methods: log-worth.svg
# 1. Overall preference rankings, synthetic data of the use case.
# 2. Plackett-Luce model, log-worth relative to the check.
# 3. Bars are 95% intervals from quasi standard errors.
name = 'which-varieties-do-participants-prefer'
run(name)
d = pd.read_csv(os.path.join(uc(name), 'output/variety-preference.csv')).sort_values('log_worth')
fig, ax = plt.subplots(figsize=(9, 7.6))
y = range(len(d))
ax.errorbar(d.log_worth, y, xerr=[d.log_worth - d.lower, d.upper - d.log_worth], fmt='none',
            ecolor=GREY, capsize=3, lw=1.2)
ax.scatter(d.log_worth, y, c=role(d['item']), s=110, zorder=3)
ax.axvline(0, color='#4d4d4d', lw=1.5, ls='--')
ax.set_yticks(list(y))
ax.set_yticklabels(d['item'])
ax.set_xlabel('Log-worth relative to the check')
save(fig, '23', 'log-worth')

# ---- Session 23, which traits drive preference ------------------------------
# Methods: trait-drivers.svg
# 1. Kendall tau of each trait with overall preference, per participant, averaged.
# 2. Partial correlation, each trait with the others taken into account.
# 3. Bars are 95% bootstrap intervals over participants.
name = 'which-traits-drive-preference'
run(name)
t = pd.read_csv(os.path.join(uc(name), 'output/trait-association.csv')).sort_values('partial')
fig, axes = plt.subplots(1, 2, figsize=(12, 6), sharey=True)
y = range(len(t))
for ax, col, lab in [(axes[0], 'tau', 'Kendall tau\nwith overall'), (axes[1], 'partial', 'Partial\ncorrelation')]:
    ax.errorbar(t[col], y, xerr=[t[col] - t[col + '_lower'],
                                 t[col + '_upper'] - t[col]], fmt='o', color=TEAL, ms=11, capsize=4)
    ax.axvline(0, color='#4d4d4d', lw=1.5, ls='--')
    ax.set_xlabel(lab)
    ax.set_xlim(-0.25, 1)
axes[0].set_yticks(list(y))
axes[0].set_yticklabels(t['trait'])
save(fig, '23', 'trait-drivers')

# ---- Session 24, how does climate shape performance -------------------------
# Methods: climate-tree.svg
# 1. Climate indices over the window from planting to flowering, synthetic data.
# 2. Plackett-Luce tree on the indices, alpha 0.01, at least 100 rankings per node.
# 3. Log-worth relative to the check in each terminal node.
name = 'how-does-climate-shape-performance'
run(name)
sys.path.insert(0, os.path.join(uc(name), 'script/python'))
import pygosset as pg
from functions import fit_climate_tree
dat = pd.read_csv(os.path.join(uc(name), 'data/synthetic-trial.csv'))
ci = pd.read_csv(os.path.join(uc(name), 'output/climate-indices.csv'))[['maxDT', 'DTR', 'SU', 'Rtotal']]
R = pg.rank_tricot(dat, ['item_A', 'item_B', 'item_C'], ['overall_pos', 'overall_neg'], validate_rankings=True)
keep = ci.notna().all(axis=1).to_numpy()
tree = fit_climate_tree(R[keep], ci[keep])
split = [n.split for n in tree.nodes() if not n.terminal][0]
var, cut = ci.columns[split.varid], split.breaks
w = pd.read_csv(os.path.join(uc(name), 'output/worth-by-node.csv')).sort_values('node_2')
x = ci[keep][var]
# maxDT is the hottest day in the window (climatrends::temperature)
label = {'maxDT': 'Hottest day'}.get(var, var)
panels = [('node_2', f'{label} up to {cut:.1f} °C', int((x <= cut).sum())),
          ('node_3', f'{label} above {cut:.1f} °C', int((x > cut).sum()))]
fig, axes = plt.subplots(1, 2, figsize=(12, 6.6), sharey=True, sharex=True)
y = range(len(w))
for ax, (col, lab, n) in zip(axes, panels):
    ax.scatter(w[col], y, c=role(w['item']), s=110, zorder=3)
    ax.axvline(0, color='#4d4d4d', lw=1.5, ls='--')
    ax.set_title(f'{lab}\n{n} plots', fontsize=20)
    ax.set_xlabel('Log-worth, check = 0')
axes[0].set_yticks(list(y))
axes[0].set_yticklabels(w['item'])
save(fig, '24', 'climate-tree')

# Methods: extrapolation.svg
# Trial plots on the two indices most people read first, the hottest day and
# total rainfall in the window, with the four target sites of the use case and
# their flag from extrapolation_check(), the range check and the Mahalanobis
# distance on all four indices at the 99% chi-squared quantile.
ex = pd.read_csv(os.path.join(uc(name), 'output/extrapolation-check.csv'))
ex.index = ['typical', 'warm', 'hotter', 'wetter']
tr = ci[keep]
fig, ax = plt.subplots(figsize=(11, 6.6))
ax.scatter(tr['maxDT'], tr['Rtotal'], s=14, color='#b3b3b3', zorder=2, label='Trial plots')
ax.add_patch(plt.Rectangle((tr['maxDT'].min(), tr['Rtotal'].min()), tr['maxDT'].max() - tr['maxDT'].min(),
                           tr['Rtotal'].max() - tr['Rtotal'].min(), fill=False, ls='--', lw=1.6,
                           ec='#4d4d4d', zorder=3, label='Range seen in the trial'))
for site, r in ex.iterrows():
    flag = bool(r['extrapolation'])
    ax.scatter(r['maxDT'], r['Rtotal'], s=240, zorder=4, marker='X' if flag else 'o',
               color='#d95f02' if flag else '#1b9e77', edgecolor='white', linewidth=1.5)
    ax.annotate(site + (', flagged' if flag else ''), (r['maxDT'], r['Rtotal']), xytext=(12, 8),
                textcoords='offset points', fontsize=17, color='#18231a')
ax.scatter([], [], s=200, marker='o', color='#1b9e77', label='Target site, in range')
ax.scatter([], [], s=200, marker='X', color='#d95f02', label='Target site, extrapolation')
ax.set_xlabel('Hottest day in the window, maxDT (°C)')
ax.set_ylabel('Rainfall in the window (mm)')
ax.legend(frameon=False, fontsize=14, loc='upper left')
save(fig, '24', 'extrapolation')


# ---- Session 24, the climate window of one plot -----------------------------
# Methods: climate-window.svg
# 1. Daily maximum temperature of plot 1 in the synthetic data of the use case.
# 2. Window from planting to 900 degree days above a base of 10 °C, as the use
#    case computes it with GDD(). The hottest day in the window is maxDT.
# Labels are text, kept per language in LABELS, so the figure can be translated.
LABELS = {
    'en': {'y': 'Daily maximum\ntemperature (°C)', 'x': 'Days after planting', 'plant': 'Planting',
           'flower': 'Flowering\n900 degree days', 'hot': 'Hottest day, maxDT', 'window': 'Window', 'days': 'd'},
    'fr': {'y': 'Température maximale\nquotidienne (°C)', 'x': 'Jours après le semis', 'plant': 'Semis',
           'flower': 'Floraison\n900 degrés-jours', 'hot': 'Jour le plus chaud, maxDT', 'window': 'Fenêtre', 'days': 'j'},
    'es': {'y': 'Temperatura máxima\ndiaria (°C)', 'x': 'Días después de la siembra', 'plant': 'Siembra',
           'flower': 'Floración\n900 grados-día', 'hot': 'Día más caluroso, maxDT', 'window': 'Ventana', 'days': 'd'},
    'pt': {'y': 'Temperatura máxima\ndiária (°C)', 'x': 'Dias após o plantio', 'plant': 'Plantio',
           'flower': 'Floração\n900 graus-dia', 'hot': 'Dia mais quente, maxDT', 'window': 'Janela', 'days': 'd'},
    'sw': {'y': 'Joto la juu la\nkila siku (°C)', 'x': 'Siku baada ya kupanda', 'plant': 'Kupanda',
           'flower': 'Kutoa maua\nsiku-nyuzi 900', 'hot': 'Siku yenye joto zaidi, maxDT', 'window': 'Kipindi', 'days': 'siku'},    'nb': {'y': 'Daglig maksimums-\ntemperatur (°C)', 'x': 'Dager etter planting', 'plant': 'Planting',
           'flower': 'Blomstring\n900 døgngrader', 'hot': 'Varmeste dag, maxDT', 'window': 'Vindu', 'days': 'd'},
}
tmax = pd.read_csv(os.path.join(uc(name), 'data/synthetic-tmax.csv.gz'))
idx = pd.read_csv(os.path.join(uc(name), 'output/climate-indices.csv'))
p0 = idx.iloc[0]
days = pd.to_datetime(tmax.columns)
start = days.get_loc(pd.Timestamp(p0.planting))
win = int(p0.window)
series = tmax.iloc[0].to_numpy()
rel = range(-10, win + 30)
vals = [series[start + d] for d in rel]
inwin = series[start:start + win]
# the hottest day in the window is the maxDT of the use case
assert abs(inwin.max() - p0.maxDT) < 0.01, 'window does not match the use case'
dhot = int(inwin.argmax())
for lang, L in LABELS.items():
    fig, ax = plt.subplots(figsize=(12, 5.6))
    ax.axvspan(0, win, color='#ececec', zorder=0)
    ax.plot(list(rel), vals, color=GREY, lw=2)
    ax.scatter([dhot], [inwin.max()], s=160, color='#000000', zorder=3)
    ax.annotate(L['hot'], (dhot, inwin.max()), xytext=(4, inwin.max() + 0.9), fontsize=20,
                arrowprops={'arrowstyle': '-', 'color': '#000000', 'lw': 1})
    top = max(vals) + 5
    ax.set_ylim(min(vals) - 1, top)
    ax.text(0, top - 0.4, L['plant'], ha='center', va='top', fontsize=20)
    ax.text(win, top - 0.4, L['flower'], ha='center', va='top', fontsize=20)
    ax.text(win / 2, min(vals) - 0.6, f"{L['window']}, {win} {L['days']}", ha='center', va='bottom', fontsize=20)
    ax.set_xlabel(L['x'])
    ax.set_ylabel(L['y'])
    if lang in ('fr', 'es', 'pt'):
        from matplotlib.ticker import FuncFormatter
        ax.yaxis.set_major_formatter(FuncFormatter(lambda v, p: f'{v:.1f}'.replace('.', ',')))
    save(fig, '24', 'climate-window' + ('' if lang == 'en' else '.' + lang))


# ---- Session 20, a project, not a script ------------------------------------
# project-vs-script.svg, an illustration drawn as SVG with text kept as text.
# House colours frame the illustration. It carries no data.
PROJECT = {
    'en': {'script': 'Script', 'project': 'Project',
           'files': ['Desktop/analysis_v3.R', 'Downloads/data_final2.csv', 'Documents/plot.png'],
           'setwd': 'setwd("C:/Users/me/...")', 'breaks': 'Breaks on another computer',
           'folder': 'my-trial-analysis/', 'sub': ['data/', 'script/', 'output/', 'decisions/', 'README.md'],
           'runs': 'Runs anywhere'},
    'fr': {'script': 'Script', 'project': 'Projet',
           'files': ['Bureau/analyse_v3.R', 'Téléchargements/donnees2.csv', 'Documents/graphique.png'],
           'setwd': 'setwd("C:/Users/moi/...")', 'breaks': 'Ne marche plus sur un autre ordinateur',
           'folder': 'mon-analyse-essai/', 'sub': ['data/', 'script/', 'output/', 'decisions/', 'README.md'],
           'runs': 'Marche partout'},
    'es': {'script': 'Script', 'project': 'Proyecto',
           'files': ['Escritorio/analisis_v3.R', 'Descargas/datos_final2.csv', 'Documentos/grafico.png'],
           'setwd': 'setwd("C:/Users/yo/...")', 'breaks': 'Falla en otra computadora',
           'folder': 'mi-analisis-ensayo/', 'sub': ['data/', 'script/', 'output/', 'decisions/', 'README.md'],
           'runs': 'Funciona en cualquier lugar'},
    'pt': {'script': 'Script', 'project': 'Projeto',
           'files': ['Área de Trabalho/analise.R', 'Downloads/dados_final2.csv', 'Documentos/grafico.png'],
           'setwd': 'setwd("C:/Users/eu/...")', 'breaks': 'Quebra em outro computador',
           'folder': 'minha-analise-ensaio/', 'sub': ['data/', 'script/', 'output/', 'decisions/', 'README.md'],
           'runs': 'Funciona em qualquer lugar'},
    'sw': {'script': 'Hati', 'project': 'Mradi',
           'files': ['Desktop/uchambuzi_v3.R', 'Downloads/data_mwisho2.csv', 'Documents/grafu.png'],
           'setwd': 'setwd("C:/Users/mimi/...")', 'breaks': 'Inashindwa kwenye kompyuta nyingine',
           'folder': 'uchambuzi-wa-jaribio/', 'sub': ['data/', 'script/', 'output/', 'decisions/', 'README.md'],
           'runs': 'Inafanya kazi popote'},    'nb': {'script': 'Skript', 'project': 'Prosjekt',
           'files': ['Skrivebord/analyse_v3.R', 'Nedlastinger/data_endelig2.csv', 'Dokumenter/figur.png'],
           'setwd': 'setwd("C:/Users/meg/...")', 'breaks': 'Virker ikke på en annen datamaskin',
           'folder': 'min-forsoksanalyse/', 'sub': ['data/', 'script/', 'output/', 'decisions/', 'README.md'],
           'runs': 'Virker overalt'},
}
GREEN, GREY2, LIGHT = '#34512f', '#4b5a4e', '#e6ede3'


def text(x, y, s, size=26, weight='normal', fill='#18231a', anchor='start', mono=False):
    fam = "'DejaVu Sans Mono', monospace" if mono else "Inter, Arial, sans-serif"
    s = s.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')
    return (f'<text x="{x}" y="{y}" font-family="{fam}" font-size="{size}" font-weight="{weight}" '
            f'fill="{fill}" text-anchor="{anchor}">{s}</text>')


for lang, L in PROJECT.items():
    W, H = 1400, 560
    out = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}">']
    # left panel, files scattered over the computer
    out.append(f'<rect x="10" y="10" width="660" height="540" rx="26" fill="#f3f4f2" stroke="{GREY2}" stroke-width="3"/>')
    out.append(text(340, 70, L['script'], 38, 'bold', GREY2, 'middle'))
    for k, (f, (x, y)) in enumerate(zip(L['files'], [(60, 150), (190, 250), (90, 350)])):
        out.append(f'<rect x="{x}" y="{y - 40}" width="430" height="60" rx="10" fill="#ffffff" stroke="#b8bdb6" stroke-width="2"/>')
        out.append(text(x + 20, y, f, 24, mono=True))
    out.append(text(60, 450, L['setwd'], 24, fill=GREY2, mono=True))
    out.append(text(60, 505, L['breaks'], 26, 'bold', GREY2))
    # right panel, one folder
    out.append(f'<rect x="730" y="10" width="660" height="540" rx="26" fill="{LIGHT}" stroke="{GREEN}" stroke-width="3"/>')
    out.append(text(1060, 70, L['project'], 38, 'bold', GREEN, 'middle'))
    out.append(f'<path d="M780 105 h120 l20 22 h220 v40 h-360 z" fill="{GREEN}"/>')
    out.append(text(800, 155, L['folder'], 24, 'bold', '#ffffff', mono=True))
    for k, s in enumerate(L['sub']):
        y = 215 + k * 52
        out.append(f'<path d="M820 {y - 30} v{38} h30" fill="none" stroke="{GREEN}" stroke-width="2"/>')
        out.append(text(862, y + 2, s, 24, mono=True))
    out.append(text(780, 505, L['runs'], 26, 'bold', GREEN))
    out.append('</svg>')
    suffix = '' if lang == 'en' else '.' + lang
    os.makedirs(os.path.join(root, '20'), exist_ok=True)
    open(os.path.join(root, '20', 'project-vs-script' + suffix + '.svg'), 'w').write('\n'.join(out) + '\n')
