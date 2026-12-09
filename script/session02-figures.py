"""Draw the two session 02 charts as SVG, with text kept as text.

    variety-age-adoption.svg     average variety age against adoption, Thiele et al. (2020)
    participation-by-gender.svg  how often women and men took part in each crop stage, Misiko (2013)

The values were read from the charts the slides used before this script, which
were drawn from the published figures. Text is sized to read on a slide like
the session 07 figures.

Run from the repository root:
    python3 script/session02-figures.py
"""
import os
import re
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

out = 'assets/img/figures/02'
INK = '#222222'
# Data colours from ColorBrewer Dark2, colour-blind safe
BLUE = '#1b9e77'
RED = '#d95f02'
plt.rcParams.update({'font.family': 'DejaVu Sans', 'svg.fonttype': 'none',
                     'svg.hashsalt': 'tricot-workshop', 'axes.edgecolor': '#111111'})


def save(fig, name):
    path = os.path.join(out, name + '.svg')
    fig.savefig(path, metadata={'Date': None}, transparent=True)
    plt.close(fig)
    svg = open(path).read()
    svg = svg.replace("font-family: 'DejaVu Sans'", "font-family: 'DejaVu Sans', Arial, sans-serif")
    parts = re.split(r'(>[^<]*<)', svg)
    svg = ''.join(p if p.startswith('>') else re.sub(r'(\d+\.\d)\d+', r'\1', p) for p in parts)
    open(path, 'w').write(svg)


# ---- variety turnover --------------------------------------------------------
# crop, adoption of modern varieties (%), average variety age (years), label offset
crops = [
    ('Faba bean', 14.0, 20.7, (-6, -14), 'center'), ('Potato', 34.5, 19.4, (6, 0), 'left'),
    ('Yam', 30.0, 18.35, (-6, 0), 'right'), ('Barley', 32.5, 18.35, (6, -12), 'left'),
    ('Sorghum', 27.5, 17.3, (-6, 0), 'right'), ('Other legume', 24.8, 16.6, (-6, 0), 'right'),
    ('Pearl millet', 18.2, 14.8, (-6, 8), 'right'), ('Rice', 38.0, 15.8, (6, 0), 'left'),
    ('Bean', 29.0, 13.8, (-6, 0), 'right'), ('Cassava', 39.8, 14.1, (6, 6), 'left'),
    ('Maize (ESA)', 44.0, 13.0, (0, -16), 'center'), ('Wheat', 58.5, 12.8, (0, -16), 'center'),
    ('Maize (WCA)', 65.5, 12.8, (6, 0), 'left'), ('Soybean', 88.0, 14.1, (0, 14), 'center'),
    ('Cowpea', 27.0, 11.9, (-6, 6), 'right'), ('Groundnut', 29.5, 11.7, (2, -16), 'left'),
    ('Sweetpotato', 6.2, 10.2, (2, 14), 'left'), ('Banana', 7.0, 10.3, (8, -14), 'left'),
]
fig, ax = plt.subplots(figsize=(11.9, 6.1))
ax.axvline(35.0, ymin=(10.1 - 9) / 13, ymax=(20.8 - 9) / 13, color=RED, lw=2)
ax.plot([6, 88], [14.2, 14.2], color=RED, lw=2)
for name, x, y, (dx, dy), ha in crops:
    ax.plot(x, y, 'o', ms=9, color=BLUE, mec='white', mew=0.8, zorder=3)
    ax.annotate(name, (x, y), xytext=(dx, dy), textcoords='offset points', ha=ha, va='center',
                fontsize=19, color=INK)
ax.set_xlim(0, 100)
ax.set_ylim(9, 22)
ax.set_xticks(range(0, 101, 10))
ax.set_yticks(range(9, 22, 2))
ax.tick_params(labelsize=20)
ax.set_xlabel('Adoption (%)', fontsize=22, fontweight='bold')
ax.set_ylabel('Age (years)', fontsize=22, fontweight='bold')
fig.tight_layout()
save(fig, 'variety-age-adoption')

# ---- participation by gender -------------------------------------------------
stages = ['Planning/\ndesigning', 'Digging', 'Planting', 'Weeding', 'Flowering',
          'Maturity\n(full podding)', 'Harvesting', 'Field day']
women = [90, 38, 50, 37, 78, 65, 35, 335]
men = [80, 53, 70, 32, 100, 75, 45, 305]
fig, ax = plt.subplots(figsize=(15, 6.4))
x = range(len(stages))
ax.plot(x, women, '-o', color='black', lw=2.5, ms=12, mfc='white', label='Women')
ax.plot(x, men, '-s', color='black', lw=2.5, ms=11, mfc='white', label='Men')
ax.set_xticks(list(x))
ax.set_xticklabels(stages)
ax.set_ylim(0, 400)
ax.set_yticks(range(0, 401, 100))
ax.tick_params(labelsize=24)
ax.tick_params(axis='x', labelsize=21)
ax.set_xlabel('Participation stages', fontsize=26)
ax.set_ylabel('Frequency of participation', fontsize=26)
ax.legend(loc='upper center', ncol=2, fontsize=24, frameon=True)
fig.tight_layout()
save(fig, 'participation-by-gender')

print('wrote variety-age-adoption.svg and participation-by-gender.svg')
