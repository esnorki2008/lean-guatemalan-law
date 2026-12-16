"""Añade a leyes/INDEX.md las leyes (carpetas con index.md) que aún no figuran. Idempotente."""
import re, collections
from pathlib import Path
R = Path(__file__).resolve().parents[1]
STOP = set("para como este esta pero sino sobre entre cuando donde será serán podrá podrán deberá estará que los las del por con una uno sus cual cuales también hasta desde artículo código ley según mismo misma otros otras todo toda todos todas cada".split())
p = R / "leyes" / "INDEX.md"
s = p.read_text(encoding="utf-8").rstrip("\n")
out = []
for d in sorted((R / "leyes").iterdir()):
    if not (d / "index.md").exists() or f"`leyes/{d.name}/`" in s: continue
    idx = (d / "index.md").read_text(encoding="utf-8")
    nom = idx.splitlines()[0][2:]
    pdf = re.search(r"Fuente original: `leyes_raw/([^`]+)`", idx)[1]
    tot = re.search(r"\. (\d+) artículos", idx)[1]
    out += ["", f"## {nom}", f"Carpeta: `leyes/{d.name}/` · PDF: `leyes_raw/{pdf}` · {tot} artículos", ""]
    for m in re.finditer(r"^\| \[(.+?)\]\(.+?\) \| (.+?) \| (.+?) \|$", idx, re.M):
        fn, cont, rango = m.groups()
        tx = (d / fn).read_text(encoding="utf-8")
        es = re.findall(r"^#{2,4} (.+)$", tx, re.M)
        w = [x for x in re.findall(r"[a-záéíóúñ]{5,}", tx.lower()) if x not in STOP]
        kw = ", ".join(x for x, _ in collections.Counter(w).most_common(14))
        est = ("; ".join(e[:90] for e in es[:12]) + (" …" if len(es) > 12 else "")) if es else "—"
        out += [f"- `leyes/{d.name}/{fn}` — **{cont}** · arts. {rango}", f"  - Estructura: {est}", f"  - Palabras clave: {kw}"]
if out:
    p.write_text(s + "\n" + "\n".join(out) + "\n", encoding="utf-8", newline="\n")
print("añadidas:", sum(1 for l in out if l.startswith("## ")))
