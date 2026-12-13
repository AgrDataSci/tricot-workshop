"""Draw the jars of chocolates for the jar exercises of sessions 02 and 03.

assets/img/figures/02/jar.svg          one jar, for the wisdom of crowds guess
assets/img/figures/03/six-jars.svg     six numbered jars, for the jar tricot

The drawings hold no words, only the jar numbers, so they serve all languages.
Chocolates settle from the bottom of each jar, with a little jitter. The six jars
hold 30 to 120 chocolates, out of order, as in the example of script/jar-tricot.R.

Run from the repository root:
    python3 script/jar-figures.py
"""

import math
import random

GLASS = "#9aa8a0"
LID = "#34512f"
INK = "#18231a"
CHOC = ["#5a3a22", "#6b4630", "#4a2e1a"]
FONT = "Inter, Helvetica Neue, Arial, sans-serif"


def jar(x, y, w, h, n, r, rng, label=None):
    """A jar with its top left corner at (x, y), holding n chocolates of radius r."""
    out = []
    neck = w * 0.12
    out.append(f'<rect x="{x + neck:.1f}" y="{y:.1f}" width="{w - 2 * neck:.1f}" height="{h * 0.07:.1f}" rx="4" fill="{LID}"/>')
    body_y = y + h * 0.07
    body_h = h - h * 0.07
    out.append(f'<rect x="{x:.1f}" y="{body_y + 4:.1f}" width="{w:.1f}" height="{body_h - 4:.1f}" rx="{w * 0.16:.1f}" fill="#ffffff" fill-opacity="0.55" stroke="{GLASS}" stroke-width="3"/>')
    pad = r + 5
    dx = 2 * r + 1.2
    dy = dx * math.sqrt(3) / 2
    spots = []
    row = 0
    yy = body_y + body_h - pad
    while yy > body_y + pad + 8:
        off = (row % 2) * dx / 2
        xx = x + pad + off
        while xx < x + w - pad:
            spots.append((xx, yy))
            xx += dx
        yy -= dy
        row += 1
    if n > len(spots):
        raise ValueError(f"{n} chocolates do not fit in a jar with {len(spots)} places")
    for cx, cy in spots[:n]:
        cx += rng.uniform(-0.8, 0.8)
        cy += rng.uniform(-0.8, 0.8)
        out.append(f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r}" fill="{rng.choice(CHOC)}"/>')
    if label is not None:
        out.append(f'<text x="{x + w / 2:.1f}" y="{y + h + 38:.1f}" text-anchor="middle" font-family="{FONT}" font-size="30" font-weight="700" fill="{INK}">{label}</text>')
    return "\n".join(out)


def svg(width, height, body, title):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}" role="img">\n'
            f'<title>{title}</title>\n{body}\n</svg>\n')


rng = random.Random(7)
one = jar(20, 10, 260, 380, 87, 13, rng)
with open("assets/img/figures/02/jar.svg", "w") as f:
    f.write(svg(300, 400, one, "A jar of chocolates"))

rng = random.Random(11)
counts = [60, 120, 30, 90, 45, 75]
w, h, gap = 170, 250, 42
parts = [jar(10 + i * (w + gap), 10, w, h, n, 6, rng, label=i + 1) for i, n in enumerate(counts)]
with open("assets/img/figures/03/six-jars.svg", "w") as f:
    f.write(svg(10 + 6 * w + 5 * gap + 10, h + 60, "\n".join(parts), "Six numbered jars of chocolates"))
print("done")
