"""Convierte a leyes/*.md: Código Penal (Decreto 17-73), Ley del Régimen Penitenciario (33-2006),
Ley de Aceptación de Cargos (10-2019, OCR) y, si existe su transcripción, Ley de Antejuicio (85-2002).
Uso: python -I scripts/convertir_adicionales.py <carpeta_con_pdfs>. Reutiliza convertir_nuevas."""
import re, sys
from pathlib import Path
import fitz
sys.path.insert(0, str(Path(__file__).resolve().parent))
import convertir_nuevas as cn
from convertir_nuevas import reflujo, escribir, RAIZ

ORIG = Path(sys.argv[1])
NIV = {"LIBRO": 2, "TITULO": 3, "TÍTULO": 3, "CAPITULO": 4, "CAPÍTULO": 4, "SECCION": 5, "SECCIÓN": 5}
RE_H = re.compile(r"^\s*(LIBRO|T[ÍI]TULO|CAP[ÍI]TULO|SECCI[ÓO]N)\b\s*(.*?)\s*$")
SUF = r"(Bis|Ter|Qu[áa]ter|Quinquies|Sexies|Septies|Octies|Nonies|Decies|[“\"][A-Z][”\"])"
RE_A = re.compile(r"^\s*\*?\s*ART[ÍI]CULO\*?\s+(\d+)\.?\s*(?:" + SUF + r"\b)?\.?\s*-?\s*(.*)$|^\s*\*?\s*Art[íi]culo\s+(\d+)\.?\s*(?:" + SUF + r"\b)?\.?\s*-?\s*(.*)$")


def paginas_txt(pdf, ruido):
    out = []
    for p in fitz.open(pdf):
        for l in p.get_text().split("\n"):
            if any(r.match(l) for r in ruido): continue
            out.append(l.replace("#176;", "°").replace("GUuml;", "GÜ").replace("uml;", "ü"))
    return out


def tokenizar(L):
    toks, i, last = [], 0, 0
    while i < len(L):
        l = L[i]
        m = RE_A.match(l)
        if m:
            n = int(m[1] or m[4]); suf = m[2] or m[5]; resto = m[3] if m[1] else m[6]
            ok = n == last + 1 or (n == last and suf) or n == 1 or last + 1 < n <= last + 3
            if ok and not (n == 1 and last > 20 and not suf):
                if last + 1 < n <= last + 3: print("  aviso: salto", last, "->", n)
                toks.append(("a", n, (suf or "").capitalize(), resto)); last = n; i += 1; continue
        h = RE_H.match(l)
        if h and l.strip() == l.strip().upper() and len(l.strip()) < 40:
            j = i + 1; nom = []
            while j < len(L) and len(nom) < 3:
                s = L[j].strip()
                if not s:
                    if nom: break
                    j += 1; continue
                if RE_A.match(L[j]) or RE_H.match(L[j]) or s != s.upper() or len(s) > 80: break
                nom.append(s); j += 1
            toks.append(("h", NIV[h[1].upper()], " ".join([l.strip()] + nom))); i = j; continue
        toks.append(("l", l)); i += 1
    return toks


def render(toks, nivel_archivo=2):
    """Devuelve lista de secciones [(titulo_archivo, estructura, [(n,suf,titulo)], cuerpo)] cortadas por encabezados de nivel 2 (si hay)."""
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
    for t in toks:
        if t[0] == "h" and t[1] == 2:
            cerrar(); nueva(t[2]); cur["out"].append(f"## {t[2]}\n"); cur["est"].append(t[2]); continue
        if t[0] == "h":
            cerrar(); cur["out"].append("#" * t[1] + " " + t[2] + "\n"); cur["est"].append(t[2]); continue
        if t[0] == "a":
            cerrar(); cur["art"] = (t[1], t[2], t[3]); cur["arts"].append((t[1], t[2], t[3])); continue
        cur["buf"].append(t[1])
    cerrar()
    return secs


def titulo(resto):
    resto = re.sub(r"^[\s\*]+", "", resto or "")
    m = re.match(r"(.{3,110}?)[.:]", resto)
    return (m[1] if m else " ".join(resto.split()[:10])).strip()


def volcar(carpeta, nombre, pdf, secs, archivos, nota="", sec_unica=False):
    aviso = f"\n{nota}\n" if nota else ""
    salida = []
    for k, c in enumerate(secs):
        if not c["out"] and not c["arts"]: continue
        fn = archivos[k] if not sec_unica else "ley-completa.md"
        escribir(carpeta / fn, f"# {nombre}\n\n> Fuente: `leyes_raw/{pdf}` · Sección: {c['titulo']}\n{aviso}\n" + "\n".join(c["out"]))
        salida.append((fn, c["titulo"], c["est"], c["arts"]))
    return salida


def indice(carpeta, nombre, pdf, salida, nota=""):
    tot = sum(len(s[3]) for s in salida)
    L = [f"# {nombre}", "", f"Fuente original: `leyes_raw/{pdf}`. {tot} artículos en {len(salida)} archivo(s).", ""]
    if nota: L += [nota, ""]
    L += ["## Resumen por archivo", "", "| Archivo | Contenido | Artículos |", "|---|---|---|"]
    for fn, nom, est, arts in salida:
        r = f"{arts[0][0]}{' ' + arts[0][1] if arts[0][1] else ''} a {arts[-1][0]}{' ' + arts[-1][1] if arts[-1][1] else ''}" if arts else "—"
        L.append(f"| [{fn}]({fn}) | {nom} | {r} |")
    L += ["", "## Detalle: estructura y artículos por archivo", ""]
    for fn, nom, est, arts in salida:
        L += [f"### [{fn}]({fn}) — {nom}", ""]
        L += [f"**{e}**" for e in est]
        if est: L.append("")
        for n, suf, resto in arts:
            L.append(f"- Artículo {n}{' ' + suf if suf else ''}: {titulo(resto)}")
        L.append("")
    escribir(carpeta / "index.md", "\n".join(L))
    return tot


def slug(t):
    return re.sub(r"[^a-z0-9]+", "-", t.lower().translate(str.maketrans("áéíóúñ", "aeioun"))).strip("-")[:55]


def codigo_penal():
    pdf = "CODIGO_PENAL_17-73.pdf"
    nombre = "Código Penal (Decreto 17-73 del Congreso de la República, con reformas)"
    L = paginas_txt(ORIG / pdf, [re.compile(r"^\s*DECRETO DEL CONGRESO 17-73\s*$"), re.compile(r"^\s*P[áa]gina \d+/\d+\s*$")])
    secs = render(tokenizar(L))
    if not secs[0]["out"] and not secs[0]["arts"]: pass
    # archivos: preámbulo + un archivo por Libro
    arch = ["00-preambulo.md"] + [f"{i:02d}-{slug(c['titulo'])}.md" for i, c in enumerate(secs[1:], 1)]
    nota = ("> Texto de la compilación con reformas publicada por el Ministerio de Cultura y Deportes. Las notas `*Reformado/Adicionado/Derogado por…` "
            "del PDF se conservan dentro de cada artículo; **verificar vigencia fuera de este repo** (reformas posteriores a la compilación no incluidas).")
    sal = volcar(RAIZ / "leyes" / "codigo-penal", nombre, pdf, secs, arch, nota)
    return RAIZ / "leyes" / "codigo-penal", nombre, pdf, sal, nota


def penitenciario():
    pdf = "LEY_REGIMEN_PENITENCIARIO_33-2006.pdf"
    nombre = "Ley del Régimen Penitenciario (Decreto 33-2006 del Congreso de la República)"
    L = paginas_txt(ORIG / pdf, [re.compile(r"^\s*\d{1,3}\s*$")])
    secs = render(tokenizar(L))
    # un solo archivo: unir secciones (no hay encabezados LIBRO)
    assert len(secs) == 1, len(secs)
    nota = ("> Texto original de 2006 (copia de Plaza Pública). **No incorpora reformas posteriores** (p. ej. Decreto 3-2025 del Congreso); verificar vigencia.")
    sal = volcar(RAIZ / "leyes" / "ley-del-regimen-penitenciario", nombre, pdf, secs, [], nota, sec_unica=True)
    return RAIZ / "leyes" / "ley-del-regimen-penitenciario", nombre, pdf, sal, nota


def aceptacion():
    pdf = "LEY_ACEPTACION_DE_CARGOS_10-2019.pdf"
    nombre = "Ley de Aceptación de Cargos (Decreto 10-2019 del Congreso de la República; reforma el Código Procesal Penal)"
    c = "".join(p.get_text() for p in fitz.open(ORIG / pdf))
    ini = c.find("DECRETO N", c.find("DECRETO N") + 30)
    ini = c.rfind("CONGRESO DE LA REP", 0, ini)
    fin = c.find("ORGANISMO EJECUTIVO", c.find("EMITIDO EN EL PALACIO"))
    t = c[ini:fin]
    t = re.sub(r"^.*(?:Departamento de Informaci.n Legislativa|DIARIO de CENTRO|^Guatemala, LUNES|N.MER\s?0?67|^\s*\.?\s*\d\s*$).*$", "", t, flags=re.M)
    L = t.split("\n")
    pre, arts, cur, n = [], [], None, 0
    for l in L:
        m = re.match(r"^\s*Art\S{1,8}\s+(\d{1,2})[\.\-]\s*(.*)$", l)
        if m and not l.lstrip().startswith('"'):
            n += 1; cur = {"n": n, "resto": m[2], "buf": []}; arts.append(cur); continue
        (cur["buf"] if cur else pre).append(l)
    out = []
    ps = reflujo(pre)
    out.append("\n\n".join(ps) + "\n")
    lista = []
    for a in arts:
        out.append(f"###### Artículo {a['n']}\n")
        out.append("\n\n".join(reflujo(([a["resto"]] if a["resto"] else []) + a["buf"])) + "\n")
        lista.append((a["n"], "", a["resto"]))
    nota = ("> **Aviso de calidad:** transcripción por OCR de la edición del Diario de Centro América del 16-dic-2019 (puede haber errores de reconocimiento; "
            "el OCR leyó un artículo 5 como \"6\", aquí los artículos se numeran en orden de aparición: 1 a 15). Los artículos del decreto **adicionan al Código Procesal Penal los "
            "artículos 491 Bis a 491 Quaterdecies** (Título VI, Libro IV). Estado de vigencia (suspensión provisional y su revocatoria por la Corte de Constitucionalidad): verificar fuera del repo.")
    carpeta = RAIZ / "leyes" / "ley-de-aceptacion-de-cargos"
    escribir(carpeta / "ley-completa.md", f"# {nombre}\n\n> Fuente: `leyes_raw/{pdf}` · Sección: Decreto completo\n\n{nota}\n\n" + "\n".join(out))
    return carpeta, nombre, pdf, [("ley-completa.md", "Decreto 10-2019 completo", ["Decreto 10-2019"], lista)], nota


if __name__ == "__main__":
    for f in (codigo_penal, penitenciario, aceptacion):
        c, n, p, s, nota = f()
        print(c.name, indice(c, n, p, s, nota), [x[0] for x in s])
