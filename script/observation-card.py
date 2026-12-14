"""Draw the tricot observation card as SVG, blank and filled in.

The plant drawings come from assets/img/figures/03/card-parts and are embedded
in the SVG. Every word on the card is SVG text, so the card can be translated
by adding a language to LABELS.

Run from the repository root: python3 script/observation-card.py
Writes assets/img/figures/03/observation-card-blank.svg and observation-card.svg,
plus one pair per extra language, e.g. observation-card.fr.svg.
"""
import base64
from PIL import Image

PARTS = 'assets/img/figures/03/card-parts/'
OUT = 'assets/img/figures/03/'
FONT = 'Inter, Helvetica Neue, Arial, sans-serif'

LABELS = {
    'en': {
        'step': 'Step 1',
        'when': 'After 30 days',
        'package': 'Package number',
        'date': 'Date',
        'best_leaf': ['Best', 'vigor'],
        'worst_leaf': ['Worst', 'vigor'],
        'best_wind': ['Best growth', 'habit'],
        'worst_wind': ['Worst growth', 'habit'],
        'example_date': '10 November 2018',
    },
    'fr': {'step': 'Étape 1', 'when': 'Après 30 jours', 'package': 'Numéro du lot', 'date': 'Date',
           'best_leaf': ['Meilleure', 'vigueur'], 'worst_leaf': ['Pire', 'vigueur'],
           'best_wind': ['Meilleur port', 'de la plante'], 'worst_wind': ['Pire port', 'de la plante'], 'example_date': '10/11/2018'},
    'es': {'step': 'Paso 1', 'when': 'Después de 30 días', 'package': 'Número de paquete', 'date': 'Fecha',
           'best_leaf': ['Mejor', 'vigor'], 'worst_leaf': ['Peor', 'vigor'],
           'best_wind': ['Mejor hábito', 'de crecimiento'], 'worst_wind': ['Peor hábito', 'de crecimiento'], 'example_date': '10/11/2018'},
    'pt': {'step': 'Etapa 1', 'when': 'Após 30 dias', 'package': 'Número do pacote', 'date': 'Data',
           'best_leaf': ['Melhor', 'vigor'], 'worst_leaf': ['Pior', 'vigor'],
           'best_wind': ['Melhor hábito', 'de crescimento'], 'worst_wind': ['Pior hábito', 'de crescimento'], 'example_date': '10/11/2018'},
    'sw': {'step': 'Hatua ya 1', 'when': 'Baada ya siku 30', 'package': 'Namba ya kifurushi', 'date': 'Tarehe',
           'best_leaf': ['Nguvu bora', 'ya mmea'], 'worst_leaf': ['Nguvu duni', 'ya mmea'],
           'best_wind': ['Tabia bora', 'ya ukuaji'], 'worst_wind': ['Tabia duni', 'ya ukuaji'], 'example_date': '10/11/2018'},
    'nb': {'step': 'Trinn 1', 'when': 'Etter 30 dager', 'package': 'Pakkenummer', 'date': 'Dato',
           'best_leaf': ['Best', 'vekstkraft'], 'worst_leaf': ['Dårligst', 'vekstkraft'],
           'best_wind': ['Best', 'vekstform'], 'worst_wind': ['Dårligst', 'vekstform'], 'example_date': '10.11.2018'},
}

# filled-in example: package FR-35, C best and A worst for vigor,
# B best and C worst for growth habit (climbing or bush)
EXAMPLE = {'package': 'FR-35', 'best_leaf': 'C', 'worst_leaf': 'A', 'best_wind': 'B', 'worst_wind': 'C'}

COL = {
    'green': ('#1fa55a', '#cfead7'),
    'yellow': ('#f6c51b', '#fff3cc'),
    'blue': ('#1b6fc4', '#c9d8f0'),
    'red': ('#e8262b', '#f9d3cb'),
}
INK = '#c8102e'
W, H = 1800, 1060


def embed(name):
    path = PARTS + name + '.png'
    w, h = Image.open(path).size
    with open(path, 'rb') as f:
        data = base64.b64encode(f.read()).decode()
    return data, w, h


def image(name, x, y, maxw, maxh):
    data, w, h = embed(name)
    s = min(maxw / w, maxh / h)
    w, h = w * s, h * s
    # bottom aligned, centred on x
    return (f'<image x="{x - w / 2:.1f}" y="{y - h:.1f}" width="{w:.1f}" height="{h:.1f}" '
            f'href="data:image/png;base64,{data}"/>')


def text(x, y, s, size=44, weight=700, fill='#111', anchor='middle'):
    return (f'<text x="{x}" y="{y}" font-family="{FONT}" font-size="{size}" font-weight="{weight}" '
            f'fill="{fill}" text-anchor="{anchor}">{s}</text>')


def panel(key, lab, colour, top, left, plant, answer=None):
    stroke, fill = COL[colour]
    x0, x1 = (100, 870) if left else (930, 1700)
    cy = top + 222
    out = [f'<rect x="{x0}" y="{top}" width="{x1 - x0}" height="290" rx="22" fill="#fff" stroke="{stroke}" stroke-width="5"/>']
    # plant
    px = 255 if left else 1545
    out.append(image(plant, px, top + 288, 300, 320))
    # label
    tx = 585 if left else 1215
    size = min(44, int(360 / (max(len(lab[0]), len(lab[1])) * 0.58)))
    out.append(text(tx, top + 75, lab[0], size=size))
    out.append(text(tx, top + 132, lab[1], size=size))
    # A B C bar, arrow and answer circle
    bx = 440 if left else 1060
    out.append(f'<rect x="{bx}" y="{cy - 36}" width="300" height="72" rx="18" fill="{fill}" stroke="{stroke}" stroke-width="8"/>')
    for i, letter in enumerate('ABC'):
        lx = bx + 50 + i * 100
        if i:
            out.append(f'<line x1="{lx - 50}" y1="{cy - 36}" x2="{lx - 50}" y2="{cy + 36}" stroke="{stroke}" stroke-width="5"/>')
        out.append(text(lx, cy + 17, letter, size=48, weight=400, fill='#555'))
    if left:
        out.append(f'<polygon points="{bx + 290},{cy - 64} {bx + 290},{cy + 64} {bx + 370},{cy}" fill="{stroke}"/>')
        cx = bx + 380
    else:
        out.append(f'<polygon points="{bx + 10},{cy - 64} {bx + 10},{cy + 64} {bx - 70},{cy}" fill="{stroke}"/>')
        cx = bx - 80
    out.append(f'<circle cx="{cx}" cy="{cy}" r="52" fill="{fill}" stroke="{stroke}" stroke-width="9"/>')
    if answer:
        out.append(text(cx, cy + 25, answer, size=72, weight=800, fill=INK))
    return out


def card(lang, filled):
    L = LABELS[lang]
    ex = EXAMPLE if filled else {}
    o = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" role="img" lang="{lang}">',
         f'<rect width="{W}" height="{H}" fill="#fcd9aa"/>',
         '<rect x="50" y="125" width="1700" height="890" rx="34" fill="#fff" stroke="#f8bd78" stroke-width="16"/>',
         # step tab and banner
         '<rect x="290" y="45" width="640" height="88" rx="14" fill="#b2d45b"/>',
         '<rect x="290" y="123" width="640" height="10" fill="#94b64a"/>',
         '<rect x="60" y="35" width="250" height="98" rx="16" fill="#f6a53c"/>',
         text(185, 101, L['step'], size=min(46, int(220 / (len(L['step']) * 0.6)))),
         text(330, 104, L['when'], size=min(46, int(580 / (len(L['when']) * 0.56))), anchor='start')]
    # package number and date
    o.append(text(990, 98, L['package'], size=42, anchor='start'))
    o.append(f'<line x1="{min(1500, 1000 + len(L["package"]) * 24)}" y1="104" x2="1700" y2="104" stroke="#111" stroke-width="4"/>')
    o.append(text(990, 210, L['date'], size=42, anchor='start'))
    o.append(f'<line x1="{1010 + len(L["date"]) * 24}" y1="216" x2="1700" y2="216" stroke="#111" stroke-width="4"/>')
    if filled:
        o.append(text(1540, 92, ex['package'], size=60, weight=800, fill=INK))
        o.append(text(1400, 200, L['example_date'], size=56, weight=800, fill=INK))
    o += panel('best_leaf', L['best_leaf'], 'green', 265, True, 'best-leaf', ex.get('best_leaf'))
    o += panel('worst_leaf', L['worst_leaf'], 'yellow', 265, False, 'worst-leaf', ex.get('worst_leaf'))
    o += panel('best_wind', L['best_wind'], 'blue', 640, True, 'best-winding', ex.get('best_wind'))
    o += panel('worst_wind', L['worst_wind'], 'red', 640, False, 'worst-winding', ex.get('worst_wind'))
    o.append('</svg>')
    return '\n'.join(o) + '\n'


if __name__ == '__main__':
    for lang in LABELS:
        suffix = '' if lang == 'en' else '.' + lang
        for filled, stem in ((False, 'observation-card-blank'), (True, 'observation-card')):
            with open(f'{OUT}{stem}{suffix}.svg', 'w') as f:
                f.write(card(lang, filled))
