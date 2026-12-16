"""Compila cláusulas literales reproducibles. El resultado siempre requiere cotejo."""
import re
from dataclasses import dataclass
from collections import defaultdict

EXCLUIR = {"Electoral", "Pensamiento", "Constitucion", "Amparo", "Orden", "Armas",
           "Penal1889", "ReglamentoContrataciones1992", "Lavado", "FinanciamientoTerrorismo"}
MARCAS = re.compile(r"derogad|inconstitucional|suprimid|sin vigencia|no vigente|suspendid[ao] provisionalmente|�", re.I)
EDITORIAL = re.compile(r"^\s*(?:[*>#]|fuente:|nota:|reformado por|adicionado por|ver art[ií]culo|decreto n[uú]mero)", re.I)
CORTE = re.compile(r"[^.;:!?\n]+(?=[.;:!?\n]|$)")
# Separar negaciones y restricciones antes de reconocer la modalidad positiva.
MODOS = {
    "prohibe": r"no (?:se )?(?:podrán?|pueden?|deberán?|deben?)|(?:queda|está) prohibid[oa]|se proh[íi]be[n]?",
    "obliga": r"deberán?|deben?|tendrán? que|(?:está|están|estará|estarán|queda|quedan) obligad[oa]s? a",
    "derecho": r"(?:tienen?|tendrán?) derecho a(?:l)?",
    "permite": r"podrán?|pueden?",
}
MODAL = re.compile(r"\b(?:" + "|".join(f"(?P<{k}>{v})" for k,v in MODOS.items()) + r")\b", re.I)
GUARDA = re.compile(r"^(?:si |cuando |siempre que |en caso de |en los casos (?:en )?que |una vez que )", re.I)
SALVO = re.compile(r"(?:,\s*| )((?:salvo|excepto|a menos que|a no ser que|a excepción de|a menos de)\b.+)$", re.I)
LIMITA = re.compile(r"\b(?:no|ni|ning[uú]n[oa]?|nadie|nada|solo|sólo|solamente|únicamente|exclusivamente|tampoco|nunca|jamás|excepto|salvo|sin que|apenas|bajo ningún concepto)\b", re.I)
INFINITIVO = re.compile(r"^[a-záéíóúüñ]+(?:ar|er|ir)(?:(?:se|le|les|lo|la|los|las|nos)){0,2}\b", re.I)
# Una referencia explícita antes de una coma y una consecuencia posterior.
CONDICION = re.compile(r"^((?:Si|Cuando|Siempre que|En caso de|Una vez que|Quien|El que|Los que|Quienes) [^,]{8,240}), (.{10,340})$",re.I)
EFECTO = re.compile(r"\b(?:serán?|quedará[n]?|se (?:tendrá|considerará|entenderá|presumirá|aplicará|hará|ordenará|procederá|declarará|impondrá)|[a-záéíóúñ]{3,}(?:ará|erá|irá)n?)\b", re.I)

UNIDADES = "cero uno dos tres cuatro cinco seis siete ocho nueve diez once doce trece catorce quince dieciséis diecisiete dieciocho diecinueve veinte veintiuno veintidós veintitrés veinticuatro veinticinco veintiséis veintisiete veintiocho veintinueve".split()
NUM = {k:n for n,k in enumerate(UNIDADES)}
NUM.update(un=1, una=1, veintiún=21, cien=100, doscientos=200,
           trescientos=300, quinientos=500, mil=1000)
NUM["ciento ochenta"] = 180
for n, d in enumerate("treinta cuarenta cincuenta sesenta setenta ochenta noventa".split(), 3):
    NUM[d] = 10*n
    for i in range(1,10):
        NUM[d+" y "+UNIDADES[i]] = 10*n+i
N = r"(?:[1-9]\d{0,4}|" + "|".join(sorted(NUM, key=len, reverse=True)) + r")"
U = r"(?:horas?|días?(?: hábiles| hábil| calendario| naturales| corridos)?|mes(?:es)?|años?)"
RANGO = re.compile(rf"\b(?P<base>prisión|arresto|inhabilitación(?: especial| absoluta)?) (?:de |por )?(?P<a>{N})(?: (?P<u>{U}))? (?:a|hasta) (?P<b>{N}) (?P<v>{U})\b",re.I)
PLAZO = re.compile(rf"\b(?P<pref>dentro de (?:los |las |un plazo (?:máximo )?de |el plazo de )?|en (?:un |el )?(?:plazo|término) (?:máximo )?de |plazo (?:no mayor|no menor) (?:de |a )|(?:plazo|término) (?:máximo|mínimo) de |(?:por lo menos|como mínimo|a más tardar en|hasta por|por un máximo de|por un mínimo de) )(?P<n>{N})(?: \((?P<c>\d+)\))? (?P<u>{U})\b", re.I)
SUFIJO = re.compile(r"^(?:bis|ter|qu[aá]ter)\b", re.I)


@dataclass(frozen=True)
class Control:
    modulo: str
    ident: str
    linea: int
    texto: str
    tipo: str
    previo: str = ""
    sujeto: str = ""
    operador: str = ""
    objeto: str = ""
    salvo: str = ""
    unidad: str = ""
    minimo: int = 0
    maximo: int | None = None


def num(s):
    return int(s) if s.isdigit() else NUM[s.lower()]


def unidad(s):
    s=s.lower()
    if s.startswith("día"):
        return "diasHabiles" if "hábi" in s else ("diasCalendario" if " " in s else "dias")
    return "horas" if s.startswith("hora") else ("meses" if s.startswith("mes") else "anios")


def cotas(texto):
    for m in RANGO.finditer(texto):
        a,b = num(m["a"]),num(m["b"])
        u,v = unidad(m["u"] or m["v"]),unidad(m["v"])
        if u in ("meses","anios") and v in ("meses","anios"):
            a,b,u,v = a*(12 if u=="anios" else 1), b*(12 if v=="anios" else 1), "meses","meses"
        if 0 < a <= b and u == v:
            yield dict(operador=m[0], objeto=m["base"], unidad=u, minimo=a, maximo=b)
    for m in PLAZO.finditer(texto):
        n = num(m["n"])
        if n <= 0 or (m["c"] and n != int(m["c"])):
            continue
        if re.search(r"\b(?:no|más|menos|mayor|menor|excederá de)\s+$", texto[:m.start()], re.I):
            continue
        if re.match(r" (?:y |o |a \d+|más|menos)",texto[m.end():],re.I):
            continue
        minimo = re.search("mínimo|menor|por lo menos", m["pref"], re.I)
        yield dict(operador=m[0], objeto="plazo", unidad=unidad(m["u"]),
                   minimo=n if minimo else 0, maximo=None if minimo else n)


def clausula(frase):
    # Se retienen las condiciones literales, nunca se toma su ausencia por probada.
    cuerpo, salvo = frase, ""
    if ex := SALVO.search(cuerpo):
        cuerpo,salvo = cuerpo[:ex.start()],ex[1]
    previo = ""
    if cond := CONDICION.fullmatch(cuerpo):
        previo,cuerpo = cond.groups()
    if previo and re.match(r"^(?:y|o|e|de|que|cuando|si|excepto|salvo|para|por|ni)\b",cuerpo,re.I):
        return
    if GUARDA.match(cuerpo):
        return
    ops = list(MODAL.finditer(cuerpo))
    if not ops and previo and EFECTO.search(cuerpo.split(",")[0]):
        return dict(tipo="consecuencia",previo=previo,objeto=cuerpo,salvo=salvo)
    if len(ops)!=1:
        return
    op = ops[0]
    sujeto = cuerpo[:op.start()].strip()
    accion = cuerpo[op.end():].strip()
    if not 5 <= len(accion) <= 360 or len(sujeto)>200 or LIMITA.search(sujeto):
        return
    if re.search(r"\b(?:que|quienes|porque|para|por|si|cuando|donde|pues|ni|el cual|la cual|a quien|aunque)\b",sujeto,re.I):
        return
    if re.match(r"^(?:no |ni |sólo |solo |únicamente |ser que |entenderse que no |que |y |o |,)",accion,re.I):
        return
    if re.search(r"\b(?:excepto|salvo|a menos que|a no ser que|únicamente|exclusivamente|sólo|sino)\b",accion,re.I):
        return
    if op[0].lower().endswith(("podrá","podrán","puede","pueden","debe","deben","deberá","deberán")):
        if not INFINITIVO.match(accion):
            return
    if not sujeto and not previo and op.lastgroup not in ("prohibe","obliga"):
        return
    if op.lastgroup == "permite" and re.match(r"^(ser|haber|existir|entenderse|considerarse|resultar|consistir|parecer|significar|suponer|afectar|ocurrir|llegar)\b",accion,re.I):
        return
    if not previo and (cola := re.search(r",? ((?:si|siempre que|cuando|en caso de|a condición de) .{9,})$",accion,re.I)):
        previo,accion=cola[1],accion[:cola.start()]
    if len(accion)<4:
        return
    return dict(tipo=op.lastgroup,previo=previo,sujeto=sujeto,operador=op[0],objeto=accion,salvo=salvo)


def extraer(modulo,ident,texto,linea):
    if modulo in EXCLUIR or MARCAS.search(texto) or "Aparicion" in ident:
        return
    if modulo=="Mineria" and ident in {"art19","art20","art21","art24","art27","art75","art81","art86"}:
        return
    if modulo=="DelincuenciaOrganizada" and ident=="art82":
        return
    vistos = set()
    for i,l in enumerate(texto.splitlines()[1:],linea+1):
        if not l.strip() or EDITORIAL.match(l) or SUFIJO.match(l):
            continue
        for parte in CORTE.finditer(l):
            f = parte[0].strip()
            if len(f)<12 or len(f)>600 or any(c in f for c in "_*[]«»“”") or f in vistos:
                continue
            if parte.end()<len(l) and l[parte.end()]==":":
                continue
            if parte.start() and l[parte.start()-1] in ":;":
                continue
            if re.search(r"\b(?:decreto número|reformado|reforma el|adic[ií]onase|modif[ií]case|según expediente|decreto no)\b",f,re.I):
                continue
            vistos.add(f)
            for cota in cotas(f):
                yield Control(modulo,ident,i,f,"cota",**cota)
            if datos := clausula(f):
                yield Control(modulo,ident,i,f,**datos)


def modulos_controles(base, controles, cadena):
    """Particiones por cita, para limitar el costo de elaboración e invalidación."""
    from zlib import crc32
    cab = "-- Generado por scripts/generar.py. Lecturas candidatas de la copia."
    lotes = defaultdict(list)
    for c in controles:
        nombre = f"{c.modulo}.{c.ident}"
        if c.tipo == "cota":
            maximo = "none" if c.maximo is None else f"(some {c.maximo})"
            dato = f".rango .{c.unidad} {c.minimo} {maximo}"
        else:
            dato = f".clausula .{c.tipo} {cadena(c.previo)} {cadena(c.sujeto)} {cadena(c.salvo)}"
        lotes[crc32(nombre.encode()) % 16].append(
            f"⟨{nombre}, {c.linea}, {cadena(c.texto)}, {cadena(c.operador)}, {cadena(c.objeto)}, {dato}⟩")
    imports,grupos = [],[]
    for i in range(16):
        nombre = f"Bloque{i:02}"
        imports.append(f"import Guatemala.Logica.Datos.{nombre}")
        grupos.append(f"{nombre}.controles")
        ns = "Guatemala.Logica." + nombre
        lineas = [cab,"import Guatemala.Logica.Modelo","import Guatemala.Catalogo","",f"namespace {ns}",""]
        partes = []
        for j in range(0,len(lotes[i]),20):
            partes.append(f"grupo{j}")
            lineas += [f"private def grupo{j} : List Control := [",
                       "  " + ",\n  ".join(lotes[i][j:j+20]) + "]",""]
        lineas += ["def controles : List Control := " + (" ++ ".join(partes) or "[]"),"",f"end {ns}",""]
        yield base / "Logica" / "Datos" / (nombre+".lean"), "\n".join(lineas)
    yield base / "Logica" / "Datos.lean", "\n".join([cab]+imports+[
        "", "namespace Guatemala.Logica", "", "def controles : List Control := " + " ++ ".join(grupos),
        "", "end Guatemala.Logica", ""])
