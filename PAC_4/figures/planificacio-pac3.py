"""Dibuixa l’evolució per períodes documentada a E09."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


PERIODS = (
    "Mitjan novembre",
    "Finals de novembre",
    "Inicis de desembre",
    "Finals de desembre",
)
PHASES = [
    ("Base i contractes", 0, 0),
    ("Motor, polítiques i mètriques", 0, 0),
    ("Persistència i flux web", 1, 1),
    ("Visualització i experiència web", 1, 2),
    ("Preparació del desplegament", 2, 2),
    ("Traça i dossier tècnic", 2, 3),
]


def main():
    image = Image.new("RGB", (2000, 620), "white")
    draw = ImageDraw.Draw(image)
    arial = ImageFont.truetype("arial.ttf", 46)
    period_font = ImageFont.truetype("arial.ttf", 35)
    ink = "#26384d"
    marker = "#245486"
    timeline_left = 690
    period_width = 325

    for row in range(len(PHASES)):
        if row % 2 == 0:
            top = 96 + row * 82
            draw.rectangle((0, top, 1999, top + 81), fill="#f3f6f9")

    for column, label in enumerate(PERIODS):
        x = timeline_left + column * period_width
        draw.text((x + period_width // 2, 43), label, font=period_font, fill=ink, anchor="mm")
        draw.line((x, 86, x, 591), fill="#aebdcb", width=2)

    for row, (label, first_period, last_period) in enumerate(PHASES):
        y = 137 + row * 82
        draw.text((16, y), label, font=arial, fill=ink, anchor="lm")
        x_start = timeline_left + first_period * period_width + 24
        x_end = timeline_left + (last_period + 1) * period_width - 24
        draw.rounded_rectangle((x_start, y - 13, x_end, y + 13), radius=13, fill=marker)

    image.save(Path(__file__).with_suffix(".png"))


if __name__ == "__main__":
    main()
