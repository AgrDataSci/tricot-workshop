"""Draw the distribution of guesses in Galton's ox-weighing competition.

The curve is a normal distribution with the mean of the guesses (1,197 lb)
and a standard deviation of 55 lb, taken from the probable error of 37 lb
that Galton reported (sd = p.e. / 0.6745). The two lines mark the average
guess and the dressed weight of the ox (1,198 lb).

Galton F (1907) Vox populi. Nature 75, 450-451.

Run from the repository root:
    python3 script/wisdom-of-crowds-curve.py
"""

import math

MEAN = 1197
SD = 37 / 0.6745
ACTUAL = 1198
X0, X1 = 1030, 1370

W, H = 560, 330
LEFT, RIGHT, TOP, BOTTOM = 20, 20, 70, 60
# Data colours from ColorBrewer Dark2, colour-blind safe: guesses teal, actual weight orange
DKG, LTG, BUR, INK = "#1b9e77", "#cfe9e0", "#d95f02", "#18231a"
FONT = "Inter, Helvetica Neue, Arial, sans-serif"


def sx(x):
    return LEFT + (x - X0) / (X1 - X0) * (W - LEFT - RIGHT)


def density(x):
    return math.exp(-0.5 * ((x - MEAN) / SD) ** 2)


def sy(d):
    return H - BOTTOM - d * (H - TOP - BOTTOM)


xs = [X0 + i * (X1 - X0) / 200 for i in range(201)]
line = " ".join(f"{sx(x):.1f},{sy(density(x)):.1f}" for x in xs)
area = f"{sx(X0):.1f},{sy(0):.1f} {line} {sx(X1):.1f},{sy(0):.1f}"

parts = [
    f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" font-family="{FONT}">',
    f'<polygon points="{area}" fill="{LTG}"/>',
    f'<polyline points="{line}" fill="none" stroke="{DKG}" stroke-width="3"/>',
    f'<line x1="{sx(X0)}" y1="{sy(0)}" x2="{sx(X1)}" y2="{sy(0)}" stroke="{INK}" stroke-width="1.5"/>',
]
for t in range(1050, 1351, 100):
    parts.append(f'<line x1="{sx(t):.1f}" y1="{sy(0)}" x2="{sx(t):.1f}" y2="{sy(0) + 6}" stroke="{INK}" stroke-width="1.5"/>')
    parts.append(f'<text x="{sx(t):.1f}" y="{sy(0) + 26}" font-size="21" text-anchor="middle" fill="{INK}">{t:,}</text>')
parts.append(f'<text x="{W / 2}" y="{H - 6}" font-size="21" text-anchor="middle" fill="{INK}">Guessed weight (lb)</text>')

# average guess, dashed, label to the left
ax = sx(MEAN)
parts.append(f'<line x1="{ax:.1f}" y1="{sy(1.08):.1f}" x2="{ax:.1f}" y2="{sy(0)}" stroke="{DKG}" stroke-width="3" stroke-dasharray="7 5"/>')
parts.append(f'<text x="{ax - 10:.1f}" y="{sy(1.08) - 8:.1f}" font-size="21" font-weight="700" text-anchor="end" fill="{DKG}">Average guess</text>')
# actual weight, solid, label to the right
rx = sx(ACTUAL) + 4
parts.append(f'<line x1="{rx:.1f}" y1="{sy(1.08):.1f}" x2="{rx:.1f}" y2="{sy(0)}" stroke="{BUR}" stroke-width="3"/>')
parts.append(f'<text x="{rx + 10:.1f}" y="{sy(1.08) - 8:.1f}" font-size="21" font-weight="700" text-anchor="start" fill="{BUR}">Actual weight</text>')
parts.append("</svg>")

with open("assets/img/figures/02/wisdom-of-crowds-curve.svg", "w") as f:
    f.write("\n".join(parts) + "\n")
