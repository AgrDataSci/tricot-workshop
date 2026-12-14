"""Draw the tricot workflow left to right from the icons in assets/img/figures/03/workflow-parts.

Run from the repository root: python3 script/tricot-workflow.py
Writes assets/img/figures/03/tricot-workflow.svg. The icons are embedded and every
word is SVG text, so the figure can be translated. Add a language to LABELS to
write tricot-workflow.<lang>.svg.
"""
import base64, io, math
from PIL import Image

PARTS = 'assets/img/figures/03/workflow-parts/'
W, H = 3600, 1800
G, D, O, L = (118, 170, 104), (61, 104, 58), (227, 153, 106), (205, 220, 190)
FONT = 'Inter, Helvetica Neue, Arial, sans-serif'

LABELS = {
    'en': {
        'phases': ['DESIGN', 'IMPLEMENTATION', 'REPORT', 'SHARE'],
        'columns': ['EXPERIMENTAL\nDESIGN', 'TECHNOLOGY\nOPTIONS', 'BLIND TRIAL\nPACKAGES', 'FARMER\nREGISTRATION',
                    'TRIALS ON\nFARM', 'DATA\nAGGREGATION', 'ANALYSIS', 'FEEDBACK TO\nFARMERS'],
        'randomization': 'BALANCED\nRANDOMIZATION',
    },
    'fr': {
        'phases': ['CONCEPTION', 'MISE EN ŒUVRE', 'RAPPORT', 'PARTAGE'],
        'columns': ['PLAN\nEXPÉRIMENTAL', 'OPTIONS\nTECHNOLOGIQUES', "LOTS D'ESSAI\nÀ L'AVEUGLE", 'INSCRIPTION DES\nAGRICULTEURS',
                    'ESSAIS À\nLA FERME', 'AGRÉGATION\nDES DONNÉES', 'ANALYSE', 'RETOUR AUX\nAGRICULTEURS'],
        'randomization': 'RANDOMISATION\nÉQUILIBRÉE',
    },
    'es': {
        'phases': ['DISEÑO', 'IMPLEMENTACIÓN', 'INFORME', 'COMPARTIR'],
        'columns': ['DISEÑO\nEXPERIMENTAL', 'OPCIONES\nTECNOLÓGICAS', 'PAQUETES DE\nENSAYO A CIEGAS', 'REGISTRO DE\nAGRICULTORES',
                    'ENSAYOS\nEN FINCA', 'AGREGACIÓN\nDE DATOS', 'ANÁLISIS', 'RETORNO A LOS\nAGRICULTORES'],
        'randomization': 'ALEATORIZACIÓN\nBALANCEADA',
    },
    'pt': {
        'phases': ['PLANEJAMENTO', 'IMPLEMENTAÇÃO', 'RELATÓRIO', 'COMPARTILHAR'],
        'columns': ['DELINEAMENTO\nEXPERIMENTAL', 'OPÇÕES\nTECNOLÓGICAS', 'PACOTES DE\nENSAIO ÀS CEGAS', 'CADASTRO DOS\nAGRICULTORES',
                    'ENSAIOS NA\nPROPRIEDADE', 'AGREGAÇÃO\nDOS DADOS', 'ANÁLISE', 'RETORNO AOS\nAGRICULTORES'],
        'randomization': 'ALEATORIZAÇÃO\nBALANCEADA',
    },
    'sw': {
        'phases': ['USANIFU', 'UTEKELEZAJI', 'RIPOTI', 'KUSHIRIKISHA'],
        'columns': ['USANIFU WA\nJARIBIO', 'CHAGUO ZA\nTEKNOLOJIA', 'VIFURUSHI\nBILA MAJINA', 'USAJILI WA\nWAKULIMA',
                    'MAJARIBIO\nSHAMBANI', 'KUKUSANYA\nDATA', 'UCHAMBUZI', 'MREJESHO KWA\nWAKULIMA'],
        'randomization': 'UGAWAJI NASIBU\nULIOSAWAZISHWA',
    },    'nb': {
        'phases': ['UTFORMING', 'GJENNOMFØRING', 'RAPPORT', 'DELING'],
        'columns': ['FORSØKS-\nDESIGN', 'TEKNOLOGI-\nALTERNATIVER', 'BLINDE\nFORSØKSPAKKER', 'REGISTRERING\nAV BØNDER',
                    'FORSØK PÅ\nGÅRDEN', 'SAMMENSTILLING\nAV DATA', 'ANALYSE', 'TILBAKEMELDING\nTIL BØNDENE'],
        'randomization': 'BALANSERT\nRANDOMISERING',
    },
}


def rgb(c):
    return c if isinstance(c, str) else '#%02x%02x%02x' % c


class Font:
    def __init__(self, size):
        self.size = size


class Canvas:
    """The few PIL ImageDraw calls the layout uses, written as SVG."""
    def __init__(self):
        self.out = []

    def line(self, xy, fill, width):
        x0, y0, x1, y1 = xy
        self.out.append(f'<line x1="{x0:.1f}" y1="{y0:.1f}" x2="{x1:.1f}" y2="{y1:.1f}" stroke="{rgb(fill)}" stroke-width="{width}" stroke-linecap="square"/>')

    def polygon(self, pts, fill, outline, width):
        p = ' '.join(f'{x:.1f},{y:.1f}' for x, y in pts)
        self.out.append(f'<polygon points="{p}" fill="{rgb(fill)}" stroke="{rgb(outline)}" stroke-width="{width}" stroke-linejoin="round"/>')

    def ellipse(self, xy, fill, outline=None, width=0):
        x0, y0, x1, y1 = xy
        st = f' stroke="{rgb(outline)}" stroke-width="{width}"' if outline else ''
        self.out.append(f'<ellipse cx="{(x0 + x1) / 2:.1f}" cy="{(y0 + y1) / 2:.1f}" rx="{(x1 - x0) / 2:.1f}" ry="{(y1 - y0) / 2:.1f}" fill="{rgb(fill)}"{st}/>')

    def rounded_rectangle(self, xy, radius, fill, outline, width):
        x0, y0, x1, y1 = xy
        self.out.append(f'<rect x="{x0:.1f}" y="{y0:.1f}" width="{x1 - x0:.1f}" height="{y1 - y0:.1f}" rx="{radius:.1f}" fill="{rgb(fill)}" stroke="{rgb(outline)}" stroke-width="{width}"/>')

    def text(self, xy, t, font, fill, anchor='mm'):
        x, y = xy
        self.out.append(f'<text x="{x:.1f}" y="{y:.1f}" font-family="{FONT}" font-size="{font.size}" font-weight="600" fill="{rgb(fill)}" text-anchor="middle" dominant-baseline="central">{t}</text>')

    def image(self, p, x, y):
        buf = io.BytesIO(); p.save(buf, 'JPEG', quality=85)
        data = base64.b64encode(buf.getvalue()).decode()
        self.out.append(f'<image x="{x}" y="{y}" width="{p.width}" height="{p.height}" href="data:image/jpeg;base64,{data}"/>')

cols = [W * (i + .5) / 8 for i in range(8)]
top, bot = 420, H - 40
rows = [top + (bot - top) * (r + .5) / 4 for r in range(4)]

def paste(name, cx, cy, w=None, h=None):
    p = Image.open(PARTS + name + '.png').convert('RGB')
    sc = min((w or 1e9) / p.width, (h or 1e9) / p.height)
    p = p.resize((int(p.width * sc), int(p.height * sc)), Image.LANCZOS)
    x, y = int(cx - p.width / 2), int(cy - p.height / 2); d.image(p, x, y); return (x, y, x + p.width, y + p.height)

def pill(text, cx, cy, w, h, fill=G, fg='white', outline=D, font=Font(30)):
    longest = max(len(t) for t in text.split('\n'))
    if longest * font.size * 0.66 > w - 36:
        font = Font(int((w - 36) / (longest * 0.66)))
    d.rounded_rectangle((cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2), radius=h / 2, fill=fill, outline=outline, width=4)
    lines = text.split('\n'); lh = font.size * 1.2
    for i, t in enumerate(lines):
        d.text((cx, cy + (i - (len(lines) - 1) / 2) * lh), t, font=font, fill=fg, anchor='mm')

def arrow(x, y, length=70, dirn=1):
    # green block arrow pointing right (dirn=1)
    sh, hw, hl = 14, 28, 34
    x2 = x + dirn * length; xb = x2 - dirn * hl
    pts = [(x, y - sh), (xb, y - sh), (xb, y - hw), (x2, y), (xb, y + hw), (xb, y + sh), (x, y + sh)]
    d.polygon(pts, fill=G, outline=D, width=3)

def dotted(p, q, step=14, r=3, col=D):
    n = int(math.dist(p, q) / step)
    for i in range(n + 1):
        t = i / max(n, 1); x = p[0] + (q[0] - p[0]) * t; y = p[1] + (q[1] - p[1]) * t
        d.ellipse((x - r, y - r, x + r, y + r), fill=col)

def draw(T):
    # phases
    phases = [(n, a, b, O) for n, (a, b) in zip(T['phases'], [(0, 1), (2, 4), (5, 6), (7, 7)])]
    for name, a, b, c in phases:
        x0, x1 = W * a / 8 + 25, W * (b + 1) / 8 - 25
        d.line((x0, 80, x1, 80), fill=D, width=5); d.line((x0, 80, x0, 115), fill=D, width=5); d.line((x1, 80, x1, 115), fill=D, width=5)
        pill(name, (x0 + x1) / 2, 80, max(340, len(name) * 40 + 110), 92, fill=c, outline=(150, 85, 45), font=Font(56))
    # column pills
    labels = T['columns']
    for i, t in enumerate(labels):
        pill(t, cols[i], 255, 420, 150, font=Font(50))

    # col 0 and col 6 laptops
    lap = paste('laptop', cols[0], (top + bot) / 2, w=340)
    ana = paste('analysis', cols[6], (top + bot) / 2, w=340)
    arrow(lap[2] + 20, (top + bot) / 2, 90)
    # sacks
    sy = [top + (bot - top) * (i + .5) / 5 for i in range(5)]
    sk = [paste(f'sack{i}', cols[1] - 40, y, h=200) for i, y in enumerate(sy)]
    # packages
    pk = [paste(f'pkg{r}', cols[2] + 20, y, w=300) for r, y in enumerate(rows)]
    links = {0: [0, 1, 3], 1: [0, 2, 4], 2: [1, 3, 4], 3: [0, 2, 4]}
    for r, ss in links.items():
        for s in ss:
            dotted((sk[s][2] + 10, sy[s]), (pk[r][0] + 30, rows[r]))
    for s in range(5):
        d.ellipse((sk[s][2] + 2, sy[s] - 9, sk[s][2] + 20, sy[s] + 9), fill=G, outline=D, width=2)
    pill(T['randomization'], (sk[0][2] + pk[0][0]) / 2 + 10, (top + bot) / 2, 380, 130, fill='white', fg=D, font=Font(44))
    # forms, trials
    for r, y in enumerate(rows):
        fm = paste(f'form{r}', cols[3], y, h=230)
        tr = paste(f'trial{r}', cols[4], y, w=380)
        arrow(pk[r][2] + 20, y, 70); arrow(fm[2] + 30, y, 70); arrow(tr[2] + 15, y, 60)
    # data sources
    dt = [paste(f'data{i}', cols[5] - 20, y, w=210, h=250) for i, y in enumerate(rows)]
    for i, b in enumerate(dt):
        p = (b[2] + 15, rows[i]); q = (ana[0] - 40, (top + bot) / 2 - 90 + 60 * i)
        dotted(p, (p[0] + 40, p[1])); dotted((p[0] + 40, p[1]), (p[0] + 40, q[1])); dotted((p[0] + 40, q[1]), q)
        arrow(q[0], q[1], 34)
    # feedback
    for r, y in enumerate(rows):
        fb = paste(f'fb{r}', cols[7] + 30, y, w=300, h=260)
        p0 = (ana[2] + 25, (top + bot) / 2); mx = ana[2] + 60
        dotted(p0, (mx, p0[1])); dotted((mx, p0[1]), (mx, y)); dotted((mx, y), (fb[0] - 50, y)); arrow(fb[0] - 50, y, 40)

for lang, T in LABELS.items():
    d = Canvas()
    draw(T)
    suffix = '' if lang == 'en' else '.' + lang
    svg = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" lang="{lang}">',
           f'<rect width="{W}" height="{H}" fill="white"/>'] + d.out + ['</svg>']
    with open(f'assets/img/figures/03/tricot-workflow{suffix}.svg', 'w') as f:
        f.write('\n'.join(svg) + '\n')
