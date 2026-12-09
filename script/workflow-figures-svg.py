"""Redraw the session 09 map, map-zones.svg, as SVG from the map script of
tricot-analysis-workflows, without changing that script. The analysis figures
come from script/session09-figures-svg.py, which runs the checked Python
translation.

The script saves PNG. This wrapper makes every savefig also write an SVG with
text kept as text, so the figures can be translated, then copies the SVG to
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
FIGS = ['map-zones']

_save = Figure.savefig
SEASONS = {'#E41A1C': '#d55e00', '#377EB8': '#0072b2', '#4DAF4A': '#009e73', '#984EA3': '#cc79a7', '#FF7F00': '#e69f00'}


def savefig(self, fname, *args, **kwargs):
    _save(self, fname, *args, **kwargs)
    fname = str(fname)
    if fname.endswith('.png'):
        kwargs.pop('dpi', None)
        kwargs['metadata'] = {'Date': None}
        with matplotlib.rc_context({'svg.fonttype': 'none', 'svg.hashsalt': 'tricot-workshop'}):
            _save(self, fname[:-4] + '.svg', *args, **kwargs)
        # seasons in Okabe-Ito instead of Set1, colour-blind safe, without changing the source script
        svg = fname[:-4] + '.svg'
        txt = open(svg).read()
        for a, b in SEASONS.items():
            txt = re.sub(a, b, txt, flags=re.I)
        open(svg, 'w').write(txt)


Figure.savefig = savefig

os.chdir(uc)
script = os.path.join(uc, 'script/other-language')
sys.path.insert(0, script)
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
