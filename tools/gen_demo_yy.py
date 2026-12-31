"""Writes the demo's .yy files and GMBox2D3.yyp by hand (never gm-cli resourcetool): python tools/gen_demo_yy.py"""
import os, shutil, sys, uuid
from PIL import Image, ImageDraw

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
G = os.path.join(ROOT, 'source', 'GMBox2D3_gml')
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from demo_templates import *

# event file -> (number, type)
EV = {"Create_0": (0, 0), "Step_0": (0, 3), "Step_2": (2, 3), "Draw_0": (0, 8), "Draw_64": (64, 8), "Draw_75": (75, 8)}
OBJECTS = {"obj_b2_app": None, "obj_b2_box": "spr_b2_box", "obj_b2_builtin": "spr_b2_box"}
for name, sprite in OBJECTS.items():
    d = os.path.join(G, 'objects', name); os.makedirs(d, exist_ok=True)
    events = [EV[f[:-4]] for f in sorted(os.listdir(d)) if f.endswith('.gml')]
    write(os.path.join(d, name + '.yy'), object_yy(name, events, sprite))


def art(size, draw):
    s = 8
    im = Image.new('RGBA', (size * s, size * s))
    draw(ImageDraw.Draw(im), s)
    return im.resize((size, size), Image.LANCZOS)


def box(d, s):
    d.rectangle((0, 0, 32 * s, 32 * s), fill=(150, 150, 150, 255)); d.rectangle((2 * s, 2 * s, 30 * s - 1, 30 * s - 1), fill=(255, 255, 255, 255))
    d.rectangle((2 * s, 24 * s, 30 * s - 1, 30 * s - 1), fill=(225, 225, 225, 255))


def ball(d, s):
    d.ellipse((0, 0, 64 * s - 1, 64 * s - 1), fill=(150, 150, 150, 255)); d.ellipse((3 * s, 3 * s, 61 * s - 1, 61 * s - 1), fill=(255, 255, 255, 255))
    d.rectangle((31 * s, 4 * s, 33 * s, 32 * s), fill=(170, 170, 170, 255))


def bead():
    im = Image.new('RGBA', (64, 64)); p = im.load()
    for y in range(64):
        for x in range(64):
            r = (((x - 31.5) ** 2 + (y - 31.5) ** 2) ** 0.5) / 31
            v = int(255 * (1 - 0.42 * min(1, r) ** 3))
            p[x, y] = (v, v, v, int(255 * max(0, min(1, (1.0 - r) * 14))))
    return im


# spr_b2_picture: what the balls of the first page become (tools/make_pour_picture.py draws it)
SPRITES = {"spr_b2_box": art(32, box), "spr_b2_ball": art(64, ball), "spr_b2_bead": bead(),
           "spr_b2_picture": Image.open(os.path.join(ROOT, 'tools', 'pour_picture.png')).convert('RGBA').resize((256, 256), Image.LANCZOS)}
for name, im in SPRITES.items():
    d = os.path.join(G, 'sprites', name)
    shutil.rmtree(d, ignore_errors=True)
    frame, layer, key = (str(uuid.uuid5(uuid.NAMESPACE_DNS, f'gmbox2d3.{name}.{k}')) for k in ('frame', 'layer', 'key'))
    os.makedirs(os.path.join(d, 'layers', frame))
    im.save(os.path.join(d, frame + '.png')); im.save(os.path.join(d, 'layers', frame, layer + '.png'))
    write(os.path.join(d, name + '.yy'), sprite_yy(name, im.size[0], frame, layer, key))

SCRIPTS = ["scr_b2_demo", "scr_b2_look", "scr_b2_walls", "scr_b2_scenes", "scr_b2_show", "scr_b2_tests", "scr_b2_bench"]
SHADERS = ["shd_b2_body", "shd_b2_block", "shd_b2_march", "shd_b2_blur", "shd_b2_wall", "shd_b2_final"]
for s in SHADERS:
    write(os.path.join(G, 'shaders', s, s + '.yy'), shader_yy(s))
for s in SCRIPTS:
    write(os.path.join(G, 'scripts', s, s + '.yy'), script_yy(s))
write(os.path.join(G, 'rooms', 'rm_b2_demo', 'rm_b2_demo.yy'), room_yy('rm_b2_demo', ['obj_b2_app']))

res = [("ExtensionCore", "extensions/ExtensionCore/ExtensionCore.yy"), ("GMBox2D3", "extensions/GMBox2D3/GMBox2D3.yy")]
res += [(s, f"scripts/{s}/{s}.yy") for s in ["ExtensionCore_api", "ExtensionCore_exports", "GMBox2D3_API", "GMBox2D3_Tools"] + SCRIPTS]
res += [(o, f"objects/{o}/{o}.yy") for o in OBJECTS] + [(s, f"sprites/{s}/{s}.yy") for s in SPRITES] + [(s, f"shaders/{s}/{s}.yy") for s in SHADERS] + [("rm_b2_demo", "rooms/rm_b2_demo/rm_b2_demo.yy")]
write(os.path.join(G, 'GMBox2D3.yyp'), project_yy('GMBox2D3', res, ['rm_b2_demo']))
print('ok', len(res), 'resources')
