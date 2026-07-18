#!/usr/bin/env python3
"""
Generate Ogham.ttf programmatically.

Ogham is a geometric alphabet written along a central stemline (the *druim*).
Each of the 20 primary letters (feda) is 1-5 strokes in one of four groups
(aicmi):
  - Aicme Beithe (B group): strokes on ONE side (below the horizontal line)
  - Aicme hUatha (H group): strokes on the OTHER side (above the line)
  - Aicme Muine (M group): strokes crossing the line DIAGONALLY
  - Aicme Ailme (A group, vowels): short strokes crossing PERPENDICULAR

The stemline spans the full advance width of every glyph, so consecutive
letters join into one continuous line, exactly like an inscribed Ogham stone.

Latin letters A-Z are mapped 1:1 onto Ogham feda (historical transliteration:
J=I, K=C, V=F, W=U, Y=I, Z=Straif, P->Beithe, X->Muine-3).

Output: Ogham/Resources/Ogham.ttf  (family "Ogham")
Also renders tools/ref/ogham_preview.png for inspection.
"""
import os
import string

from fontTools.fontBuilder import FontBuilder
from fontTools.pens.ttGlyphPen import TTGlyphPen

UPM = 1000
ASCENT = 820
DESCENT = -180
MID = 500          # stemline y (font y-up)
DRUIM = 34         # stemline thickness
STROKE_W = 50      # stroke thickness
GAP = 80           # spacing between strokes within a letter
PAD = 78           # padding each side of the stroke block
LEN = 235          # perpendicular stroke length (B / H groups)
VHALF = 165        # vowel half-length (crossing perpendicular)
DLEN = 205         # diagonal half-height
DSHIFT = 150       # diagonal horizontal shift (slant)

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
OUT = os.path.join(ROOT, "Ogham", "Resources", "Ogham.ttf")

LETTERS = list(string.ascii_uppercase)

# (group, position 1..5). Groups: B=below, H=above, M=diagonal, V=vowel-cross
MAP = {
    "A": ("V", 1), "O": ("V", 2), "U": ("V", 3), "E": ("V", 4), "I": ("V", 5),
    "B": ("B", 1), "L": ("B", 2), "F": ("B", 3), "S": ("B", 4), "N": ("B", 5),
    "H": ("H", 1), "D": ("H", 2), "T": ("H", 3), "C": ("H", 4), "Q": ("H", 5),
    "M": ("M", 1), "G": ("M", 2), "R": ("M", 5),
    "P": ("B", 1), "V": ("B", 3), "W": ("V", 3), "J": ("V", 5),
    "K": ("H", 4), "Y": ("V", 5), "X": ("M", 3), "Z": ("M", 4),
}


def rect(pen, x0, y0, x1, y1):
    """Axis-aligned filled rectangle (clockwise contour)."""
    pen.moveTo((x0, y0))
    pen.lineTo((x0, y1))
    pen.lineTo((x1, y1))
    pen.lineTo((x1, y0))
    pen.closePath()


def para(pen, cx, half_w):
    """Slanted parallelogram crossing the stemline (diagonal stroke)."""
    x_bot = cx - DSHIFT
    x_top = cx + DSHIFT
    yb = MID - DLEN
    yt = MID + DLEN
    pen.moveTo((x_bot - half_w, yb))
    pen.lineTo((x_top - half_w, yt))
    pen.lineTo((x_top + half_w, yt))
    pen.lineTo((x_bot + half_w, yb))
    pen.closePath()


def block_width(n):
    return (n - 1) * GAP + STROKE_W


def advance_for(n):
    return int(2 * PAD + block_width(n))


def build_letter(letter):
    group, n = MAP[letter]
    adv = advance_for(n)
    pen = TTGlyphPen(None)
    # stemline spans the whole advance so glyphs connect
    rect(pen, 0, MID - DRIUM_HALF(), adv, MID + DRIUM_HALF())
    # strokes, centered in the block
    bw = block_width(n)
    first_cx = PAD + STROKE_W / 2.0
    for i in range(n):
        cx = first_cx + i * GAP
        if group == "B":       # below the line
            rect(pen, cx - STROKE_W / 2, MID - LEN, cx + STROKE_W / 2, MID)
        elif group == "H":     # above the line
            rect(pen, cx - STROKE_W / 2, MID, cx + STROKE_W / 2, MID + LEN)
        elif group == "V":     # vowel: perpendicular crossing
            rect(pen, cx - STROKE_W / 2, MID - VHALF, cx + STROKE_W / 2, MID + VHALF)
        elif group == "M":     # diagonal crossing
            para(pen, cx, STROKE_W / 2)
    return pen.glyph(), adv


def DRIUM_HALF():
    return DRUIM / 2.0


def main():
    order = [".notdef", "space"] + LETTERS
    glyphs, adv = {}, {}

    p = TTGlyphPen(None)
    glyphs[".notdef"] = p.glyph(); adv[".notdef"] = (advance_for(3), 0)

    # space: stemline continues through the gap (Ogham text is continuous)
    p = TTGlyphPen(None)
    rect(p, 0, MID - DRIUM_HALF(), 240, MID + DRIUM_HALF())
    glyphs["space"] = p.glyph(); adv["space"] = (240, 0)

    for L in LETTERS:
        g, w = build_letter(L)
        glyphs[L] = g
        adv[L] = (w, 0)

    cmap = {ord(" "): "space"}
    for L in LETTERS:
        cmap[ord(L)] = L
        cmap[ord(L.lower())] = L

    fb = FontBuilder(UPM, isTTF=True)
    fb.setupGlyphOrder(order)
    fb.setupCharacterMap(cmap)
    fb.setupGlyf(glyphs)
    fb.setupHorizontalMetrics({n: adv.get(n, (600, 0)) for n in order})
    fb.setupHorizontalHeader(ascent=ASCENT, descent=DESCENT)
    fb.setupNameTable(dict(
        familyName="Ogham", styleName="Regular", fullName="Ogham Regular",
        psName="Ogham-Regular", version="Version 1.0",
        copyright="Ogham app. Geometric feda based on public-domain historical forms.",
    ))
    fb.setupOS2(sTypoAscender=ASCENT, sTypoDescender=DESCENT,
                usWinAscent=ASCENT, usWinDescent=abs(DESCENT))
    fb.setupPost()
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    fb.save(OUT)
    print("Wrote", OUT)


if __name__ == "__main__":
    main()
