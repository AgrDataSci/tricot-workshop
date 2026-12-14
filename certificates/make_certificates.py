"""Make certificates of completion for a workshop, one page per participant.

Reads a course file (YAML) and a participant list (CSV with a `name` column),
draws every word on the blank background in template/blank.pdf, and writes

  output/certificates.pdf            all certificates, one per page, to print
  output/individual/<name>.pdf       one file per participant, to send
  output/certificates-individual.zip the individual files in one archive

Usage, from anywhere:

  python3 certificates/make_certificates.py course.yml participants.csv
  python3 certificates/make_certificates.py course.yml participants.csv --sample

--sample writes only the first certificate to output/sample.pdf and
output/sample.png, to check the layout before making the full set.

Needs pymupdf, pyyaml and pillow (pip install pymupdf pyyaml pillow).
"""
import argparse
import csv
import datetime as dt
import json
import re
import shutil
import sys
import urllib.request
import zipfile
from pathlib import Path

import pymupdf as fitz
import yaml
from PIL import Image, ImageChops

HERE = Path(__file__).resolve().parent
BLANK = HERE / "template" / "blank.pdf"
FONT_REGULAR = HERE / "fonts" / "Inter-Regular.otf"
FONT_LIGHT = HERE / "fonts" / "Inter-Light.otf"
LOGO_CACHE = HERE / ".cache" / "logos"
LOGO_SOURCE = "https://raw.githubusercontent.com/AgrDataSci/maniva-reports/main/logos/"

GREEN = (0x3d / 255, 0x6a / 255, 0x2f / 255)
BLACK = (0, 0, 0)

# Every word on the certificate. Add a language by copying the "en" block.
# A person who knows the language reviews a translation before it is used.
LABELS = {
    "en": {
        "heading": ["CERTIFICATE", "OF COMPLETION"],
        "presented": "THIS CERTIFICATE IS HEREBY PRESENTED TO",
        "body": "By {issuer} in recognition of having successfully completed the "
                "{days}-day course on “{course}” from {start} to {end} in {place}.",
        "body_one_day": "By {issuer} in recognition of having successfully completed the "
                        "course on “{course}” on {start} in {place}.",
        "project": "Implemented under {project}.",
    },
}

# Layout, in points on a US Letter landscape page (792 x 612)
RIGHT = 722            # right edge of the heading, name and body text
BODY_LEFT = 205        # left limit of the body text
HEAD_BASE = [122, 204]
PRESENTED_BASE = 249
NAME_BASE = 301
BODY_BASE, BODY_STEP = 345, 21
SIG_LINE_Y = 489
SIG_BLOCKS = {          # x range of the signature line, left and right slot
    "left": (278, 482),
    "right": (515, 718),
}
SIG_TEXT_STEP = 14.5
COLUMN_X = (44, 192)    # logo column under the ribbon
RIBBON_LOGO = fitz.Rect(72, 263, 164, 373)


def die(msg):
    sys.exit(f"make_certificates: {msg}")


def read_course(path):
    course = yaml.safe_load(Path(path).read_text(encoding="utf-8"))
    for key in ("issuer", "course", "start", "place", "signees"):
        if not course.get(key):
            die(f"'{key}' is missing in {path}")
    if not 1 <= len(course["signees"]) <= 2:
        die("give one or two signees")
    course.setdefault("end", course["start"])
    course.setdefault("language", "en")
    course.setdefault("date_format", "%d-%m-%Y")
    if course["language"] not in LABELS:
        die(f"no labels for language '{course['language']}', add them to LABELS")
    return course


def read_participants(path):
    with open(path, newline="", encoding="utf-8-sig") as f:
        rows = list(csv.DictReader(f))
    if not rows or "name" not in rows[0]:
        die(f"{path} needs a 'name' column")
    names = [" ".join(r["name"].split()) for r in rows if r["name"].strip()]
    if len(set(names)) < len(names):
        dup = sorted({n for n in names if names.count(n) > 1})
        die(f"duplicate names in {path}: {', '.join(dup)}")
    return names


def as_date(x):
    return x if isinstance(x, dt.date) else dt.date.fromisoformat(str(x))


def resolve_logo(entry, base):
    """A logo is a file path, or an id from maniva-reports/logos/registry.json."""
    p = (base / entry)
    if p.suffix and p.exists():
        return p
    LOGO_CACHE.mkdir(parents=True, exist_ok=True)
    cached = LOGO_CACHE / f"{entry}.png"
    if not cached.exists():
        try:
            reg = json.load(urllib.request.urlopen(LOGO_SOURCE + "registry.json", timeout=30))
            files = {v["id"]: v["files"]["png"] for i in reg["institutions"]
                     for v in i["variants"] if "png" in v.get("files", {})}
            if entry not in files:
                die(f"logo '{entry}' is not in the maniva-reports registry")
            with urllib.request.urlopen(LOGO_SOURCE + files[entry], timeout=30) as r:
                cached.write_bytes(r.read())
        except OSError as e:
            die(f"cannot download logo '{entry}' ({e}). Save it as {cached} or give a file path")
    return cached


def trim(path):
    """Copy of a logo without its empty margins, so logos line up by what shows."""
    out = HERE / ".cache" / "trimmed" / (Path(path).stem + ".png")
    if out.exists() and out.stat().st_mtime >= Path(path).stat().st_mtime:
        return out
    im = Image.open(path).convert("RGBA")
    white = Image.new("RGBA", im.size, (255, 255, 255, 255))
    flat = Image.alpha_composite(white, im).convert("RGB")
    box = ImageChops.difference(flat, Image.new("RGB", im.size, (255, 255, 255))).getbbox()
    out.parent.mkdir(parents=True, exist_ok=True)
    (im.crop(box) if box else im).save(out)
    return out


def wrap(text, font, size, width):
    lines, line = [], ""
    for word in text.split():
        trial = f"{line} {word}".strip()
        if font.text_length(trial, size) <= width or not line:
            line = trial
        else:
            lines.append(line)
            line = word
    lines.append(line)
    return lines


class Certificate:
    def __init__(self, course, base):
        self.c = course
        self.lab = LABELS[course["language"]]
        self.reg = fitz.Font(fontfile=str(FONT_REGULAR))
        self.light = fitz.Font(fontfile=str(FONT_LIGHT))
        start, end = as_date(course["start"]), as_date(course["end"])
        if end < start:
            die("'end' comes before 'start'")
        fmt = course["date_format"]
        key = "body" if end > start else "body_one_day"
        body = self.lab[key].format(
            issuer=course["issuer"], course=course["course"], place=course["place"],
            days=(end - start).days + 1, start=start.strftime(fmt), end=end.strftime(fmt))
        if course.get("project"):
            body += " " + self.lab["project"].format(project=course["project"])
        self.body_size = 14
        self.body = wrap(body, self.reg, self.body_size, RIGHT - BODY_LEFT)
        while len(self.body) > 5 and self.body_size > 11:
            self.body_size -= 0.5
            self.body = wrap(body, self.reg, self.body_size, RIGHT - BODY_LEFT)
        self.logos = [trim(resolve_logo(x, base)) for x in course.get("logos") or []]
        self.ribbon = trim(resolve_logo(course["ribbon_logo"], base)) if course.get("ribbon_logo") else None
        self.signees = []
        for s in course["signees"]:
            sig = s.get("signature")
            if sig:
                sig = base / sig
                if not sig.exists():
                    die(f"signature file not found: {sig}")
            lines = [s["name"]] + list(s.get("title") or [])
            if len(lines) > 4:
                die(f"signee '{s['name']}' has more than four lines, shorten the title")
            self.signees.append((lines, sig))

    def text(self, page, x, y, s, size, font, name, color=BLACK):
        page.insert_text((x, y), s, fontname=name, fontsize=size, color=color)

    def right(self, page, y, s, size, font, name, color=BLACK):
        self.text(page, RIGHT - font.text_length(s, size), y, s, size, font, name, color)

    def draw(self, doc, name):
        doc.insert_pdf(fitz.open(BLANK))
        page = doc[-1]
        page.insert_font(fontname="inter", fontfile=str(FONT_REGULAR))
        page.insert_font(fontname="interlight", fontfile=str(FONT_LIGHT))
        for y, s in zip(HEAD_BASE, self.lab["heading"]):
            self.right(page, y, s, 54, self.light, "interlight")
        self.right(page, PRESENTED_BASE, self.lab["presented"], 13, self.reg, "inter")
        size = 32
        while self.light.text_length(name, size) > RIGHT - BODY_LEFT and size > 18:
            size -= 1
        self.right(page, NAME_BASE, name, size, self.light, "interlight", GREEN)
        for i, line in enumerate(self.body):
            self.right(page, BODY_BASE + i * BODY_STEP, line, self.body_size, self.reg, "inter")
        self.draw_signees(page)
        self.draw_logos(page)
        return page

    def draw_signees(self, page):
        slots = ["right"] if len(self.signees) == 1 else ["left", "right"]
        for (lines, sig), slot in zip(self.signees, slots):
            x0, x1 = SIG_BLOCKS[slot]
            cx = (x0 + x1) / 2
            page.draw_line((x0, SIG_LINE_Y), (x1, SIG_LINE_Y), color=BLACK, width=0.75)
            if sig:
                page.insert_image(fitz.Rect(cx - 70, SIG_LINE_Y - 46, cx + 70, SIG_LINE_Y + 12),
                                  filename=str(sig), keep_proportion=True)
            for i, line in enumerate(lines):
                size = 9.5
                while self.reg.text_length(line, size) > x1 - x0 and size > 7:
                    size -= 0.25
                w = self.reg.text_length(line, size)
                self.text(page, cx - w / 2, SIG_LINE_Y + 19 + i * SIG_TEXT_STEP, line, size, self.reg, "inter")

    def draw_logos(self, page):
        cx = (COLUMN_X[0] + COLUMN_X[1]) / 2
        if self.ribbon:
            page.insert_image(RIBBON_LOGO, filename=str(self.ribbon), keep_proportion=True)
        if not self.logos:
            return
        top = 392 if self.ribbon else 300
        bottom, gap, maxw = 560, 14, COLUMN_X[1] - COLUMN_X[0]
        slot_h = (bottom - top - gap * (len(self.logos) - 1)) / len(self.logos)
        sizes = []
        for p in self.logos:
            pix = fitz.Pixmap(str(p))
            aspect = pix.width / pix.height
            # same visual area for every logo, within the column and its slot
            lw = min(maxw - 8, slot_h * aspect, (5200 * aspect) ** 0.5)
            sizes.append((lw, lw / aspect))
        y = top + (bottom - top - sum(h for _, h in sizes) - gap * (len(sizes) - 1)) / 2
        y = min(y, top + 6)
        for p, (lw, lh) in zip(self.logos, sizes):
            page.insert_image(fitz.Rect(cx - lw / 2, y, cx + lw / 2, y + lh), filename=str(p))
            y += lh + gap


def safe(name):
    return re.sub(r"[^\w .-]", "", name, flags=re.UNICODE).strip()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("course")
    ap.add_argument("participants")
    ap.add_argument("--out", default=None, help="output folder, default certificates/output")
    ap.add_argument("--sample", action="store_true", help="write only the first certificate")
    a = ap.parse_args()

    course = read_course(a.course)
    names = read_participants(a.participants)
    cert = Certificate(course, Path(a.course).resolve().parent)
    out = Path(a.out) if a.out else HERE / "output"
    out.mkdir(parents=True, exist_ok=True)
    meta = {"title": f"Certificate of completion, {course['course']}", "author": course["issuer"],
            "creator": "tricot-workshop certificates", "producer": "", "subject": "", "keywords": ""}

    if a.sample:
        doc = fitz.open()
        cert.draw(doc, names[0])
        doc.set_metadata(meta)
        doc.save(out / "sample.pdf", garbage=4, deflate=True)
        doc[0].get_pixmap(dpi=110).save(out / "sample.png")
        print(f"wrote {out / 'sample.pdf'} and sample.png")
        return

    ind = out / "individual"
    shutil.rmtree(ind, ignore_errors=True)
    ind.mkdir()
    full = fitz.open()
    with zipfile.ZipFile(out / "certificates-individual.zip", "w", zipfile.ZIP_DEFLATED) as z:
        for n in names:
            one = fitz.open()
            cert.draw(one, n)
            one.set_metadata(meta | {"title": f"Certificate of completion, {n}"})
            f = ind / f"Certificate {safe(n)}.pdf"
            one.save(f, garbage=4, deflate=True)
            z.write(f, arcname=f.name)
            full.insert_pdf(one)
    full.set_metadata(meta)
    full.save(out / "certificates.pdf", garbage=4, deflate=True)
    print(f"wrote {len(names)} certificates to {out}")


if __name__ == "__main__":
    main()
