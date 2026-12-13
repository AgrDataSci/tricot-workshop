"""Draw the photo collages, five photos in curved panels with one shared layout.

tricot-collage.jpg, for the home page, the README and session 01: a market from
above in Asia (Krishnasis Ghosh), farmers with amaranth in Benin, a walk in a rice
field in Colombia and a farmer with an enumerator in Tanzania (Neil Palmer), and
farmers reading their results in Honduras (Jonathan Steinke).

abc-collage.jpg, for session 03: three options A, B and C in India (Rashmi Yadav),
Nigeria (Abolore Bello), Ecuador (Kauê de Sousa), Honduras (Jonathan Steinke) and
Benin (Neil Palmer).

participation-collage.jpg, for session 02: farmers taking part in research in Laos
and Ecuador (Kauê de Sousa), Honduras (Jonathan Steinke), Benin and Tanzania
(Neil Palmer).

Photos are only scaled and cropped, never retouched. Credit them wherever a
collage is shown, as in assets/img/photos/CREDITS.md.
Run from the repository root: python3 script/tricot-collage.py
"""
import math
from PIL import Image, ImageDraw, ImageOps

P = 'assets/img/photos/'
W, H, S = 1920, 1080, 3  # S supersamples the masks for smooth edges


def bez(p0, p1, p2, p3, n=200):
    return [tuple((1 - t) ** 3 * a + 3 * (1 - t) ** 2 * t * b + 3 * (1 - t) * t ** 2 * c + t ** 3 * d
                  for a, b, c, d in zip(p0, p1, p2, p3)) for t in [i / n for i in range(n + 1)]]


A, B = (1480, 560), (600, 500)
L1 = bez((760, 0), (680, 120), (630, 300), B)
L2 = bez(B, (680, 700), (780, 930), (790, 1080))
R1 = bez((1250, 0), (1420, 150), (1490, 380), A)
R2 = bez(A, (1320, 690), (1010, 850), (900, 1080))
V = bez((0, 520), (200, 480), (430, 465), B)
HC = bez(A, (1620, 575), (1780, 545), (1920, 530))
rev = lambda c: c[::-1]

TL = [(0, 0)] + L1 + rev(V)
BL = V + L2 + [(0, 1080)]
CENTRE = L1 + L2 + rev(R2) + rev(R1)
TR = [(1920, 0), (1920, 530)] + rev(HC) + rev(R1)
BR = HC + [(1920, 1080)] + rev(R2)

# for each collage: panel, photo, scale and position of the photo's top left corner
COLLAGES = {
    'tricot-collage.jpg': [
        (TL, 'vegetable-market-above.jpg', 0.72, -622.4, -171.2),
        (BL, 'benin-32.jpg', 0.6, -160, 441),
        (CENTRE, 'colombia-rice-walk.jpg', 0.9035, 40.6, 0),
        (TR, 'tanzania-19.jpg', 0.5302, 1128.8, 0),
        (BR, 'honduras-feedback-meeting.jpg', 0.7722, 900, 528.1),
    ],
    'abc-collage.jpg': [
        (TL, 'india-abc.jpg', 1.024, -160, 0),
        (BL, 'nigeria-cassava-abc.jpg', 0.7, -126, 446),
        (CENTRE, 'bean-plants-evaluation.jpg', 0.6199, 365.1, -407.8),
        (TR, 'honduras-farmer-plots.jpg', 0.7158, 917.8, 0),
        (BR, 'benin-35.jpg', 1.0, 620, 470),
    ],
    'participation-collage.jpg': [
        (TL, 'laos-trait-scoring.jpg', 0.4901, -228, -221),
        (BL, 'honduras-farmers-observation-sheets.jpg', 0.8328, -237.9, 480.4),
        (CENTRE, 'ecuador-workshop-05.jpg', 0.8565, 453.2, 0),
        (TR, 'benin-31.jpg', 0.5297, 1243.9, 0),
        (BR, 'tanzania-05.jpg', 0.6375, 900, 521.2),
    ],
}

for outname, panels in COLLAGES.items():
    out = Image.new('RGB', (W, H), 'white')
    for poly, name, s, ox, oy in panels:
        im = ImageOps.exif_transpose(Image.open(P + name)).convert('RGB')
        im = im.resize((math.ceil(im.width * s) + 1, math.ceil(im.height * s) + 1), Image.LANCZOS)
        layer = Image.new('RGB', (W, H))
        layer.paste(im, (int(round(ox)), int(round(oy))))
        mask = Image.new('L', (W * S, H * S), 0)
        ImageDraw.Draw(mask).polygon([(x * S, y * S) for x, y in poly], fill=255)
        out.paste(layer, (0, 0), mask.resize((W, H), Image.LANCZOS))
    # white curved dividers
    mask = Image.new('L', (W * S, H * S), 0)
    d = ImageDraw.Draw(mask)
    for c in [L1, L2, R1, R2, V, HC]:
        d.line([(x * S, y * S) for x, y in c], fill=255, width=11 * S, joint='curve')
    out.paste(Image.new('RGB', (W, H), 'white'), (0, 0), mask.resize((W, H), Image.LANCZOS))
    out.save(P + outname, quality=85)
