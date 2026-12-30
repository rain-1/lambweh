"""Build the frontier working paper from Markdown. See paper/README.md."""
from functools import cache
from pathlib import Path
import re
import csv
from xml.sax.saxutils import escape

from matplotlib.font_manager import FontProperties
from matplotlib.mathtext import MathTextParser
from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

HERE = Path(__file__).resolve().parent
OUT = HERE.parent / "output/pdf/lambweh-frontier.pdf"
OUT.parent.mkdir(exist_ok=True, parents=True)
source = (HERE / "frontier.md").read_text().strip()
pages = source.split("\n---\n")


def check_tables():
    def ledger(name):
        with (HERE.parent/"results"/"paper270"/(name+".csv")).open() as fp:
            return list(csv.DictReader(fp))

    def cells(i):
        return [[cell.strip() for cell in row.strip("|").split("|")]
                for row in pages[i].splitlines() if row.startswith("|")][2:]

    sizes = ledger("sizes")
    open_cases = ledger("holdouts")
    if len(open_cases)!=5255 or len(sizes)!=7:
        raise ValueError("Unexpected paper snapshot")
    census = [[f"{int(r[k]):,}" for k in ("bits","closed","normalizes","no_normal_form",
                                       "open","open_reaches_lambda","open_head_unknown")]
              for r in sizes]
    if cells(0)!=census:
        raise ValueError("Census table disagrees with sizes.csv")
    short = [[r["bits"]+"-"+(r["specialist"] or r["row"]),r["input"],
              "λ" if r["head"]=="halt" else "Open"] for r in open_cases if int(r["bits"])<=47]
    if cells(1)!=short:
        raise ValueError("Small frontier disagrees with holdouts.csv")
    if [(r[0],r[1],r[4]) for r in cells(2)]!=[(r["bits"],f"{int(r['open']):,}",r["leader"]) for r in sizes]:
        raise ValueError("Champion table counts or encodings disagree with sizes.csv")


check_tables()
fontroot = Path("/usr/share/fonts/truetype")
for key,file in {"Body":"noto/NotoSerif-Regular","Strong":"noto/NotoSerif-Bold",
                 "Sans":"noto/NotoSans-Regular","Bold":"noto/NotoSans-Bold",
                 "Symbol":"dejavu/DejaVuSans","Mono":"dejavu/DejaVuSansMono"}.items():
    fm.registerFont(TTFont(key,str(fontroot/(file+".ttf"))))
fm.registerFontFamily("Body",normal="Body",bold="Strong")
navy,ink,muted,teal,light,rule,rust = "#142F45","#172D3B","#4B6271","#006B67","#EDF5F3","#C6D8DA","#993F20"
c = Canvas(str(OUT),pagesize=A4,invariant=1,pageCompression=1)
title = source.splitlines()[0][2:]
c.setTitle(title)
c.setAuthor("Lambweh research project")
c.setSubject("Full normalization and normal-form size in binary lambda calculus through 50 bits")
W,H = A4
left = 51
bodyw = W-2*left
parser = MathTextParser("path")


def line(x,y,r,col=rule,thick=.6):
    c.setStrokeColor(HexColor(col))
    c.setLineWidth(thick)
    c.line(x,y,r,y)


def rect(x,y,w,h,col):
    c.setFillColor(HexColor(col))
    c.rect(x,y,w,h,fill=1,stroke=0)


def text(x,y,s,font="Sans",size=9,col=ink,right=False):
    for ch in s:
        if ord(ch) not in fm.getFont(font).face.charWidths:
            raise ValueError((font,s,ch))
    c.setFillColor(HexColor(col))
    c.setFont(font,size)
    (c.drawRightString if right else c.drawString)(x,y,s)


@cache
def math(s,size):
    p = FontProperties(size=size, math_fontfamily="stix")
    obj = parser.parse("$"+s+"$",dpi=72,prop=p)
    for f,_,_,_,_,_ in obj.glyphs:
        name = Path(f.fname).stem
        if name not in fm.getRegisteredFontNames():
            fm.registerFont(TTFont(name,f.fname))
    return obj


def equation(s,size):
    obj = math(s,size)
    if obj.width > bodyw-6:
        size *= (bodyw-7)/obj.width
        obj = math(s,size)
    if size < 10.4:
        raise ValueError("Formula too wide: "+s)
    h = max(obj.height+4, size*1.52)

    def draw(y):
        x,base = (W-obj.width)/2,y-(h+obj.height)/2+obj.depth
        for f,fs,ch,_,dx,dy in obj.glyphs:
            text(x+dx,base+dy,chr(ch),Path(f.fname).stem,fs,navy)
        for dx,dy,w,r in obj.rects:
            rect(x+dx,base+dy,w,r,navy)
    return h,draw


def safe(s,font="Body"):
    result = []
    for ch in s:
        if ord(ch) in fm.getFont(font).face.charWidths:
            result.append(escape(ch))
        elif ord(ch) in fm.getFont("Symbol").face.charWidths:
            result.append('<font name="Symbol">'+escape(ch)+'</font>')
        else:
            raise ValueError((font,s,ch))
    return "".join(result)


def inline(s,sz,font):
    parts = []
    for token in re.split(r"(\[[^\]]+\]\(https://[^)]+\)|\*\*[^*]+\*\*|`[^`]+`)",s):
        if token.startswith("[") and "](https://" in token:
            label,url=token[1:-1].split("](")
            parts.append(f'<link href="{escape(url)}" color="{teal}"><u>{safe(label,font)}</u></link>')
        elif token.startswith("**"):
            parts.append('<font name="Strong">'+safe(token[2:-2],"Strong")+'</font>')
        elif token.startswith("`"):
            parts.append(f'<font name="Mono" size="{.88*sz}">'+safe(token[1:-1],"Mono")+'</font>')
        else:
            parts.append(safe(token,font))
    return "".join(parts)


def paragraph(s,sz,font="Body",col=ink,ld=1.44):
    style=ParagraphStyle("p",fontName=font,fontSize=sz,leading=ld*sz,
                         textColor=HexColor(col),splitLongWords=0)
    p = Paragraph(inline(s,sz,font),style)
    h=p.wrap(bodyw,H)[1]
    if min(row[0] if isinstance(row,tuple) else row.extraSpace for row in p.blPara.lines)<-4:
        h=p.wrap(bodyw-6,H)[1]
        if min(row[0] if isinstance(row,tuple) else row.extraSpace for row in p.blPara.lines)<-9:
            raise ValueError("Line too long "+s[:90])
    return h,lambda y:p.drawOn(c,left,y-h)


def table(s,sz):
    rows = [[x.strip() for x in line.strip("|").split("|")] for line in s.splitlines()]
    spec = rows.pop(1)
    align = [x.endswith(":") for x in spec]
    assert all(len(row)==len(spec) for row in rows)
    fonts = ["Bold"]+["Sans"]*(len(rows)-1)

    def font(i,v):
        if any(ord(ch) not in fm.getFont(fonts[i]).face.charWidths for ch in v):
            return "Symbol"
        return "Mono" if re.fullmatch("[01]{20,}",v) else fonts[i]
    size = min(sz*.91,9.7)
    while True:
        widths = [max(fm.stringWidth(v,font(i,v),size) for i,v in enumerate(col)) for col in zip(*rows)]
        slack = bodyw-sum(widths)
        if slack >= 10*len(spec): break
        size -= .1
    if size<7.7: raise ValueError("Table too wide")
    pad = slack/len(spec)
    rh = size*1.95
    h = rh*len(rows)

    def draw(y):
        rect(left,y-rh,bodyw,rh,navy)
        for i,row in enumerate(rows):
            top=y-i*rh
            if i and i%2==1: rect(left,top-rh,bodyw,rh,light)
            x=left
            for j,v in enumerate(row):
                w=widths[j]+pad
                dx=w-pad/2 if align[j] else pad/2
                text(x+dx,top-rh*.5-size*.345,v,font(i,v),size,
                     "#FFFFFF" if not i else teal if j==0 else ink,align[j])
                x+=w
        line(left,y-h,W-left)
    return h,draw


def code(s,sz):
    rows=s.splitlines()
    size = min(sz*.94, (bodyw-22)/max(fm.stringWidth(v,"Mono",1) for v in rows))
    if size<8.5: raise ValueError("Code too wide")
    step=size*1.48
    h = step*len(rows)+11

    def draw(y):
        rect(left,y-h,bodyw,h,light)
        rect(left,y-h,1.8,h,teal)
        for i,row in enumerate(rows):
            text(left+10,y-5.5-step*(i+.73),row,"Mono",size,navy)
    return h,draw


def layout(chunks,sz):
    out=[]
    for block in chunks:
        s=block.strip()
        if s.startswith("# "):
            item=paragraph(s[2:],26,"Strong",navy,1.22)
        elif s.startswith("## "):
            item=paragraph(s[3:],20,"Strong",navy,1.26)
        elif s.startswith("### "):
            item=paragraph(s[4:],sz*1.1,"Bold",teal,1.35)
        elif s.startswith("> "):
            item=paragraph(s[2:],sz*.92,"Sans",muted,1.38)
        elif s.startswith("|"):
            item=table(s,sz)
        elif block.startswith("    "):
            item=code("\n".join(z[4:] for z in block.splitlines()),sz)
        elif s.startswith("$$"):
            eqs=[equation(z.strip(),sz*1.24) for z in s[2:-2].strip().splitlines()]
            def draw(y,eqs=eqs):
                for h,fn in eqs:
                    fn(y)
                    y-=h
            item=sum(h for h,_ in eqs),draw
        else:
            item=paragraph(s,sz)
        out.append(item)
    return out


for i,page in enumerate(pages,1):
    chunks=page.strip().split("\n\n")
    heading = chunks[0].lstrip("# ")
    c.bookmarkPage(f"p{i}")
    c.addOutlineEntry(heading,f"p{i}")
    text(left,H-34,"LAMBWEH    /    RESEARCH PAPER", "Bold",8.6,teal)
    text(W-left,H-34,"BINARY LAMBDA CALCULUS     •     THROUGH 50 BITS","Sans",8.6,muted,True)
    line(left,H-44,W-left)
    y = H-59
    available = y-58
    for z in range(116,93,-1):
        items=layout(chunks,z/10)
        gap=(available-sum(h for h,_ in items))/(len(items)-1)
        if gap>=6.3: break
    if gap<5.5: raise ValueError(f"Page {i} overfull, {gap=}")
    gap=min(gap,13)
    for h,fn in items:
        fn(y)
        y-=h+gap
    print(i,heading[:32],z/10,round(gap,2),round(y+gap))
    line(left,43,W-left)
    text(left,26,"BBλ    /    HOLDOUTS AND CHAMPIONS","Bold",8.4,navy)
    text(W-left,26,f"{i:02}   /   {len(pages):02}","Bold",8.7,teal,True)
    c.showPage()
c.save()
