"""Dibuixa les fites d’integració de QueueScope registrades a E09."""

from datetime import date
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


START = date(2026, 11, 12)
END = date(2026, 12, 30)
MILESTONES = [
    ("Base i contractes", "2026-11-12", "2026-11-12"),
    ("Motor, polítiques i mètriques", "2026-11-18", "2026-11-18"),
    ("Persistència i flux web", "2026-11-23", "2026-11-24"),
    ("Visualització i experiència web", "2026-11-24", "2026-12-06"),
    ("Preparació del desplegament", "2026-12-02", "2026-12-02"),
    ("Traça i dossier tècnic", "2026-12-29", "2026-12-30"),
]
TICKS = [
    ("2026-11-12", "12 nov."),
    ("2026-11-18", "18 nov."),
    ("2026-11-24", "24 nov."),
    ("2026-12-02", "2 des."),
    ("2026-12-06", "6 des."),
    ("2026-12-30", "30 des."),
]


def x_position(iso_date):
    offset = (date.fromisoformat(iso_date) - START).days
    return 650 + round(offset * 1250 / (END - START).days)


def main():
    image = Image.new("RGB", (2000, 620), "white")
    draw = ImageDraw.Draw(image)
    arial = ImageFont.truetype("arial.ttf", 46)
    date_font = ImageFont.truetype("arial.ttf", 36)
    ink = "#26384d"
    marker = "#245486"

    for row in range(len(MILESTONES)):
        if row % 2 == 0:
            top = 96 + row * 82
            draw.rectangle((0, top, 1999, top + 81), fill="#f3f6f9")

    for iso_date, label in TICKS:
        x = x_position(iso_date)
        draw.text((x, 43), label, font=date_font, fill=ink, anchor="mm")
        draw.line((x, 86, x, 591), fill="#aebdcb", width=2)

    for row, (label, start, end) in enumerate(MILESTONES):
        y = 137 + row * 82
        x_start, x_end = x_position(start), x_position(end)
        draw.text((16, y), label, font=arial, fill=ink, anchor="lm")
        if x_start == x_end:
            draw.ellipse((x_start - 13, y - 13, x_start + 13, y + 13), fill=marker)
        else:
            draw.line((x_start, y, x_end, y), fill=marker, width=8)
            for x in (x_start, x_end):
                draw.ellipse((x - 10, y - 10, x + 10, y + 10), fill=marker)

    image.save(Path(__file__).with_suffix(".png"))


if __name__ == "__main__":
    main()
