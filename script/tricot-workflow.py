"""Draw the tricot workflow left to right from the icons in assets/img/figures/03/workflow-parts.

Run from the repository root: python3 script/tricot-workflow.py
"""
PARTS = 'assets/img/figures/03/workflow-parts/'
from PIL import Image, ImageDraw, ImageFont
W, H = 3600, 1700
G, D, O, L = (118, 170, 104), (61, 104, 58), (227, 153, 106), (205, 220, 190)
img = Image.new('RGB', (W, H), 'white'); d = ImageDraw.Draw(img)
F = '/usr/share/fonts/opentype/inter/Inter-SemiBold.otf'
fp, fph = ImageFont.truetype(F, 30), ImageFont.truetype(F, 34)
cols = [W * (i + .5) / 8 for i in range(8)]
top, bot = 300, H - 40
rows = [top + (bot - top) * (r + .5) / 4 for r in range(4)]

def paste(name, cx, cy, w=None, h=None):
    p = Image.open(PARTS + name + '.png').convert('RGB')
    sc = min((w or 1e9) / p.width, (h or 1e9) / p.height)
    p = p.resize((int(p.width * sc), int(p.height * sc)), Image.LANCZOS)
    x, y = int(cx - p.width / 2), int(cy - p.height / 2); img.paste(p, (x, y)); return (x, y, x + p.width, y + p.height)

def pill(text, cx, cy, w, h, fill=G, fg='white', outline=D, font=fp):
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
    import math
    n = int(math.dist(p, q) / step)
    for i in range(n + 1):
        t = i / max(n, 1); x = p[0] + (q[0] - p[0]) * t; y = p[1] + (q[1] - p[1]) * t
        d.ellipse((x - r, y - r, x + r, y + r), fill=col)

# phases
phases = [('DESIGN', 0, 1, O), ('IMPLEMENTATION', 2, 4, O), ('REPORT', 5, 6, O), ('SHARE', 7, 7, O)]
for name, a, b, c in phases:
    x0, x1 = W * a / 8 + 25, W * (b + 1) / 8 - 25
    d.line((x0, 95, x1, 95), fill=D, width=4); d.line((x0, 95, x0, 120), fill=D, width=4); d.line((x1, 95, x1, 120), fill=D, width=4)
    pill(name, (x0 + x1) / 2, 95, max(260, len(name) * 26 + 80), 64, fill=c, outline=(150, 85, 45), font=fph)
# column pills
labels = ['EXPERIMENTAL\nDESIGN', 'TECHNOLOGY\nOPTIONS', 'BLIND TRIAL\nPACKAGES', 'FARMER\nREGISTRATION', 'TRIALS ON\nFARM',
          'DATA\nAGGREGATION', 'ANALYSIS', 'FEEDBACK TO\nFARMERS']
for i, t in enumerate(labels):
    pill(t, cols[i], 200, 380, 96)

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
pill('BALANCED\nRANDOMIZATION', (sk[0][2] + pk[0][0]) / 2 + 10, (top + bot) / 2, 300, 96, fill='white', fg=D, font=ImageFont.truetype(F, 26))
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
img.save('assets/img/figures/03/tricot-workflow.png', optimize=True)
