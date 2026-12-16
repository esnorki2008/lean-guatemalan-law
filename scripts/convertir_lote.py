"""Conversor genérico por lote: PDFs con capa de texto -> leyes/<slug>/*.md + index.md.
Uso: python -I scripts/convertir_lote.py <registro.json> [slug ...]
registro.json: lista de {slug, nombre, pdf (ruta absoluta o relativa a leyes_raw), raw (nombre final en leyes_raw), nota}.
Reutiliza tokenizar/render/indice de convertir_adicionales. Valida la secuencia de artículos e informa huecos."""
import json, re, sys, collections
from pathlib import Path
import fitz
sys.argv, _args = sys.argv[:1] + [str(Path.cwd())], sys.argv[1:]
sys.path.insert(0, str(Path(__file__).resolve().parent))
import convertir_adicionales as ca
from convertir_adicionales import RE_A, RE_H, NIV, escribir, reflujo, indice, slug as mkslug, RAIZ


def leer_wikitexto(ruta):
    t = open(ruta, encoding="utf-8").read()
    t = re.sub(r"</?(center|u|small|br\s*/?)>", "", t)
    t = t.replace("'" * 3, "").replace("__TOC__", "")
    out = []
    for l in t.split("\n"):
        m = re.match(r"^=+\s*(LIBRO|TITULO|T[ÍI]TULO|CAPITULO|CAP[ÍI]TULO|SECCION|SECCI[ÓO]N)\s+([^:=]+?)\s*:\s*(.*?)\s*=+\s*$", l)
        if m:
            out += ["", f"{m[1]} {m[2]}".upper(), m[3].upper(), ""]
        else:
            out.append(re.sub(r"^=+\s*|\s*=+$", "", l) if l.startswith("=") else l)
    return out


def leer_lineas(pdf):
    if str(pdf).endswith((".txt", ".wiki")):
        return leer_wikitexto(pdf)
    paginas = []
    for p in fitz.open(pdf):
        paginas.append([l.replace("#176;", "°").replace("\u00a0", " ") for l in p.get_text().split("\n")])
    cnt = collections.Counter(l.strip() for pg in paginas for l in pg if 0 < len(l.strip()) < 90)
    n = max(4, len(paginas) // 12)
    ruido = {l for l, c in cnt.items() if c >= n and not RE_A.match(l) and not RE_H.match(l)}
    pat = [re.compile(r"^\s*(P[áa]gina\s+)?\d{1,4}(\s*(/|de)\s*\d{1,4})?\s*$", re.I)]
    out = []
    for pg in paginas:
        for l in pg:
            s = l.strip()
            if s in ruido or any(r.match(l) for r in pat): continue
            out.append(l)
    fus, i = [], 0
    while i < len(out):  # "ARTÍCULO" / "90." partidos en dos líneas
        if re.fullmatch(r"\s*(ART[ÍI]CULO|Art[íi]culo)\s*", out[i]) and i + 1 < len(out) and re.match(r"\s*\d+", out[i + 1]):
            fus.append(out[i].strip() + " " + out[i + 1].strip()); i += 2
        else:
            fus.append(out[i]); i += 1
    return fus


def _lis(c):
    """Subsecuencia estrictamente creciente más larga por clave k; devuelve índices de c."""
    import bisect
    cola, ant, pos = [], [-1] * len(c), []
    for i, x in enumerate(c):
        j = bisect.bisect_left(cola, x[3])
        if j == len(cola): cola.append(x[3]); pos.append(i)
        else: cola[j] = x[3]; pos[j] = i
        ant[i] = pos[j - 1] if j else -1
    r, i = [], pos[-1] if pos else -1
    while i >= 0: r.append(i); i = ant[i]
    return r[::-1]


def tokenizar(L):
    rank = {"": 0, "Bis": 1, "Ter": 2}
    cand = []
    for i, l in enumerate(L):
        m = RE_A.match(l)
        if m:
            n = int(m[1] or m[4]); suf = (m[2] or m[5] or "").capitalize()
            resto = m[3] if m[1] else m[6]
            cand.append((i, n, suf, n * 20 + rank.get(suf, 3), resto))
    elegidos = {}
    r1 = _lis(cand)
    for k in r1: elegidos[cand[k][0]] = cand[k]
    if r1:
        ult = cand[r1[-1]][0]
        resto_c = [c for c in cand if c[0] > ult and c[1] <= 80]
        for k in _lis(resto_c): elegidos[resto_c[k][0]] = resto_c[k]
    # rescate: artículos fuera de orden en el original (p. ej. 21 antes de 19 en el Código de Trabajo)
    if elegidos:
        ya = {(c[1], c[2]) for c in elegidos.values()}
        mx = max(c[1] for c in elegidos.values())
        mayus = sum(1 for k in elegidos if L[k].lstrip()[:3].isupper()) > len(elegidos) / 2
        for c in cand:
            if c[0] in elegidos or (c[1], c[2]) in ya or c[1] > mx: continue
            if L[c[0]].lstrip()[:3].isupper() != mayus: continue
            if c[4] is None or not c[4].strip(): continue
            elegidos[c[0]] = c; ya.add((c[1], c[2]))
    toks, i = [], 0
    primero = min(elegidos) if elegidos else len(L)
    while i < len(L):
        l = L[i]
        if i < primero - 15:  # antes del primer artículo (índice, portada): sin encabezados estructurales
            toks.append(("l", l)); i += 1; continue
        if i in elegidos:
            _, n, suf, _, resto = elegidos[i]
            resto = re.sub(r"^[º°o\.\-\s]+", "", resto or "") if resto else resto
            toks.append(("a", n, suf, resto)); i += 1; continue
        h = RE_H.match(l)
        if h and l.strip() == l.strip().upper() and len(l.strip()) < 45:
            j = i + 1; nom = []
            while j < len(L) and len(nom) < 3:
                s = L[j].strip()
                if not s:
                    if nom: break
                    j += 1; continue
                if j in elegidos or RE_H.match(L[j]) or s != s.upper() or len(s) > 90: break
                nom.append(s); j += 1
            toks.append(("h", NIV[h[1].upper()], " ".join([l.strip()] + nom))); i = j; continue
        toks.append(("l", l)); i += 1
    return toks


def render(toks, split):
    secs, cur = [], None
    def nueva(t):
        nonlocal cur
        cur = {"titulo": t, "est": [], "arts": [], "out": [], "buf": [], "art": None}; secs.append(cur)
    def cerrar():
        c = cur
        if c["art"] is not None:
            n, suf, resto = c["art"]
            c["out"].append(f"###### Artículo {n}{' ' + suf if suf else ''}\n")
            ps = reflujo(([resto] if resto else []) + c["buf"])
        else:
            ps = reflujo(c["buf"])
        if ps: c["out"].append("\n\n".join(ps) + "\n")
        c["buf"] = []; c["art"] = None
    nueva("Preámbulo")
    pend = []
    for t in toks:
        if t[0] == "h":
            cerrar()
            if split and t[1] == split:
                nueva(t[2]); cur["out"] += pend; pend = []
                cur["out"].append("#" * t[1] + " " + t[2] + "\n"); cur["est"].append(t[2])
            elif split and t[1] < split:
                pend.append("#" * t[1] + " " + t[2] + "\n")
            else:
                cur["out"].append("#" * t[1] + " " + t[2] + "\n"); cur["est"].append(t[2])
            continue
        if t[0] == "a":
            cerrar(); cur["out"] += pend; pend = []
            cur["art"] = (t[1], t[2], t[3]); cur["arts"].append((t[1], t[2], t[3])); continue
        cur["buf"].append(t[1])
    cerrar()
    # descartar secciones espurias (p. ej. del índice): sin artículos y casi vacías
    res = [secs[0]] + [s for s in secs[1:] if s["arts"] or sum(len(x) for x in s["out"]) > 600]
    return res


def procesar(e):
    pdf = Path(e["pdf"])
    L = leer_lineas(pdf)
    if e.get("ini"):
        rx = re.compile(e["ini"]); k = next((i for i, l in enumerate(L) if rx.match(l)), None)
        if k: L = L[k:]
    if e.get("fin"):
        rx = re.compile(e["fin"])
        k = next((i for i in range(len(L) // 10, len(L)) if rx.match(L[i])), None)
        if k: L = L[:k]
    toks = tokenizar(L)
    nlib = sum(1 for t in toks if t[0] == "h" and t[1] == 2)
    ntit = sum(1 for t in toks if t[0] == "h" and t[1] == 3)
    tam = sum(len(l) for l in L)
    split = 2 if nlib >= 2 else (3 if tam > 160000 and ntit >= 3 else 0)
    secs = render(toks, split)
    carpeta = RAIZ / "leyes" / e["slug"]
    for viejo in carpeta.glob("*.md"): viejo.unlink()
    nombre, raw = e["nombre"], e["raw"]
    nota = e.get("nota", "")
    salida = []
    unica = len(secs) <= 2 and not split
    for k, c in enumerate(secs):
        if not c["out"] and not c["arts"]: continue
        if unica:
            fn = "ley-completa.md"
            if salida:  # fusionar preámbulo y cuerpo
                salida[0][2].extend(c["est"]); salida[0][3].extend(c["arts"])
                p = carpeta / fn; p.write_text(p.read_text(encoding="utf-8").rstrip("\n") + "\n\n" + "\n".join(c["out"]), encoding="utf-8", newline="\n"); continue
            tit = "Texto completo"
        else:
            fn = "00-preambulo.md" if k == 0 else f"{k:02d}-{mkslug(c['titulo'])}.md"; tit = c["titulo"]
        aviso = f"\n{nota}\n" if nota else ""
        escribir(carpeta / fn, f"# {nombre}\n\n> Fuente: `leyes_raw/{raw}` · Sección: {tit}\n{aviso}\n" + "\n".join(c["out"]))
        salida.append([fn, tit, list(c["est"]), list(c["arts"])])
    base = [a[0] for s in salida for a in s[3] if not a[1]]
    mx = max(base) if base else 0
    huecos = sorted(set(range(1, mx + 1)) - set(base))
    if huecos:
        h = ", ".join(map(str, huecos[:60])) + (" …" if len(huecos) > 60 else "")
        nota = (nota + "\n\n" if nota else "") + f"> Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): {h}."
    tot = indice(carpeta, nombre, raw, [tuple(s) for s in salida], nota)
    return tot, mx, huecos, len(salida)


if __name__ == "__main__":
    reg = json.load(open(_args[0], encoding="utf-8"))
    sel = set(_args[1:])
    for e in reg:
        if sel and e["slug"] not in sel: continue
        try:
            tot, mx, huecos, nf = procesar(e)
            print(f"{e['slug']}: arts={tot} max={mx} archivos={nf} huecos={huecos[:25]}{'…' if len(huecos) > 25 else ''}")
        except Exception as ex:
            print(e["slug"], "ERROR", repr(ex)[:150])
