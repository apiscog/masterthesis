"""Dibuixa els esquemes d’arquitectura del capítol 4."""

from math import atan2, cos, sin
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


INK = "#26384d"
BLUE = "#245486"
PALE = "#edf3f9"
GRAY = "#65788d"
FOLDER = Path(__file__).parent
TITLE = ImageFont.truetype("arialbd.ttf", 48)
BODY = ImageFont.truetype("arial.ttf", 40)
SMALL = ImageFont.truetype("arial.ttf", 35)


def canvas(height):
    image = Image.new("RGB", (1920, height), "white")
    return image, ImageDraw.Draw(image)


def box(draw, bounds, title, detail):
    left, top, right, bottom = bounds
    center = (left + right) // 2
    draw.rounded_rectangle(bounds, radius=18, fill=PALE, outline=BLUE, width=3)
    draw.text((center, top + 23), title, font=TITLE, fill=INK, anchor="mt")
    for index, line in enumerate(detail.splitlines()):
        draw.text((center, top + 85 + index * 49), line, font=BODY, fill=INK, anchor="mt")


def arrow(draw, start, end, color=BLUE):
    draw.line((start, end), fill=color, width=4)
    angle = atan2(end[1] - start[1], end[0] - start[0])
    head = [
        (end[0] - 18 * cos(angle + offset), end[1] - 18 * sin(angle + offset))
        for offset in (-0.55, 0.55)
    ]
    draw.polygon([end, *head], fill=color)


def components():
    image, draw = canvas(600)
    box(draw, (32, 118, 460, 315), "Web", "Formularis\nResultats i traça")
    box(draw, (660, 118, 1120, 315), "API", "Validació, execució\ni consulta")
    box(draw, (1360, 24, 1888, 201), "Motor", "Simulació i mètriques")
    box(draw, (1360, 260, 1888, 440), "PostgreSQL", "Dades i resultats desats")
    arrow(draw, (460, 217), (660, 217))
    draw.text((560, 191), "HTTP", font=SMALL, fill=INK, anchor="mb")
    arrow(draw, (1120, 178), (1360, 113))
    arrow(draw, (1120, 260), (1360, 342))
    box(
        draw, (32, 462, 1888, 595), "Contractes compartits",
        "Esquemes i tipus utilitzats per la web, l’API i el motor",
    )
    image.save(FOLDER / "arquitectura-components.png")


def sequence():
    image, draw = canvas(1000)
    lanes = (210, 705, 1200, 1695)
    for x, label in zip(lanes, ("Web", "API", "Motor", "PostgreSQL")):
        draw.rounded_rectangle((x - 185, 5, x + 185, 76), radius=13, fill=PALE)
        draw.text((x, 40), label, font=TITLE, fill=INK, anchor="mm")
        draw.line((x, 77, x, 980), fill="#aebdcb", width=3)

    messages = [
        (0, 1, "POST /comparisons", False),
        (1, 3, "Recupera l’escenari desat", False),
        (3, 1, "Tasques i recursos", True),
        (1, 2, "Una crida per política", False),
        (2, 1, "Mètriques, tasques i traça", True),
        (1, 3, "Desa la comparació completa", False),
        (3, 1, "Lectura del registre creat", True),
        (1, 0, "201 · Comparació desada", True),
    ]
    for index, (source, target, label, reply) in enumerate(messages):
        y = 172 + index * 110
        x1, x2 = lanes[source], lanes[target]
        arrow(draw, (x1, y), (x2, y), GRAY if reply else BLUE)
        x = (x1 + x2) // 2
        label_bounds = draw.textbbox((x, y - 16), label, font=SMALL, anchor="mb")
        left, top, right, bottom = label_bounds
        draw.rectangle((left - 8, top - 4, right + 8, bottom + 4), fill="white")
        draw.text((x, y - 16), label, font=SMALL, fill=INK, anchor="mb")
    image.save(FOLDER / "arquitectura-sequencia.png")


def relation(draw, start, end):
    draw.line((start, end), fill=BLUE, width=4)
    x1, y1 = start
    x2, y2 = end
    if x1 == x2:
        draw.text((x1 - 14, y1 + 14), "1", font=SMALL, fill=INK, anchor="rm")
        draw.text((x2 + 14, y2 - 14), "N", font=SMALL, fill=INK, anchor="lm")
    else:
        draw.text((x1 - 14, y1 - 44), "1", font=SMALL, fill=INK, anchor="ra")
        draw.text((x2 + 14, y2 - 44), "N", font=SMALL, fill=INK)


def data_model():
    image, draw = canvas(870)
    box(draw, (742, 5, 1440, 176), "scenarios", "Capacitat i origen de la càrrega")
    box(draw, (24, 5, 628, 176), "scenario_tasks", "Definicions ordenades")
    relation(draw, (742, 101), (628, 101))
    box(draw, (742, 235, 1440, 405), "comparisons", "Instantània de l’escenari")
    relation(draw, (1091, 176), (1091, 235))
    box(draw, (742, 465, 1440, 635), "runs", "Política, versió, mètriques i traça")
    relation(draw, (1091, 405), (1091, 465))
    box(draw, (742, 695, 1440, 865), "run_task_results", "Instants i resultat per tasca")
    relation(draw, (1091, 635), (1091, 695))
    image.save(FOLDER / "arquitectura-dades.png")


def deployment():
    image, draw = canvas(462)
    box(draw, (30, 180, 465, 360), "Navegador", "Interfície en execució")
    box(draw, (720, 5, 1160, 181), "Vercel", "Fitxers de la web")
    box(draw, (720, 270, 1160, 446), "Render", "Servei de l’API")
    box(draw, (1450, 270, 1890, 446), "Neon", "Base PostgreSQL")
    arrow(draw, (720, 105), (465, 220))
    draw.text((567, 120), "Fitxers", font=SMALL, fill=INK, anchor="mm")
    arrow(draw, (465, 321), (720, 354))
    draw.text((592, 300), "HTTPS", font=SMALL, fill=INK, anchor="mm")
    arrow(draw, (1160, 358), (1450, 358))
    draw.text((1305, 323), "Prisma", font=SMALL, fill=INK, anchor="mm")
    image.save(FOLDER / "arquitectura-desplegament.png")


if __name__ == "__main__":
    components()
    sequence()
    data_model()
    deployment()
