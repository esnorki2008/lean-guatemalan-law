"""Añade a la tabla de AGENTS.md las leyes (carpetas de leyes/) que aún no figuran. Idempotente."""
import re
from pathlib import Path
R = Path(__file__).resolve().parents[1]
p = R / "AGENTS.md"
s = p.read_text(encoding="utf-8")
filas = []
for d in sorted((R / "leyes").iterdir()):
    if not (d / "index.md").exists() or f"`leyes/{d.name}/`" in s: continue
    idx = (d / "index.md").read_text(encoding="utf-8")
    nom = idx.splitlines()[0][2:]
    pdf = re.search(r"Fuente original: `leyes_raw/([^`]+)`", idx)[1]
    tot = re.search(r"\. (\d+) artículos en (\d+) archivo", idx)
    filas.append(f"| `leyes/{d.name}/` | {nom} | {tot[2]} | {tot[1]} | `leyes_raw/{pdf}` |")
if filas:
    lines = s.split("\n")
    last = max(i for i, l in enumerate(lines) if l.startswith("| `leyes/"))
    lines[last + 1:last + 1] = filas
    p.write_text("\n".join(lines), encoding="utf-8", newline="\n")
print("filas añadidas:", len(filas))
