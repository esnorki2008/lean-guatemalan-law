"""Inserta en leyes/<codigo>/ los artículos que faltan, tomados de una copia local de
lexifina/guatemala-law (carpeta codigos/<codigo>/). No reemplaza ningún texto existente.
Uso: python -I scripts/incorporar_faltantes.py <ruta_repo_lexifina> [codigo ...]"""
import os, re, sys
REPO = sys.argv[1]; LEYES = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "leyes")
RANK = {"bis": 1, "ter": 2, "quater": 3, "quinquies": 4, "sexies": 5, "septies": 6, "octies": 7}
def rank(s):
    s = re.sub(r"[^a-z]", "", s.lower())
    if not s: return 0
    return RANK.get(s) or (ord(s[0]) - 96 if len(s) == 1 else 99)
def disp(s):
    s = re.sub(r"[^A-Za-z]", "", s)
    return "" if not s else (s.capitalize() if len(s) > 1 else f"“{s.upper()}”")
def theirs(c):
    r = {}
    for dp, _, fn in os.walk(os.path.join(REPO, "codigos", c)):
        for f in fn:
            m = re.match(r"art-0*(\d+)(?:-([a-z]+))?\.md$", f)
            if m and not (m[2] and len(m[2]) == 1 and c == "codigo-de-comercio"):  # "-b" de Comercio = número repetido en la fuente
                r[(int(m[1]), rank(m[2] or ""))] = (os.path.join(dp, f), m[2] or "")
    return r
def procesar(c):
    d = os.path.join(LEYES, c)
    files = sorted(f for f in os.listdir(d) if f.endswith(".md") and f != "index.md")
    lines = {f: open(os.path.join(d, f), encoding="utf-8").read().split("\n") for f in files}
    ours = []  # (key, file, idx)
    for f in files:
        for i, l in enumerate(lines[f]):
            m = re.match(r"###### Art[íi]culo (\d+)\s*(.*)", l)
            if m: ours.append(((int(m[1]), rank(m[2])), f, i))
    have = {k for k, _, _ in ours}
    falt = sorted(k for k in theirs(c) if k not in have)
    T = theirs(c); nuevos = []
    for k in falt:
        path, suf = T[k]
        txt = open(path, encoding="utf-8").read().strip().split("\n")
        if txt and txt[0].startswith("# "): txt = txt[1:]
        cuerpo = "\n".join(txt).strip()
        cuerpo = re.sub(r"^\s*ART[ÍI]CULO\s+\d+\s*(?:[“”\"]?[A-Za-z]+[“”\"]?\b)?\s*[.\-–]*\s*", "", cuerpo, flags=re.I, count=1)
        if len(cuerpo) < 15: continue
        # predecesor: mayor clave menor que k (empate: la primera aparición)
        pred = None
        for kk, f, i in ours:
            if kk < k and (pred is None or kk > pred[0]): pred = (kk, f, i)
        if pred is None: continue
        _, f, i = pred
        j = i + 1
        while j < len(lines[f]) and not lines[f][j].startswith("#"): j += 1
        head = f"###### Artículo {k[0]}{' ' + disp(suf) if suf else ''}"
        bloque = ["", head, "", cuerpo, "", "*[Artículo incorporado desde lexifina/guatemala-law: faltaba en la conversión del PDF original; verificar contra el Diario Oficial.]*", ""]
        lines[f][j:j] = bloque
        ours = [(kk, ff, ii + (len(bloque) if ff == f and ii >= j else 0)) for kk, ff, ii in ours] + [(k, f, j + 1)]
        ours.sort(key=lambda x: (x[1], x[2]))
        m = re.match(r"\(([^)]{2,60})\)", cuerpo)
        nuevos.append((k, suf, f, m[1] if m else re.sub(r"\s+", " ", cuerpo)[:50]))
    for f in files: open(os.path.join(d, f), "w", encoding="utf-8", newline="\n").write("\n".join(lines[f]))
    # índice
    ip = os.path.join(d, "index.md"); I = open(ip, encoding="utf-8").read().split("\n")
    for k, suf, f, tit in nuevos:
        sec = next(n for n, l in enumerate(I) if l.startswith("### [") and f"[{f}]" in l)
        prev = None
        for n in range(sec + 1, len(I)):
            if I[n].startswith("### ["): break
            m = re.match(r"- Artículo (\d+)\s*([^:]*):", I[n])
            if m and (int(m[1]), rank(m[2])) < k: prev = n
        I.insert((prev if prev is not None else sec + 1) + 1, f"- Artículo {k[0]}{' ' + disp(suf) if suf else ''}: {tit}")
    txt = "\n".join(I)
    txt = re.sub(r"(\d+) artículos en", lambda m: f"{int(m[1]) + len(nuevos)} artículos en", txt, count=1)
    if nuevos and "lexifina" not in txt:
        txt = txt.replace("\n## Resumen por archivo", f"\n> Aviso: se incorporaron {len(nuevos)} artículos que faltaban en la conversión, tomados de la copia secundaria `lexifina/guatemala-law` (marcados con nota en el texto): " + ", ".join(f"{k[0]}{' ' + disp(s) if s else ''}" for k, s, _, _ in nuevos) + ".\n\n## Resumen por archivo", 1)
    open(ip, "w", encoding="utf-8", newline="\n").write(txt)
    print(c, "incorporados:", len(nuevos))
    return len(nuevos)
for c in (sys.argv[2:] or ["codigo-civil", "codigo-de-comercio", "codigo-de-trabajo", "codigo-penal", "codigo-procesal-penal"]): procesar(c)
