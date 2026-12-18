"""Convierte la estructura documental a Lean 4. No modifica las lecturas jurídicas."""
import argparse
import hashlib
from collections import Counter
import json
import re
from pathlib import Path
from controles import extraer, modulos_controles
from formalizar import modulos_formalizacion

RAIZ = Path(__file__).resolve().parents[1]
# Nombres públicos estables, independientes del orden del índice.
LEYES = {
    "ley-electoral-y-de-partidos-politicos": "Electoral",
    "ley-de-emision-del-pensamiento": "Pensamiento",
    "constitucion-politica": "Constitucion",
    "ley-de-amparo-exhibicion-personal-y-de-constitucionalidad": "Amparo",
    "ley-de-orden-publico": "Orden",
    "codigo-procesal-penal": "ProcesalPenal",
    "codigo-penal-1889": "Penal1889",
    "codigo-penal": "Penal",
    "ley-del-regimen-penitenciario": "RegimenPenitenciario",
    "ley-de-aceptacion-de-cargos": "AceptacionCargos",
    "ley-en-materia-de-antejuicio": "Antejuicio",
    "codigo-civil": "Civil",
    "codigo-de-comercio": "Comercio",
    "codigo-de-migracion": "Migracion",
    "codigo-de-trabajo": "Trabajo",
    "codigo-municipal": "Municipal",
    "codigo-procesal-civil-y-mercantil": "ProcesalCivilMercantil",
    "codigo-tributario": "Tributario",
    "ley-contra-el-femicidio": "Femicidio",
    "ley-contra-el-lavado-de-dinero": "Lavado",
    "ley-contra-la-corrupcion": "Corrupcion",
    "ley-contra-la-delincuencia-organizada": "DelincuenciaOrganizada",
    "ley-contra-la-narcoactividad": "Narcoactividad",
    "ley-contra-la-violencia-intrafamiliar": "ViolenciaIntrafamiliar",
    "ley-contra-la-violencia-sexual-explotacion-y-trata": "ViolenciaSexual",
    "ley-de-acceso-a-la-informacion-publica": "AccesoInformacion",
    "ley-de-actualizacion-tributaria": "ActualizacionTributaria",
    "ley-de-armas-y-municiones": "Armas",
    "ley-de-bancos-y-grupos-financieros": "Bancos",
    "ley-de-consejos-de-desarrollo-urbano-y-rural": "ConsejosDesarrollo",
    "ley-de-contrataciones-del-estado": "Contrataciones",
    "ley-de-la-carrera-judicial": "CarreraJudicial",
    "ley-de-probidad": "Probidad",
    "ley-de-proteccion-integral-de-la-ninez-y-adolescencia": "Ninez",
    "ley-de-proteccion-y-mejoramiento-del-medio-ambiente": "MedioAmbiente",
    "ley-de-servicio-civil": "ServicioCivil",
    "ley-de-transito": "Transito",
    "ley-del-impuesto-al-valor-agregado": "IVA",
    "ley-del-organismo-judicial": "OrganismoJudicial",
    "ley-organica-de-la-contraloria-general-de-cuentas": "Contraloria",
    "ley-organica-del-organismo-legislativo": "OrganismoLegislativo",
    "ley-organica-del-presupuesto": "Presupuesto",
    "codigo-de-salud": "Salud",
    "ley-de-adopciones": "Adopciones",
    "ley-de-educacion-nacional": "Educacion",
    "ley-de-mineria": "Mineria",
    "ley-de-propiedad-industrial": "PropiedadIndustrial",
    "ley-del-mercado-de-valores-y-mercancias": "MercadoValores",
    "ley-forestal": "Forestal",
    "ley-de-almacenes-generales-de-deposito": "Almacenes",
    "ley-de-areas-protegidas": "AreasProtegidas",
    "ley-de-entidades-de-microfinanzas-y-de-microfinanzas-sin-fines-de-lucro": "Microfinanzas",
    "ley-de-idiomas-nacionales": "Idiomas",
    "ley-de-sociedades-financieras-privadas": "SociedadesFinancieras",
    "ley-de-supervision-financiera": "SupervisionFinanciera",
    "ley-general-de-descentralizacion": "Descentralizacion",
    "ley-monetaria": "Monetaria",
    "ley-organica-del-banco-de-guatemala": "BancoGuatemala",
    "ley-de-desarrollo-social": "DesarrolloSocial",
    "ley-de-dignificacion-y-promocion-integral-de-la-mujer": "DignificacionMujer",
    "ley-de-vivienda": "Vivienda",
    "ley-del-fondo-de-tierras": "FondoTierras",
    "ley-del-registro-de-informacion-catastral": "Catastro",
    "ley-del-servicio-municipal": "ServicioMunicipal",
    "ley-del-servicio-civico": "ServicioCivico",
    "ley-del-sistema-nacional-de-seguridad-alimentaria-y-nutricional": "SeguridadAlimentaria",
    "ley-de-garantias-mobiliarias": "GarantiasMobiliarias",
    "ley-de-libre-negociacion-de-divisas": "Divisas",
    "ley-para-el-control-de-animales-peligrosos": "AnimalesPeligrosos",
    "ley-para-el-reconocimiento-de-las-comunicaciones-y-firmas-electronicas": "FirmasElectronicas",
    "ley-para-prevenir-y-reprimir-el-financiamiento-del-terrorismo": "FinanciamientoTerrorismo",
    "ley-de-transito-y-su-reglamento-compilado": "TransitoCompilado",
    "reglamento-de-la-ley-de-contrataciones-del-estado-1992": "ReglamentoContrataciones1992",
    "reglamento-de-la-ley-organica-del-presupuesto": "ReglamentoPresupuesto",
    "reglamento-del-registro-nacional-forestal": "RegistroForestal",
    "ley-de-canteras": "Canteras",
    "ley-de-caza": "Caza",
    "ley-de-escuelas-e-institutos-normales-con-especialidades": "EscuelasNormales",
    "ley-de-la-autoridad-designada-del-sistema-portuario-nacional": "AutoridadPortuaria",
    "ley-de-parcelamientos-urbanos": "ParcelamientosUrbanos",
    "ley-de-sanidad-vegetal-y-animal": "SanidadVegetalAnimal",
    "ley-de-tarjetas-de-credito": "TarjetasCredito",
    "ley-de-vacunacion": "Vacunacion",
    "ley-del-organismo-ejecutivo": "OrganismoEjecutivo",
    "ley-general-de-pesca-y-acuicultura": "PescaAcuicultura",
    "ley-organica-de-la-procuraduria-general-de-la-nacion": "ProcuraduriaGeneral",
    "ley-organica-del-credito-hipotecario-nacional": "CreditoHipotecario",
    "ley-organica-del-instituto-guatemalteco-de-turismo": "Turismo",
    "ley-para-la-atencion-integral-del-cancer": "AtencionCancer",
    "ley-reguladora-de-las-areas-de-reserva-territoriales": "ReservasTerritoriales",
}
CABECERA = re.compile(r"^(#{2,6}) (.+)$", re.M)
NUMERO = r'(\d+)º?(?: (bis|ter|qu[áa]ter|quinquies|“[A-Z]”|"[A-Z]"))?'
CIERRE = re.compile(r"(?<=\s)(?:DADO EN EL (?:SALÓN DE SESIONES|PALACIO DEL ORGANISMO)|PASE AL (?:ORGANISMO )?EJECUTIVO PARA SU PUBLICACI)", re.I)


def cadena(s):
    # Los escapes de control \b y \f de JSON no son escapes de Lean.
    if isinstance(s, list):
        return "[" + ", ".join(map(cadena, s)) + "]"
    partes = re.split(r"([\b\f])", s)
    return '"' + "".join(f"\\u{ord(c):04x}" if i % 2 else json.dumps(c, ensure_ascii=False)[1:-1]
                         for i, c in enumerate(partes)) + '"'


def variante(modulo):
    return modulo.lower() if modulo.isupper() else modulo[0].lower() + modulo[1:]


def leer(p):
    return p.read_text(encoding="utf-8")


DESTINOS = {
    "del código penal": "Penal", "del código procesal penal": "ProcesalPenal",
    "del código civil": "Civil", "del código de trabajo": "Trabajo",
    "del código de comercio": "Comercio", "del código tributario": "Tributario",
    "del código municipal": "Municipal",
    "del código procesal civil y mercantil": "ProcesalCivilMercantil",
    "de la constitución política de la república de guatemala": "Constitucion",
    "de la constitución política de la república": "Constitucion",
    "de la ley del organismo judicial": "OrganismoJudicial",
    "de la ley del organismo ejecutivo": "OrganismoEjecutivo",
    "de la ley de tarjetas de crédito": "TarjetasCredito",
}
# Solo citas singulares con destino expreso. Se conservan las menciones en notas
# editoriales como candidatas, sin convertirlas en condiciones jurídicas.
REFERENCIA = re.compile(
    r"\bart[íi]culo[ \t]+" + NUMERO + r"[ \t]+("
    + "|".join(map(re.escape, DESTINOS))
    + r"|de (?:la presente|esta) (?:ley|constitución)|de este (?:código|reglamento))\b",
    re.I)


def sufijo_lean(suf):
    if not suf:
        return "", ".base"
    if suf[0] in '“"':
        letra = suf[1].upper()
        return letra, f".letra '{letra}'"
    normal = suf.lower().replace("á", "a")
    return normal.capitalize(), "." + normal


def extraer_refs(modulo, ident, texto, linea):
    for m in REFERENCIA.finditer(texto):
        nombre = DESTINOS.get(m[3].lower(), modulo)
        _, sufijo = sufijo_lean(m[2])
        ubicacion = linea + texto.count("\n", 0, m.start())
        yield (f"⟨{modulo}.{ident}.cita, {ubicacion}, {cadena(m[0])}, "
               f".{variante(nombre)}, {int(m[1])}, {sufijo}⟩")


def convertir(carpeta, modulo, refs, avisos, controles, textos):
    ruta = RAIZ / "leyes" / carpeta
    indice = leer(ruta / "index.md")
    archivos = re.findall(r"^### \[(.+?\.md)\]", indice, re.M)
    if sorted(archivos) != sorted(p.name for p in ruta.glob("*.md") if p.name != "index.md"):
        raise ValueError(f"Archivos distintos del índice en {carpeta}")
    salida = ["-- Generado por scripts/generar.py", "import Guatemala.Modelo", "",
              f"namespace Guatemala.{modulo}", ""]
    ids, docs = set(), []
    secciones = re.split(r"^### \[", indice, flags=re.M)[1:]
    apariciones = Counter()
    for i, nombre in enumerate(archivos):
        vistos = []
        p = ruta / nombre
        s = leer(p)
        pdf = re.search(r"> Fuente: `([^`]+)`", s)[1]
        rel = p.relative_to(RAIZ).as_posix()
        fuente = f"fuente{i}"
        salida += [f"def {fuente} : Fuente := ⟨{cadena(s.splitlines()[0][2:])}, {cadena(rel)}, {cadena(pdf)}⟩", ""]
        cabeceras = list(CABECERA.finditer(s))
        bloques, niveles, pos = [], {}, 0
        for j, m in enumerate(cabeceras):
            nivel = len(m[1])
            if nivel < 6:
                niveles = {k: v for k, v in niveles.items() if k < nivel}
                niveles[nivel] = m[2]
                continue
            n, suf = re.fullmatch("Artículo " + NUMERO, m[2], re.I).groups()
            suf, sufijo = sufijo_lean(suf)
            vistos.append(m[2])
            trans = any("TRANSITORIAS" in t.upper() for t in niveles.values())
            ident = ("trans" if trans else "art") + n + suf
            apariciones[ident] += 1
            ordinal = apariciones[ident]
            if ordinal > 1:
                if suf:
                    raise ValueError(f"Sufijo repetido en {rel} {ident}")
                ident += f"Aparicion{ordinal}"
                sufijo = f".repeticion {ordinal}"
            if ident in ids:
                raise ValueError(f"Colisión en {rel} {ident}")
            ids.add(ident)
            fin = cabeceras[j+1].start() if j+1 < len(cabeceras) else len(s)
            cierre = CIERRE.search(s, m.end(), fin)
            if cierre:
                fin = cierre.start()
            cuerpo = s[m.end():fin].strip()
            if not cuerpo:
                raise ValueError(f"Sin texto en {rel} {ident}")
            marca = "sinVerificar"
            if re.fullmatch(r"Derogado\.?|\(DEROGADO POR ARTÍCULO [^)]+\)\.", cuerpo, re.I):
                marca = "derogado"
            elif re.fullmatch(r"(?:[^.]+\. )?Suprimido\.?", cuerpo, re.I):
                marca = "suprimido"
            linea = s.count("\n", 0, m.start()) + 1
            textos[f"{rel}#L{linea}"] = (f"{modulo}.{ident}", s[m.start():fin])
            if marca == "sinVerificar" and ordinal == 1 and not trans:
                controles.extend(extraer(modulo, ident, s[m.start():fin], linea))
            refs.extend(extraer_refs(modulo, ident, s[m.start():fin], linea))
            jerarquia = cadena(list(niveles.values()))
            cita = f"⟨.{variante(modulo)}, {n}, {sufijo}, {str(trans).lower()}⟩"
            salida += [f"def {ident} : Articulo :=",
                       f"  ⟨{cita}, {fuente}, {linea}, {jerarquia}, .{marca},",
                       f"   {cadena(s[m.start():fin])}⟩", ""]
            bloques.append(f"({cadena(s[pos:m.start()])}, {ident})")
            pos = fin
        esperados = re.findall(r"^- (Artículo [^:]+):", secciones[i], re.M)
        if Counter(vistos) != Counter(esperados):
            raise ValueError(f"Numeración o multiplicidad distinta del índice en {rel}")
        if vistos != esperados:
            avisos.append(f"El orden en {nombre} difiere del índice. Se conserva el orden del texto.")
        # Listas cortas para evitar recursión profunda en el elaborador.
        grupos = []
        for k in range(0, len(bloques), 25):
            g = f"parte{i}_{k}"
            grupos.append(g)
            salida += [f"private def {g} : List (String × Articulo) := [",
                       "  " + ",\n  ".join(bloques[k:k+25]) + "]", ""]
        partes = " ++ ".join(grupos) or "[]"
        docs.append(f"doc{i}")
        salida += [f"def doc{i} : Documento := ⟨{fuente}, {partes}, {cadena(s[pos:])}⟩", ""]
    salida += ["def documentos : List Documento := [" + ", ".join(docs) + "]",
               "", f"end Guatemala.{modulo}", ""]
    return "\n".join(salida)


def generar():
    raiz = RAIZ / "leyes"
    indice = leer(raiz / "INDEX.md")
    carpetas = re.findall(r"^Carpeta: `leyes/([^/]+)/`", indice, re.M)
    existentes = {p.name for p in raiz.iterdir() if p.is_dir() and any(p.glob("*.md"))}
    if set(carpetas) != existentes or len(carpetas) != len(existentes):
        raise ValueError(f"Revisar INDEX.md y las carpetas: {existentes ^ set(carpetas)}")
    if set(LEYES) != existentes:
        raise ValueError(f"Actualizar nombres en LEYES: {existentes ^ set(LEYES)}")
    archivos = re.findall(r"^- `(leyes/[^\n`]+\.md)`", indice, re.M)
    reales = [p.relative_to(RAIZ).as_posix() for p in raiz.rglob("*.md")
              if p.name.lower() != "index.md"]
    if sorted(archivos) != sorted(reales):
        raise ValueError("Los archivos no coinciden con el índice global")
    base = RAIZ / "Guatemala"
    cab = "-- Generado por scripts/generar.py"
    # Lake detecta un cambio de módulo incluso si el único cambio externo fue el TSV.
    # El diccionario se aprueba por separado y el generador solo lee sus bytes.
    huella = hashlib.sha256(leer(RAIZ / "datos/vocabulario.tsv").encode("utf-8")).hexdigest()
    yield base / "Motor" / "Diccionario.lean", "\n".join([
        cab, f"-- SHA-256 del vocabulario normalizado: {huella}",
        "namespace Guatemala.Motor", "",
        r'def vocabulario := (include_str "../../datos/vocabulario.tsv").replace "\r\n" "\n"',
        "", "end Guatemala.Motor", ""])
    leyes = [cab, "namespace Guatemala", "", "inductive Ley where"]
    leyes += ["  | " + variante(m) for m in LEYES.values()]
    leyes += ["  deriving Repr, BEq, DecidableEq, Hashable", "", "end Guatemala", ""]
    yield base / "Instrumentos.lean", "\n".join(leyes)
    cat = [cab] + ["import Guatemala.Textos." + m for m in LEYES.values()]
    cat += ["", "namespace Guatemala", "", "def catalogo : List Entrada := ["]
    entradas, refs, controles = [], [], []
    textos = {}
    for carpeta in carpetas:
        modulo = LEYES[carpeta]
        info = leer(raiz / carpeta / "index.md")
        avisos = [linea.removeprefix("> ") for linea in info.splitlines()
                  if linea.startswith(("> ", "Fuente: copia secundaria"))]
        contenido = convertir(carpeta, modulo, refs, avisos, controles, textos)
        yield base / "Textos" / (modulo + ".lean"), contenido
        titulo = info.splitlines()[0].removeprefix("# ")
        n = contenido.count(" : Articulo :=")
        entradas.append(f"  ⟨.{variante(modulo)}, {cadena(carpeta)}, {cadena(titulo)},\n"
                        f"    {cadena(avisos)}, {n}, {modulo}.documentos⟩")
    cat += [",\n".join(entradas) + "]", "", "end Guatemala", ""]
    yield base / "Catalogo.lean", "\n".join(cat)
    salida = [cab, "import Guatemala.Catalogo", "", "namespace Guatemala", ""]
    grupos = []
    for k in range(0, len(refs), 30):
        grupos.append(f"lote{k}")
        salida += [f"private def lote{k} : List Referencia := [",
                   "  " + ",\n  ".join(refs[k:k+30]) + "]", ""]
    salida += ["def referencias : List Referencia := " + (" ++ ".join(grupos) or "[]"),
               "", "end Guatemala", ""]
    yield base / "Referencias.lean", "\n".join(salida)
    yield from modulos_controles(base, controles, cadena)
    yield from modulos_formalizacion(base, textos, cadena)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="verificar sin escribir")
    args = parser.parse_args()
    modulos = dict(generar())
    for p, contenido in modulos.items():
        if not p.exists() or leer(p) != contenido:
            if args.check:
                raise SystemExit(f"Regenerar {p}")
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(contenido, encoding="utf-8", newline="\n")
    n = sum(t.count(" : Articulo :=") for t in modulos.values())
    print(f"{len(LEYES)} entradas, {n} encabezados, {sum(p.suffix == '.lean' for p in modulos)} módulos")


if __name__ == "__main__":
    main()
