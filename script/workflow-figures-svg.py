"""Redraw the session 09 figures as SVG from the checked Python figure scripts
of tricot-analysis-workflows, without changing those scripts.

The scripts save PNG. This wrapper makes every savefig also write an SVG with
text kept as text, so the figures can be translated, then copies the SVGs to
assets/img/figures/09/.

Run from the repository root:
    python3 script/workflow-figures-svg.py ../tricot-analysis-workflows ../tricot-data ne_10m_admin_1_states_provinces.geojson

Data: tricot-data, CC0 1.0, https://doi.org/10.5281/zenodo.17112491
Boundaries: Natural Earth admin-1, public domain
"""
import os, re, runpy, sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.figure import Figure

taw, td, ne = [os.path.abspath(a) for a in sys.argv[1:4]]
here = os.getcwd()
out = os.path.join(here, 'assets/img/figures/09')
uc = os.path.join(taw, 'use-cases/does-this-variety-fit-the-product-profile')
# index is left out until the slide text is checked. The current workflow gives
# different selection index values from the index.png on the slide (Naliendele 2016
# farmer index 0.53 on the slide), after the Python changes of December 2026.
FIGS = ['reliability-pooled', 'kendall-tau', 'zones', 'map-zones']

_save = Figure.savefig


def savefig(self, fname, *args, **kwargs):
    _save(self, fname, *args, **kwargs)
    fname = str(fname)
    if fname.endswith('.png'):
        kwargs.pop('dpi', None)
        kwargs['metadata'] = {'Date': None}
        with matplotlib.rc_context({'svg.fonttype': 'none', 'svg.hashsalt': 'tricot-workshop'}):
            _save(self, fname[:-4] + '.svg', *args, **kwargs)


Figure.savefig = savefig

os.chdir(uc)
script = os.path.join(uc, 'script/other-language')
sys.path.insert(0, script)
sys.argv = ['groundnut_tanzania.py', td]
runpy.run_path(os.path.join(script, 'groundnut_tanzania.py'), run_name='__main__')
plt.close('all')
sys.argv = ['map_groundnut_tanzania.py', td, ne]
runpy.run_path(os.path.join(script, 'map_groundnut_tanzania.py'), run_name='__main__')

for f in FIGS:
    src = os.path.join(uc, 'output/groundnut-tanzania', f + '.svg')
    svg = open(src).read()
    # a fallback, so the text still shows where the plotting font is not installed
    svg = svg.replace("font-family: 'DejaVu Sans'", "font-family: 'DejaVu Sans', Arial, sans-serif")
    svg = svg.replace("font-family: 'Inter', 'DejaVu Sans'", "font-family: 'Inter', 'DejaVu Sans', Arial, sans-serif")
    # one decimal is plenty at slide size and keeps the map small
    svg = re.sub(r'(\d+\.\d)\d+', r'\1', svg)
    with open(os.path.join(out, f + '.svg'), 'w') as fh:
        fh.write(svg)
print('wrote', ', '.join(f + '.svg' for f in FIGS))
