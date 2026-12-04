import xml.etree.ElementTree as ET, glob, os, sys, json, shutil
dst = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src = os.path.join(os.path.dirname(dst), "Jetpacks.gmx")
os.makedirs(dst + "/assets/sprites", exist_ok=True)
os.makedirs(dst + "/assets/backgrounds", exist_ok=True)
os.makedirs(dst + "/assets/sounds", exist_ok=True)
os.makedirs(dst + "/assets/fonts", exist_ok=True)
os.makedirs(dst + "/data", exist_ok=True)

# Sprites (order = project order, needed for numeric sprite ids)
proj = ET.parse(src + "/Jetpacks.project.gmx").getroot()
order = [s.text.split("\\")[-1] for s in proj.iter("sprite")]
sprites = {}
for name in order:
    f = f"{src}/sprites/{name}.sprite.gmx"
    t = ET.parse(f).getroot()
    frames = [fr.text.split("\\")[-1] for fr in t.find("frames")]
    os.makedirs(f"{dst}/assets/sprites/{name}", exist_ok=True)
    for i, fr in enumerate(frames):
        shutil.copy(f"{src}/sprites/images/{fr}", f"{dst}/assets/sprites/{name}/{i}.png")
    g = lambda k: int(t.findtext(k))
    sprites[name] = {"w": g("width"), "h": g("height"), "xo": g("xorig"), "yo": g("yorigin"),
                     "bl": g("bbox_left"), "br": g("bbox_right"), "bt": g("bbox_top"), "bb": g("bbox_bottom"),
                     "n": len(frames), "ck": g("colkind")}
json.dump({"order": order, "sprites": sprites}, open(dst + "/data/sprites.json", "w"), indent=0)

# Backgrounds
bgs = {}
for f in glob.glob(src + "/background/*.background.gmx"):
    name = os.path.basename(f).split(".")[0]
    t = ET.parse(f).getroot()
    data = t.findtext("data").split("\\")[-1]
    if not os.path.exists(f"{src}/background/images/{data}"): continue
    shutil.copy(f"{src}/background/images/{data}", f"{dst}/assets/backgrounds/{name}.png")
    bgs[name] = {"w": int(t.findtext("width")), "h": int(t.findtext("height"))}
json.dump(bgs, open(dst + "/data/backgrounds.json", "w"), indent=0)

# Sounds
snds = {}
for f in glob.glob(src + "/sound/*.sound.gmx"):
    name = os.path.basename(f).split(".")[0]
    t = ET.parse(f).getroot()
    data = t.findtext("data")
    ext = os.path.splitext(data)[1]
    shutil.copy(f"{src}/sound/audio/{data}", f"{dst}/assets/sounds/{name}{ext}")
    vol = float(t.find("volume").findtext("volume"))
    snds[name] = {"file": name + ext, "vol": vol}
json.dump(snds, open(dst + "/data/sounds.json", "w"), indent=0)

# Fuentes: se copian las PNG; las métricas de glifos las genera fonts.py
fonts = []
for f in glob.glob(src + "/fonts/*.font.gmx"):
    name = os.path.basename(f).split(".")[0]
    if os.path.exists(f"{src}/fonts/{name}.png"):
        shutil.copy(f"{src}/fonts/{name}.png", f"{dst}/assets/fonts/{name}.png")
        fonts.append(name)
print(len(sprites), "sprites", len(bgs), "bgs", len(snds), "sounds", list(fonts))
