"""Procedural placeholder artwork for the TV redesign mockups (no real titles or images)."""
import math, random, sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter, ImageFont

OUT = Path(__file__).resolve().parent / 'art'
OUT.mkdir(exist_ok=True)
SONG = '/System/Library/Fonts/Supplemental/Songti.ttc'

SCENES = {
    # name: (sky top, sky bottom, sun colour, ridge colours near→far, kind)
    'dusk':    ((24, 30, 64), (236, 128, 84), (255, 214, 150), [(20, 18, 34), (48, 36, 62), (92, 62, 86), (150, 92, 104)], 'mountain'),
    'ocean':   ((14, 40, 72), (120, 176, 206), (255, 244, 220), [(10, 34, 56), (24, 70, 104)], 'sea'),
    'city':    ((6, 8, 24), (52, 30, 82), (240, 120, 200), [(8, 8, 18), (22, 18, 40), (40, 30, 66)], 'city'),
    'forest':  ((40, 60, 58), (170, 190, 176), (240, 240, 220), [(10, 24, 22), (28, 50, 44), (62, 88, 78), (110, 136, 124)], 'forest'),
    'desert':  ((70, 110, 170), (246, 196, 140), (255, 236, 190), [(150, 82, 46), (196, 120, 70), (226, 160, 104)], 'dune'),
    'aurora':  ((4, 10, 30), (14, 52, 70), (120, 255, 200), [(4, 8, 16), (12, 22, 36)], 'aurora'),
    'snow':    ((120, 150, 190), (226, 232, 240), (255, 255, 255), [(70, 86, 110), (130, 150, 176), (186, 200, 218)], 'mountain'),
    'neon':    ((30, 6, 40), (220, 70, 90), (255, 180, 80), [(14, 4, 20), (40, 10, 46), (80, 20, 70)], 'city'),
}

def lerp(a, b, t): return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))

def scene(name, w, h, seed):
    top, bottom, sun, ridges, kind = SCENES[name]
    rnd = random.Random(seed)
    im = Image.new('RGB', (w, h))
    d = ImageDraw.Draw(im)
    for y in range(h):
        d.line([(0, y), (w, y)], fill=lerp(top, bottom, (y / h) ** 1.3))
    glow = Image.new('RGB', (w, h), (0, 0, 0)); g = ImageDraw.Draw(glow)
    sx, sy, r = w * rnd.uniform(.55, .8), h * rnd.uniform(.35, .55), min(w, h) * .09
    if kind == 'aurora':
        for i in range(5):
            pts = [(x, h * (.25 + .12 * math.sin(x / w * 6 + i) + i * .03)) for x in range(0, w + 20, 20)]
            g.line(pts, fill=lerp((40, 255, 170), (150, 90, 255), i / 5), width=int(h * .06))
        glow = glow.filter(ImageFilter.GaussianBlur(h * .05))
    else:
        g.ellipse([sx - r * 3, sy - r * 3, sx + r * 3, sy + r * 3], fill=lerp(sun, (0, 0, 0), .55))
        glow = glow.filter(ImageFilter.GaussianBlur(r * 1.6))
        g2 = ImageDraw.Draw(glow); g2.ellipse([sx - r, sy - r, sx + r, sy + r], fill=sun)
    im = Image.blend(im, Image.eval(glow, lambda v: v), 0) if False else Image.composite(glow, im, glow.convert('L').point(lambda v: min(255, v * 2)))
    d = ImageDraw.Draw(im)
    n = len(ridges)
    for i, col in enumerate(reversed(ridges)):
        depth = (i + 1) / n
        base = h * (.55 + .4 * depth ** 1.4) if kind != 'sea' else h * (.62 + .05 * i)
        pts = [(0, h)]
        if kind == 'city':
            x = 0
            while x < w:
                bw = rnd.randint(int(w * .02), int(w * .07)); bh = rnd.uniform(.08, .38) * h * (1.2 - depth * .5)
                pts += [(x, base - bh), (x + bw, base - bh)]
                if depth > .8:
                    for wy in range(int(base - bh + 8), int(base), 14):
                        for wx in range(x + 4, x + bw - 4, 10):
                            if rnd.random() < .25: d.rectangle([wx, wy, wx + 3, wy + 5], fill=(255, 210, 140))
                x += bw
        elif kind == 'forest':
            for x in range(0, w + 30, max(6, w // 90)):
                th = rnd.uniform(.12, .3) * h * (1.3 - depth * .6)
                pts += [(x, base), (x + w / 180, base - th), (x + w / 90, base)]
        elif kind in ('dune', 'sea'):
            amp = h * (.03 if kind == 'sea' else .07)
            ph = rnd.uniform(0, 6)
            pts += [(x, base + amp * math.sin(x / w * (3 + i) + ph)) for x in range(0, w + 10, 10)]
        else:
            y = base - h * .15 * (1.2 - depth); x = 0
            while x <= w:
                pts.append((x, y)); x += rnd.randint(w // 40, w // 14)
                y = min(base, max(base - h * .4 * (1.25 - depth), y + rnd.uniform(-h, h) * .09))
        pts += [(w, pts[-1][1]), (w, h)]
        d.polygon(pts, fill=col)
        if kind == 'sea' and i == n - 1:
            for k in range(60):
                yy = rnd.uniform(base, h); xx = rnd.uniform(sx - w * .15, sx + w * .15)
                d.line([(xx, yy), (xx + rnd.uniform(10, 50), yy)], fill=lerp(sun, col, .5), width=2)
    # Silhouette figure for character, gives the frame a subject.
    if rnd.random() < .7 and kind not in ('city', 'aurora'):
        fx, fy, fs = w * rnd.uniform(.3, .7), h * .86, h * .18
        d.ellipse([fx - fs * .12, fy - fs, fx + fs * .12, fy - fs * .76], fill=(10, 10, 14))
        d.polygon([(fx - fs * .2, fy), (fx - fs * .14, fy - fs * .74), (fx + fs * .14, fy - fs * .74), (fx + fs * .2, fy)], fill=(10, 10, 14))
    grain = Image.effect_noise((w, h), 12).convert('RGB')
    return Image.blend(im, grain, .04)

def poster(name, title, seed):
    im = scene(name, 500, 750, seed)
    d = ImageDraw.Draw(im)
    shade = Image.new('L', (500, 750), 0); sd = ImageDraw.Draw(shade)
    for y in range(470, 750): sd.line([(0, y), (500, y)], fill=int(200 * (y - 470) / 280))
    im = Image.composite(Image.new('RGB', (500, 750), (6, 6, 10)), im, shade)
    d = ImageDraw.Draw(im)
    f = ImageFont.truetype(SONG, 78 if len(title) <= 3 else 64, index=1)
    tw = d.textlength(title, font=f)
    d.text(((500 - tw) / 2, 590), title, font=f, fill=(248, 244, 236))
    return im

def logo(title):
    f = ImageFont.truetype(SONG, 150, index=1)
    tmp = ImageDraw.Draw(Image.new('L', (1, 1)))
    w = int(tmp.textlength(title, font=f)) + 20
    im = Image.new('RGBA', (w, 200), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    d.text((10, 10), title, font=f, fill=(255, 255, 255, 255))
    return im

TITLES = [('远山来信', 'dusk'), ('北岸灯塔', 'ocean'), ('夜航者', 'city'), ('雾林', 'forest'),
          ('沙海', 'desert'), ('极光站', 'aurora'), ('第七个冬天', 'snow'), ('霓虹边境', 'neon')]
for i, (title, sc) in enumerate(TITLES):
    scene(sc, 1920, 1080, i).save(OUT / f'backdrop{i}.jpg', quality=88)
    scene(sc, 640, 360, 100 + i).save(OUT / f'still{i}.jpg', quality=88)
    poster(sc, title, 200 + i).save(OUT / f'poster{i}.jpg', quality=88)
    logo(title).save(OUT / f'logo{i}.png')
for j in range(8):
    scene(TITLES[(j + 3) % 8][1], 640, 360, 300 + j).save(OUT / f'ep{j}.jpg', quality=88)
print('ok')
