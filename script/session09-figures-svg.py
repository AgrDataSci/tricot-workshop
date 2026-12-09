"""Draw the session 09 analysis figures as SVG from the checked Python
translation of tricot-analysis-workflows.

The use case "does-this-variety-fit-the-product-profile" carries
script/python/02-groundnut-tanzania.py, a translation of the R workflow
written with pyPlackettLuce and pygosset and checked against R by
tests/test_python_parity.py. This script runs that translation, reads its
outputs and draws four figures with text kept as text, so they can be
translated.

    reliability-pooled.svg  probability of being preferred over the check
    kendall-tau.svg         Kendall tau of each trait with overall preference
    zones.svg               preference over the check by agroecological zone
    index.svg               selection index with profile and farmer weights

Standard errors are the quasi standard errors of gosset::reliability(), as
reproduced by pygosset. The map, map-zones.svg, comes from
script/workflow-figures-svg.py.

Install the ports, then run from the repository root:
    pip install git+https://github.com/AgrDataSci/pyPlackettLuce git+https://github.com/AgrDataSci/pygosset
    python3 script/session09-figures-svg.py ../tricot-analysis-workflows

Data: TARI groundnut trials in tricot-data, CC0 1.0, https://doi.org/10.5281/zenodo.17112491
"""
import os, re, subprocess, sys
import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

taw = os.path.abspath(sys.argv[1])
out = os.path.abspath('assets/img/figures/09')
uc = os.path.join(taw, 'use-cases/does-this-variety-fit-the-product-profile')

# ---- run the checked translation ------------------------------------------
subprocess.run([sys.executable, 'script/python/02-groundnut-tanzania.py'], cwd=uc, check=True)
res = os.path.join(uc, 'output/groundnut-tanzania-python')
rel = pd.read_csv(os.path.join(res, 'reliability-overall.csv'))
kt = pd.read_csv(os.path.join(res, 'kendall-tau.csv'))
grp = pd.read_csv(os.path.join(res, 'reliability-by-group.csv'))
gate = pd.read_csv(os.path.join(res, 'gate-and-index.csv'))

CHECK = 'Mnanje 2009'
N_MIN = 50   # farmers who ranked an entry, below which it is not shown
ZONES = ['Central', 'Southern highlands', 'Southern', 'Western']

# farmers who ranked overall preference, per zone
dat = pd.read_csv(os.path.join(uc, 'data/groundnut-tza-rankings.csv'))
zone = pd.read_csv(os.path.join(uc, 'data/site-regions.csv')).set_index('site_id').zone
sites = dat.loc[dat.trait == 'overall_performance', 'site_id'].unique()
zone_n = zone.reindex(sites).value_counts()

# ---- style, as the earlier slide figures ------------------------------------
# Text at 22 pt reads at about the size of the session 07 figures on a slide.
# The two long entry lists keep their names at 16 pt so 30 rows still fit.
# Colour-blind safe colours. ColorBrewer Dark2 for one or two series, Okabe-Ito
# for four zones, ColorBrewer RdBu for passes and fails.
DARK2 = ['#1b9e77', '#d95f02', '#7570b3', '#e7298a']
OKABE = ['#0072b2', '#e69f00', '#009e73', '#cc79a7', '#d55e00', '#56b4e9']
RDBU = {'neg': '#B2182B', 'pos': '#2166AC'}
GREY = '#878787'
plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 22, 'axes.spines.top': False,
                     'axes.spines.right': False, 'svg.fonttype': 'none',
                     'svg.hashsalt': 'tricot-workshop'})


def save(fig, name):
    fig.tight_layout()
    path = os.path.join(out, name + '.svg')
    fig.savefig(path, metadata={'Date': None})
    plt.close(fig)
    svg = open(path).read()
    # a fallback, so the text still shows where the plotting font is not installed
    svg = svg.replace("font-family: 'DejaVu Sans'", "font-family: 'DejaVu Sans', Arial, sans-serif")
    # one decimal is plenty for coordinates at slide size; text such as tick
    # labels (0.45) is left as drawn
    parts = re.split(r'(>[^<]*<)', svg)
    svg = ''.join(p if p.startswith('>') else re.sub(r'(\d+\.\d)\d+', r'\1', p) for p in parts)
    open(path, 'w').write(svg)


def side(r, s):
    """Blue clearly above the check, red clearly below (1 SE), grey on par."""
    return RDBU['pos'] if r - s > 0.5 else RDBU['neg'] if r + s < 0.5 else GREY


# ---- Step 2, overall preference against the check ---------------------------
# Methods: reliability-pooled.svg
# 1. Overall preference rankings from five seasons of TARI groundnut trials, pooled.
# 2. Plackett-Luce model (pyPlackettLuce, npseudo 0.5), as in the R workflow.
# 3. Probability of being preferred over Mnanje 2009, pygosset.reliability().
# 4. Entries ranked by fewer than 50 farmers are left out.
# 5. Bars are 1 quasi standard error; blue clearly above 0.5, red clearly below.
d = rel[(rel.season == 'pooled') & (rel.genotype != CHECK) & (rel.n >= N_MIN)].sort_values('reliability')
fig, ax = plt.subplots(figsize=(7, 8.2))
y = range(len(d))
ax.errorbar(d.reliability, y, xerr=d.se, fmt='none', ecolor=GREY, capsize=3, lw=1)
ax.scatter(d.reliability, y, c=[side(r, s) for r, s in zip(d.reliability, d.se)], s=70, zorder=3)
ax.axvline(0.5, color='#4d4d4d', lw=1.5)
ax.set_yticks(list(y))
ax.set_yticklabels(d.genotype, fontsize=16)
ax.set_xlabel(f'Probability of being preferred\nover {CHECK}')
save(fig, 'reliability-pooled')

# ---- Step 3, what drives the overall choice ---------------------------------
# Methods: kendall-tau.svg
# 1. For each trait, the farmer's ranking compared with the overall preference ranking.
# 2. Kendall tau per farmer, averaged over farmers, pygosset.kendallTau().
k = kt.sort_values('kendall_tau')
fig, ax = plt.subplots(figsize=(7, 6))
ax.barh(k.trait.str.replace('_rank', '').str.replace('_', ' '), k.kendall_tau, color=DARK2[0], height=0.65)
ax.tick_params(axis='y', labelsize=19)
ax.set_xlabel('Kendall tau with\noverall preference')
save(fig, 'kendall-tau')

# ---- Step 4, each variety has its zone --------------------------------------
# Methods: zones.svg
# 1. Overall preference rankings split by the agroecological zones TARI uses.
# 2. One Plackett-Luce model per zone, all five seasons.
# 3. Probability of being preferred over Mnanje 2009, with 1 quasi standard error.
show = ['Naliendele 2016', 'TARIKA 2', 'Tanzanut 2016', 'Mangaka 2009', 'TARIKA 1']
fig, ax = plt.subplots(figsize=(11, 6.6))
for i, z in enumerate(ZONES):
    sub = grp[(grp.grouping == 'zone') & (grp.group == z)].set_index('genotype')
    for j, g in enumerate(show):
        if g not in sub.index:
            continue
        ax.errorbar(sub.reliability[g], j + (i - 1.5) * 0.17, xerr=sub.se[g], fmt='o', color=OKABE[i],
                    ms=11, capsize=4, label=f'{z} ({zone_n[z]} farmers)' if j == 0 else None)
ax.axvline(0.5, color='#4d4d4d', lw=1.5)
ax.set_yticks(range(len(show)))
ax.set_yticklabels(show)
ax.invert_yaxis()
ax.set_xlabel(f'Probability of being preferred over {CHECK}')
ax.set_xticks([0.3, 0.5, 0.7, 0.9])
ax.legend(frameon=False, loc='upper center', bbox_to_anchor=(0.45, -0.22), ncol=2, fontsize=21, markerscale=1.3)
save(fig, 'zones')

# ---- Step 5, profile gate and selection index -------------------------------
# Methods: index.svg
# 1. Probability of being preferred over Mnanje 2009 for each profile trait.
# 2. Index weighted by the GloMIP profile TPP00420 (squares) or by Kendall tau (circles).
# 3. Red, ranked clearly below the check on an essential profile trait; grey, fewer than 50 farmers on one.
# 4. Entries ranked for overall preference by fewer than 50 farmers are left out.
n_ov = rel[rel.season == 'pooled'].set_index('genotype').n
g1 = gate[(gate.tpp_id == 'TPP00420') & (gate.genotype.map(n_ov) >= N_MIN)].sort_values('index_farmer')
fig, ax = plt.subplots(figsize=(7, 8.6))
y = range(len(g1))
for i, (a, b) in enumerate(zip(g1.index_profile, g1.index_farmer)):
    ax.plot([a, b], [i, i], color='#bababa', lw=1, zorder=1)
ax.scatter(g1.index_profile, y, marker='s', s=60, color=DARK2[2], label='Profile weights', zorder=3)
ax.scatter(g1.index_farmer, y, marker='o', s=70, zorder=3,
           color=[{'passes': RDBU['pos'], 'fails': RDBU['neg']}.get(v, '#bababa') for v in g1.verdict],
           label='Farmer weights\nblue no flag\nred flagged\ngrey too few farmers')
ax.axvline(0.5, color='#4d4d4d', lw=1)
ax.set_yticks(list(y))
ax.set_yticklabels(g1.genotype, fontsize=16)
ax.set_xlabel(f'Selection index (0.5 = {CHECK})', fontsize=19)
ax.set_xticks([0.40, 0.45, 0.50, 0.55])
from matplotlib.lines import Line2D
keys = [Line2D([], [], marker='s', ls='', ms=9, color=DARK2[2], label='Profile weights'),
        Line2D([], [], marker='o', ls='', ms=10, color=RDBU['pos'], label='Farmer, no flag'),
        Line2D([], [], marker='o', ls='', ms=10, color=RDBU['neg'], label='Farmer, flagged'),
        Line2D([], [], marker='o', ls='', ms=10, color='#bababa', label='Too few farmers')]
ax.legend(handles=keys, frameon=False, loc='upper center', bbox_to_anchor=(0.32, -0.12), ncol=2, fontsize=17,
          columnspacing=0.8, handletextpad=0.2)
save(fig, 'index')

print('wrote reliability-pooled.svg, kendall-tau.svg, zones.svg, index.svg')
