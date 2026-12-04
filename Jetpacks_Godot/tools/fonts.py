import xml.etree.ElementTree as ET, glob, os, sys, json
dst = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src = os.path.join(os.path.dirname(dst), "Jetpacks.gmx")
fonts = {}
for f in glob.glob(src + "/fonts/*.font.gmx"):
    name = os.path.basename(f).split(".")[0]
    if not os.path.exists(f"{src}/fonts/{name}.png"): continue
    t = ET.parse(f).getroot()
    gl = {}
    for g in t.find("glyphs"):
        gl[g.get("character")] = [int(g.get(k)) for k in ("x","y","w","h","shift","offset")]
    fonts[name] = {"lh": max(v[3] for v in gl.values()), "g": gl}
json.dump(fonts, open(dst + "/data/fonts.json", "w"))
for n,v in fonts.items(): print(n, v["lh"], len(v["g"]))
