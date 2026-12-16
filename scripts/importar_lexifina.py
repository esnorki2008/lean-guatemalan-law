"""Genera leyes_raw/LEXIFINA_<id>.txt (texto concatenado) desde una copia local de lexifina/guatemala-law
y añade la entrada a scripts/registro_leyes.json. Uso: python -I scripts/importar_lexifina.py <repo> <carpeta_acto>:<slug>:<nombre> ..."""
import os, re, sys, json
repo = sys.argv[1]; base = os.path.dirname(os.path.abspath(__file__)); raw = os.path.join(base, "..", "leyes_raw")
reg_p = os.path.join(base, "registro_leyes.json"); reg = json.load(open(reg_p, encoding="utf-8"))
ya = {e["slug"] for e in reg}
def clave(f):
    m = re.match(r"(art|trans|fin)-0*(\d+|unico)(?:-([a-z]+))?\.md$", f)
    if not m: return None
    g = {"art": 0, "trans": 1, "fin": 2}[m[1]]
    n = int(m[2]) if m[2].isdigit() else 0
    return (g, n, m[3] or "")
for arg in sys.argv[2:]:
    ruta, slug, nombre = arg.split(":", 2)
    if slug in ya: print("ya existe", slug); continue
    d = os.path.join(repo, ruta); fs = sorted((k, f) for f in os.listdir(d) if (k := clave(f)))
    if not fs: print("sin artículos", ruta); continue
    readme = open(os.path.join(d, "README.md"), encoding="utf-8").read().split("\n")
    prov = next((l for l in readme if l.startswith("Texto:") or "http" in l), "")
    out = []
    for k, f in fs:
        t = open(os.path.join(d, f), encoding="utf-8").read().strip().split("\n")
        if t and t[0].startswith("# "): t = t[1:]
        out.append("\n".join(t).strip()); out.append("")
    nom = f"LEXIFINA_{slug}.txt"
    open(os.path.join(raw, nom), "w", encoding="utf-8", newline="\n").write("\n".join(out))
    reg.append({"slug": slug, "nombre": nombre, "pdf": f"leyes_raw/{nom}", "raw": nom,
                "nota": f"Fuente: copia secundaria `lexifina/guatemala-law` ({ruta}), un archivo por artículo concatenados; {prov.strip()[:200]} Sin reformas posteriores garantizadas; verificar vigencia."})
    print("ok", slug, len(fs))
json.dump(reg, open(reg_p, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
