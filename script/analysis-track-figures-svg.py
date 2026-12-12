"""Draw the figures of the analysis track (sessions 20 to 24) as SVG from the
checked Python translations of tricot-analysis-workflows.

Each figure is what a participant gets when they run the use case on its
synthetic data in the hands-on part of the session. The use cases carry an R
script, the source of truth, and a Python translation checked against R by
tests/test_python_parity.py.

    23/log-worth.svg         which-varieties-do-participants-prefer
    23/trait-drivers.svg     which-traits-drive-preference
    24/climate-tree.svg      how-does-climate-shape-performance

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
