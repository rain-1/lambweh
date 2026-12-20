"""Render the adjacent Markdown working paper. See paper/README.md."""

import re
from pathlib import Path
from xml.sax.saxutils import escape

from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

HERE = Path(__file__).resolve().parent
OUT = HERE.parent / "output/pdf/finite-chains.pdf"
OUT.parent.mkdir(exist_ok=True, parents=True)
pages = (HERE / "finite-chains.md").read_text().strip().split("\n---\n")
fonts = Path("/usr/share/fonts/truetype")
for key, file in {
    "Body": "noto/NotoSerif-Regular",
    "Strong": "noto/NotoSerif-Bold",
    "Sans": "noto/NotoSans-Regular",
    "Bold": "noto/NotoSans-Bold",
    "Math": "dejavu/DejaVuSans",
    "Code": "dejavu/DejaVuSansMono",
}.items():
    pdfmetrics.registerFont(TTFont(key, str(fonts / (file + ".ttf"))))
pdfmetrics.registerFontFamily("Body", normal="Body", bold="Strong")
c = Canvas(str(OUT), pagesize=A4, invariant=1)
c.setTitle(pages[0].splitlines()[0][2:])
c.setAuthor("Lambweh research project")
W, H = A4
L = 57
width = W - 2 * L
ink = HexColor("#142d40")
body = HexColor("#1d2c37")
teal = HexColor("#006e68")
muted = HexColor("#49657a")
mist = HexColor("#ecf5f4")
edge = HexColor("#cddadb")


def line(x, y, r, color=edge):
    c.setStrokeColor(color)
    c.setLineWidth(0.65)
    c.line(x, y, r, y)


def text(x, y, s, font="Sans", size=9, color=muted):
    assert all(ord(ch) in pdfmetrics.getFont(font).face.charWidths for ch in s), s
    c.setFillColor(color)
    c.setFont(font, size)
    c.drawString(x, y, s)


def markup(s, font):
    raw = ""
    for ch in s:
        if ord(ch) in pdfmetrics.getFont(font).face.charWidths:
            raw += escape(ch)
        else:
            assert ord(ch) in pdfmetrics.getFont("Math").face.charWidths, ch
            raw += '<font name="Math">' + escape(ch) + "</font>"
    raw = re.sub(r"\*\*(.*?)\*\*", r"<b>\1</b>", raw)
    return re.sub(
        r"\[([^\]]+)\]\(([^)]+)\)",
        r'<link href="\2" color="#006e68"><u>\1</u></link>',
        raw,
    )


def para(s, y, font, size, lead, color, gap, draw):
    p = Paragraph(
        markup(s, font),
        ParagraphStyle(
            "p",
            fontName=font,
            fontSize=size,
            leading=lead,
            textColor=color,
            splitLongWords=False,
        ),
    )
    h = p.wrap(width, 800)[1]
    if draw:
        p.drawOn(c, L, y - h)
    return y - h - gap


def table(b, y, draw):
    rows = [[x.strip() for x in r.strip("|").split("|")] for r in b.splitlines()]
    rows.pop(1)
    sizes = [
        max(
            pdfmetrics.stringWidth(x, "Bold" if not i else "Math", 9)
            for i, x in enumerate(col)
        )
        for col in zip(*rows)
    ]
    gap = (width - sum(sizes)) / len(sizes)
    assert gap >= 8, (b, gap)
    for i, r in enumerate(rows):
        if draw:
            c.setFillColor(
                mist
                if not i
                else HexColor("#f5f8fa")
                if i % 2 == 0
                else HexColor("#ffffff")
            )
            c.rect(L, y - 21, width, 21, fill=1, stroke=0)
            x = L + gap / 2
            for j, s in enumerate(r):
                text(
                    x, y - 14, s, "Bold" if not i else "Math", 9, teal if not i else ink
                )
                x += sizes[j] + gap
        y -= 21
    if draw:
        line(L, y, W - L)
    return y - 11


def render(page, sz, draw):
    y = H - 62
    refs = False
    for b in page.strip().split("\n\n"):
        if b.startswith("# "):
            y = para(b[2:], y, "Bold", 25.5, 31, ink, 10, draw)
        elif b.startswith("## "):
            y = para(b[3:], y - 3, "Bold", 17, 22, ink, 12, draw)
        elif b.startswith("### "):
            refs = b.endswith("References")
            y = para(b[4:], y - 2, "Bold", 11.5, 15, teal, 6, draw)
        elif b.startswith("*Lambweh"):
            y = para(b.strip("*"), y, "Sans", 10, 14, teal, 19, draw)
        elif b.startswith("|"):
            y = table(b, y, draw)
        elif b.startswith("    "):
            lines = [s[4:].rstrip() for s in b.splitlines()]
            h = len(lines) * 16 + 14
            if draw:
                c.setFillColor(mist)
                c.rect(L, y - h, width, h, fill=1, stroke=0)
                c.setFillColor(teal)
                c.rect(L, y - h, 2, h, fill=1, stroke=0)
                for j, s in enumerate(lines):
                    assert pdfmetrics.stringWidth(s, "Code", 10) < width - 18
                    text(L + 11, y - 18 - j * 16, s, "Code", 10, ink)
            y -= h + 12
        elif refs:
            y = para(b, y, "Sans", 9.1, 12.4, body, 3.8, draw)
        else:
            y = para(b, y, "Body", sz, sz * 1.45, body, sz * 0.84, draw)
    return y


for i, page in enumerate(pages, 1):
    title = page.strip().splitlines()[0].lstrip("# ")
    c.bookmarkPage(f"p{i}")
    c.addOutlineEntry(title, f"p{i}")
    text(L, H - 33, "LAMBWEH    /    RESEARCH", "Bold", 8.6, teal)
    text(W - L - 130, H - 33, "FINITE-CHAIN CERTIFICATES", "Bold", 8.6)
    line(L, H - 44, W - L)
    line(L, 46, W - L)
    text(L, 29, "BINARY LAMBDA CALCULUS     /     WORKING PAPER", "Sans", 8)
    text(W - L - 33, 29, f"{i:02}   /   {len(pages):02}", "Bold", 8.5, teal)
    sz = 11.15
    while render(page, sz, False) < 52 and sz > 9:
        sz = round(sz - 0.05, 2)
    y = render(page, sz, True)
    print(i, sz, round(y))
    assert y >= 52
    c.showPage()
c.save()
