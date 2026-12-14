"""Draw the QR codes of the thank-you slide, one per language, each to the home page of that language.

assets/img/qr/site-en.svg, site-fr.svg, site-es.svg, site-pt.svg, site-sw.svg, site-nb.svg

Run from the repository root after the site moves to another address:
    python3 script/qr-codes.py
Needs the Python package qrcode.
"""
import os

import qrcode
import qrcode.image.svg

SITE = "https://agrdatasci.github.io/tricot-workshop/"
LANGS = {"en": "", "fr": "fr/", "es": "es/", "pt": "pt/", "sw": "sw/", "nb": "nb/"}
INK = "#34512f"  # dark green of the slides, dark enough to scan

os.makedirs("assets/img/qr", exist_ok=True)
for lang, path in LANGS.items():
    qr = qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_M, border=2)
    qr.add_data(SITE + path)
    qr.make(fit=True)
    img = qr.make_image(image_factory=qrcode.image.svg.SvgPathFillImage)
    svg = img.to_string(encoding="unicode").replace('fill="#000000"', f'fill="{INK}"')
    with open(f"assets/img/qr/site-{lang}.svg", "w") as f:
        f.write(svg)
    print(lang, SITE + path)
