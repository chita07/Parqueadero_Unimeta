from pathlib import Path
import re

from docx import Document
from docx.enum.section import WD_SECTION
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.shared import Inches, Pt, RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn


ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "GUION_SUSTENTACION_UNIPARKING.md"
OUTPUT = ROOT / "GUION_SUSTENTACION_UNIPARKING.docx"

RED = RGBColor(230, 6, 19)
DARK = RGBColor(35, 38, 42)
GRAY = RGBColor(100, 100, 100)


def set_cell_shading(cell, fill):
    tc_pr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:fill"), fill)
    tc_pr.append(shd)


def add_page_number(paragraph):
    paragraph.alignment = WD_ALIGN_PARAGRAPH.RIGHT
    run = paragraph.add_run("Página ")
    fld = OxmlElement("w:fldSimple")
    fld.set(qn("w:instr"), "PAGE")
    paragraph._p.append(fld)


def add_inline_paragraph(doc, text, style=None):
    p = doc.add_paragraph(style=style)
    # Markdown emphasis is intentionally kept simple for readability in Word.
    parts = re.split(r"(\*\*.*?\*\*)", text)
    for part in parts:
        if not part:
            continue
        if part.startswith("**") and part.endswith("**"):
            run = p.add_run(part[2:-2])
            run.bold = True
        else:
            p.add_run(part)
    return p


def build_docx():
    doc = Document()
    section = doc.sections[0]
    section.top_margin = Inches(0.65)
    section.bottom_margin = Inches(0.65)
    section.left_margin = Inches(0.75)
    section.right_margin = Inches(0.75)

    styles = doc.styles
    styles["Normal"].font.name = "Arial"
    styles["Normal"].font.size = Pt(10.5)
    styles["Normal"].font.color.rgb = DARK
    for name, size, color in [("Title", 24, RED), ("Heading 1", 18, RED), ("Heading 2", 14, RED), ("Heading 3", 11.5, DARK)]:
        styles[name].font.name = "Arial"
        styles[name].font.size = Pt(size)
        styles[name].font.bold = True
        styles[name].font.color.rgb = color

    header = section.header.paragraphs[0]
    header.text = "UNIPARKING · GUION DE SUSTENTACIÓN"
    header.alignment = WD_ALIGN_PARAGRAPH.RIGHT
    header.runs[0].font.name = "Arial"
    header.runs[0].font.size = Pt(8)
    header.runs[0].font.color.rgb = GRAY
    add_page_number(section.footer.paragraphs[0])
    for run in section.footer.paragraphs[0].runs:
        run.font.name = "Arial"
        run.font.size = Pt(8)
        run.font.color.rgb = GRAY

    lines = SOURCE.read_text(encoding="utf-8").splitlines()
    first_title = True
    for raw in lines:
        line = raw.rstrip()
        if not line:
            continue
        if line == "---":
            doc.add_page_break()
            continue
        if line.startswith("# "):
            text = line[2:].strip()
            if first_title:
                p = doc.add_paragraph(style="Title")
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                p.add_run(text)
                first_title = False
            else:
                doc.add_heading(text, level=1)
            continue
        if line.startswith("## "):
            doc.add_heading(line[3:].strip(), level=2)
            continue
        if line.startswith("### "):
            doc.add_heading(line[4:].strip(), level=3)
            continue
        if line.startswith("> "):
            p = doc.add_paragraph()
            p.paragraph_format.left_indent = Inches(0.25)
            run = p.add_run(line[2:].strip())
            run.italic = True
            run.font.color.rgb = RED
            continue
        if re.match(r"^\d+\.\s+", line):
            text = re.sub(r"^\d+\.\s+", "", line)
            add_inline_paragraph(doc, text, style="List Number")
            continue
        if line.startswith("- "):
            add_inline_paragraph(doc, line[2:].strip(), style="List Bullet")
            continue
        add_inline_paragraph(doc, line)

    doc.save(OUTPUT)
    print(OUTPUT)


if __name__ == "__main__":
    build_docx()
