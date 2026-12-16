"""Convierte CODIGO_PROCESAL_PENAL.pdf y 27234.pdf (Código Penal 1889, escaneado/OCR) a leyes/*.md.
Uso: python -I scripts/convertir_nuevas.py <carpeta_pdfs> (requiere PyMuPDF)."""
import re, sys, json
from pathlib import Path
import fitz

RAIZ = Path(__file__).resolve().parents[1]
PDFS = Path(sys.argv[1]) if len(sys.argv) > 1 else RAIZ / "leyes_raw"


def paginas(pdf):
    return [p.get_text() for p in fitz.open(pdf)]


def reflujo(lineas):
    """Une líneas en párrafos: respeta líneas en blanco, des-guioniza cortes de línea."""
    parrafos, act = [], []
    for l in lineas + [""]:
        l = l.strip()
        if not l:
            if act:
                parrafos.append(act); act = []
            continue
        act.append(l)
    out = []
    for p in parrafos:
        s = ""
        for l in p:
            if s.endswith("-") and len(s) > 1 and s[-2].isalpha() and l[:1].islower():
                s = s[:-1] + l
            else:
                s = (s + " " + l) if s else l
        out.append(re.sub(r"\s+", " ", s).strip())
    # unir párrafos partidos por salto de página (sin puntuación final)
    res = []
    for s in out:
        if res and not re.search(r"[.:;?!”\")]$", res[-1]) and s[:1].islower():
            res[-1] += " " + s
        else:
            res.append(s)
    return res


def escribir(ruta, texto):
    ruta.parent.mkdir(parents=True, exist_ok=True)
    ruta.write_text(texto.rstrip() + "\n", encoding="utf-8", newline="\n")


# ---------------------------------------------------------------- CPP
def procesal_penal():
    pdf = "CODIGO_PROCESAL_PENAL.pdf"
    nombre = "Código Procesal Penal (Decreto 51-92 del Congreso de la República)"
    carpeta = RAIZ / "leyes" / "codigo-procesal-penal"
    txt = "\n".join(paginas(PDFS / pdf))
    txt = re.sub(r"<<<P\d+>>>", "", txt)
    L = txt.split("\n")
    re_art = re.compile(r"^\s*Artículo\s+(\d+)\.?\s*-?\s*(.*)$")
    re_h = re.compile(r"^\s*(LIBRO|TITULO|CAPITULO|SECCION)\b\s*(.*?)\s*$")
    # tokens: ('h', nivel, texto) | ('a', n, resto) | ('l', linea)
    toks, i = [], 0
    niv = {"LIBRO": 2, "TITULO": 3, "CAPITULO": 4, "SECCION": 5}
    while i < len(L):
        l = L[i]
        m = re_art.match(l)
        h = re_h.match(l)
        if m:
            toks.append(("a", int(m[1]), m[2])); i += 1; continue
        if h and l.strip().upper() == l.strip():
            j = i + 1; nom = []
            while j < len(L) and len(nom) < 3:
                s = L[j].strip()
                if not s:
                    if nom: break
                    j += 1; continue
                if re_art.match(L[j]) or re_h.match(L[j]) or not s.upper() == s or len(s) > 70:
                    break
                nom.append(s); j += 1
            toks.append(("h", niv[h[1]], " ".join([l.strip()] + nom))); i = j; continue
        toks.append(("l", l)); i += 1
    # preámbulo: líneas antes del primer encabezado
    pre, cur = [], None
    k = next(x for x, t in enumerate(toks) if t[0] == "h")
    pre = [t[1] for t in toks[:k] if t[0] == "l"]
    # agrupar por Libro
    libros, cur = [], None
    for t in toks[k:]:
        if t[0] == "h" and t[1] == 2:
            cur = {"titulo": t[2], "items": []}; libros.append(cur)
        cur["items"].append(t)
    arts = []
    salida = []
    cab = lambda s: f"> Fuente: `leyes_raw/{pdf}` · Sección: {s}\n"
    escribir(carpeta / "00-preambulo.md", f"# {nombre}\n\n{cab('Preámbulo y considerandos')}\n" + "\n\n".join(reflujo(pre)))
    salida.append(("00-preambulo.md", "Preámbulo y considerandos", [], []))
    for n, lb in enumerate(libros, 1):
        cuerpo, estructura, nums, buf, cur_a = [], [], [], [], None

        def cerrar():
            nonlocal buf
            if cur_a is not None:
                cuerpo.append(f"###### Artículo {cur_a[0]}\n")
                ps = reflujo([cur_a[1]] + buf) if cur_a[1] else reflujo(buf)
                cuerpo.append("\n\n".join(ps) + "\n")
            elif buf:
                ps = reflujo(buf)
                if ps: cuerpo.append("\n\n".join(ps) + "\n")
            buf = []
        for t in lb["items"]:
            if t[0] == "h":
                cerrar(); cur_a = None
                cuerpo.append("#" * t[1] + " " + t[2] + "\n")
                if t[1] <= 4: estructura.append(t[2])
            elif t[0] == "a":
                cerrar(); cur_a = (t[1], t[2]); nums.append(t[1]); arts.append((t[1], t[2], lb["titulo"]))
            else:
                buf.append(t[1])
        cerrar()
        slug = re.sub(r"[^a-z0-9]+", "-", lb["titulo"].lower().translate(str.maketrans("áéíóúñ", "aeioun"))).strip("-")[:60]
        fn = f"{n:02d}-{slug}.md"
        escribir(carpeta / fn, f"# {nombre}\n\n{cab(lb['titulo'])}\n" + "\n".join(cuerpo))
        salida.append((fn, lb["titulo"], estructura, nums))
    return carpeta, nombre, pdf, salida


# ---------------------------------------------------------------- CP 1889
def penal_1889():
    pdf = "27234.pdf"
    nombre = "Código Penal de 1889 (Decreto 48 de la Asamblea Nacional Legislativa; edición de 1914)"
    carpeta = RAIZ / "leyes" / "codigo-penal-1889"
    pags = paginas(PDFS / pdf)
    ruido = re.compile(r"^\s*(\d{1,3}|C\. ?P\.? ?-? ?\d+\.?|C[ÓO]DIGO PE\S*|LIBRO\s+\S{1,3}\.?\s*-.*|.{0,4}ÍNDICE.*)\s*$", re.I)
    lineas = []
    for pi, p in enumerate(pags, 1):
        for l in p.split("\n"):
            if pi > 3 and ruido.match(l):
                continue
            lineas.append((pi, l))
    # inicio del articulado y fin
    ini = next(i for i, (p, l) in enumerate(lineas) if re.match(r"\s*T[ÍI]TULO PRELIMINAR", l) and p > 10)
    fin = next(i for i, (p, l) in enumerate(lineas) if "Quedan derogadas todas las leyes penales" in l or "Qnedan derogadas todas" in l)
    # fin del último artículo: línea "POR TANTO"
    fin2 = next(i for i in range(fin, len(lineas)) if lineas[i][1].strip().startswith("POR TANTO"))
    re_a = re.compile(r"(?:^|(?<=[\s\W\d]))(?:Art|A rt|A\Wrt|A\Wt)\S{0,8}\s*(\d(?: ?\d){0,2})(?:\s?[9QO](?!\d))?\s*([^\d\s]{0,2})\s*[\.\-—–,]", re.I)
    cand = []
    for i in range(ini, fin2):
        m = re_a.search(lineas[i][1])
        if m and not re.search(r"\b(?:el|los|del|este|dicho|y|al|en)\s+art\S*\s*$", lineas[i][1][:m.start() + 3], re.I) and m.start() < 25:
            cand.append((i, int(m[1].replace(" ", "")), m[2]))
    ok, esp = [], 1
    for i, n, suf in cand:
        if n == esp or (n % 10 == 9 and n // 10 == esp and suf == "") or (n == esp and True):
            val = esp
        elif esp < n <= esp + 3 and not any(c[1] == esp for c in cand[cand.index((i, n, suf)) + 1: cand.index((i, n, suf)) + 6]):
            val = n
        elif n % 10 == 9 and esp < n // 10 <= esp + 3 and n // 10 != n:
            val = n // 10
        else:
            continue
        ok.append((i, val)); esp = val + 1
    # segunda pasada: marcadores "Artículo" con número ilegible entre artículos reconocidos
    re_ilegible = re.compile(r"(?:^|\s)(?:Art|A rt|A\Wrt|A\Wt)\S{0,8}\s*(?:\S{1,5}|\S \S)\s*[\.\-—–]")
    extra = []
    for k in range(len(ok) - 1):
        (i0, n0), (i1, n1) = ok[k], ok[k + 1]
        hueco = list(range(n0 + 1, n1))
        if not hueco: continue
        ms = [i for i in range(i0 + 1, i1) if re_ilegible.search(lineas[i][1])]
        if len(ms) == len(hueco):
            extra += list(zip(ms, hueco))
    ok = sorted(ok + extra)
    # artículos 1-9 se numeran con ordinal (1º…9º): "19" -> 1, etc. cubierto por la regla n%10==9
    arts = []
    for k, (i, n) in enumerate(ok):
        j = ok[k + 1][0] if k + 1 < len(ok) else fin2
        txt = [lineas[i][1]] + [l for _, l in lineas[i + 1:j]]
        txt[0] = re_a.sub("", txt[0], count=1).strip()
        txt[0] = re.sub(r"^(?:Art|A\Wrt|A\Wt)\S{0,8}\s*\S{1,5}\s*[\.\-—–]+\s*", "", txt[0])
        arts.append((n, "\n".join(txt), lineas[i][0]))
    return carpeta, nombre, pdf, lineas, ini, fin2, arts



TITULOS_1889 = {
 "01": ["TÍTULO PRELIMINAR"],
 "02": ["TÍTULO I — De los delitos y faltas y de las circunstancias que eximen de la responsabilidad",
        "TÍTULO II — De las personas responsables de los delitos y faltas", "TÍTULO III — De las penas",
        "TÍTULO IV — De la responsabilidad civil", "TÍTULO V — De las penas en que incurren los que quebrantan las condenas",
        "TÍTULO VI — De la extinción de la responsabilidad penal"],
 "03": ["TÍTULO I — Delitos contra la seguridad exterior del Estado", "TÍTULO II — Delitos contra la seguridad interior del Estado y contra el orden público",
        "TÍTULO III — De las falsedades", "TÍTULO IV — Delitos contra la salud pública", "TÍTULO V — Juegos y rifas",
        "TÍTULO VI — De los delitos de los empleados públicos en el ejercicio …", "TÍTULO VII — Delitos contra las personas",
        "TÍTULO VIII — Delitos contra la honestidad", "TÍTULO IX — Delitos contra el honor", "TÍTULO X — Delitos contra el estado civil de las personas",
        "TÍTULO XI — Delitos contra la seguridad y la libertad", "TÍTULO XII — Delitos contra la propiedad", "TÍTULO XIII — Imprudencia temeraria",
        "TÍTULO XIV — Disposiciones generales"],
 "04": ["TÍTULO I — Faltas contra el orden público", "TÍTULO II — Faltas contra los intereses generales y régimen de las poblaciones",
        "TÍTULO III — Faltas contra las personas", "TÍTULO IV — Faltas contra la propiedad", "TÍTULO V — Disposiciones finales"],
}
LIBROS_1889 = [  # (archivo, nombre, primer artículo, último artículo)
 ("01-titulo-preliminar.md", "TÍTULO PRELIMINAR", 1, 10),
 ("02-libro-i-disposiciones-generales.md", "LIBRO I — Disposiciones generales sobre los delitos y faltas, las personas responsables y las penas", 11, 119),
 ("03-libro-ii-delitos-y-sus-penas.md", "LIBRO II — De los delitos y sus penas", 120, 436),
 ("04-libro-iii-faltas-y-su-castigo.md", "LIBRO III — De las faltas y su castigo", 437, 473),
]


def emitir_1889():
    carpeta, nombre, pdf, lineas, ini, fin2, arts = penal_1889()
    aviso = ("> **Aviso de calidad:** el PDF es un escaneo de la edición de 1914 y el texto proviene de OCR. Hay errores de reconocimiento "
             "(letras y dígitos confundidos, palabras partidas, signos espurios). Ante cualquier duda, el PDF es la fuente de verdad. "
             "Este código fue sustituido por legislación posterior; es un texto histórico.\n")
    cab = lambda sec: f"# {nombre}\n\n> Fuente: `leyes_raw/{pdf}` · Sección: {sec}\n\n{aviso}\n"
    # front matter (decretos e informe), sin portada
    fm = [l for p, l in lineas[:ini] if p >= 2]
    fm = [l for l in fm if l.strip()]
    escribir(carpeta / "00-decreto-48-e-informe.md", cab("Decreto 48, informe de la Comisión Codificadora y decretos conexos") + "\n" + "\n\n".join(reflujo(fm)))
    por = {a[0]: a for a in arts}
    faltan = [n for n in range(1, 474) if n not in por]
    salida = [("00-decreto-48-e-informe.md", "Decreto 48, informe de la Comisión Codificadora y decretos conexos", [], [])]
    for k, (fn, nom, a, b) in enumerate(LIBROS_1889, 1):
        cuerpo = [f"## {nom}\n"]
        nums = []
        for n in range(a, b + 1):
            if n not in por:
                cuerpo.append(f"###### Artículo {n}\n\n[Encabezado no reconocido por el OCR; el texto de este artículo no se pudo aislar. Consultar el PDF.]\n")
                continue
            texto = por[n][1]
            texto = re.sub(r"LIB\S{0,3}RO\s+III\s*$", "", texto)
            ps = reflujo(texto.split("\n"))
            cuerpo.append(f"###### Artículo {n}\n\n" + "\n\n".join(ps) + "\n")
            nums.append(n)
        if a == 437:
            cierre = []
            for p, l in lineas[fin2:]:
                if p > lineas[fin2][0] + 0 and re.match(r"\s*$", l): pass
                if p != lineas[fin2][0]: break
                cierre.append(l)
            cuerpo.append("\n\n".join(reflujo(cierre)) + "\n")
        escribir(carpeta / fn, cab(nom) + "\n".join(cuerpo))
        salida.append((fn, nom, TITULOS_1889[f"{k:02d}"], nums))
    return carpeta, nombre, pdf, salida, faltan, por


def titulo_corto(t):
    t = t.strip().replace("\n", " ")
    m = re.match(r"\(([^)]{2,80})\)", t)
    if m: return m[1].strip()
    return " ".join(t.split()[:10]) + ("…" if len(t.split()) > 10 else "")


def escribir_indice(carpeta, nombre, pdf, salida, titulos_por_art, nota=""):
    tot = sum(len(x[3]) for x in salida)
    L = [f"# {nombre}", "", f"Fuente original: `leyes_raw/{pdf}`. {tot} artículos en {len(salida)} archivo(s).", ""]
    if nota: L += [nota, ""]
    L += ["## Resumen por archivo", "", "| Archivo | Contenido | Artículos |", "|---|---|---|"]
    for fn, nom, est, nums in salida:
        rango = f"{min(nums)} a {max(nums)}" if nums else "—"
        L.append(f"| [{fn}]({fn}) | {nom} | {rango} |")
    L += ["", "## Detalle: estructura y artículos por archivo", ""]
    for fn, nom, est, nums in salida:
        L += [f"### [{fn}]({fn}) — {nom}", ""]
        for e in est: L.append(f"**{e}**")
        if est: L.append("")
        for n in nums: L.append(f"- Artículo {n}: {titulos_por_art.get(n, '')}")
        L.append("")
    escribir(carpeta / "index.md", "\n".join(L))


def main_():
    c, n, p, s = procesal_penal()
    tit = {}
    for fn, nom, est, nums in s:
        if not nums: continue
        txt = (c / fn).read_text(encoding="utf-8")
        for m in re.finditer(r"^###### Art\u00edculo (\d+)\n\n(.+)$", txt, re.M):
            tit[int(m[1])] = titulo_corto(m[2])
    escribir_indice(c, n, p, s, tit)
    c, n, p, s, faltan, por = emitir_1889()
    tit = {k: titulo_corto(v[1].replace("\n", " ")) for k, v in por.items()}
    nota = ("> Texto obtenido por OCR de un escaneo (edición de 1914); puede contener errores de reconocimiento. "
            "Artículos cuyo encabezado no se reconoció: " + (", ".join(map(str, faltan)) or "ninguno") + ".")
    escribir_indice(c, n, p, s, tit, nota)
    print("faltan", faltan)


if __name__ == "__main__":
    main_()
