"""Proyecciones parciales del corte sin regla revisada. Nunca se activan por defecto."""

from dataclasses import dataclass
from pathlib import Path
import csv
import re

from controles import cotas
from revision import DIR, clave_derogacion, revision

# Las citas identifican el encabezado del repositorio, no la numeración inferida del OCR.
HISTORIA = {
    "Penal1889": "historico1889",
    "Lavado": "historico67_2001",
    "FinanciamientoTerrorismo": "historico58_2005",
    "ReglamentoContrataciones1992": "historico1056_92",
}


@dataclass(frozen=True)
class Lectura:
    tipo: str
    sujeto: str
    efecto: str
    modo: str = "afirma"
    condicion: str = ""
    excepcion: str = ""
    unidad: str = ""
    inf: int = 0
    sup: int | None = None
    cotejo: str = ""


def bloqueo(motivo, testigo, cotejo=""):
    return Lectura(motivo, "", testigo, cotejo=cotejo)


def excluida(k, t):
    if k in {f"OrganismoLegislativo.art{i}" for i in range(134, 139)}:
        return bloqueo(
            "derogado", t, "PDF p. 44, derogación por Decreto 85-2002 art. 22"
        )
    if k == "ReglamentoPresupuesto.trans93":
        return bloqueo(
            "incompleto", t, "PDF p. 10, texto interrumpido después de se debe"
        )
    if k == "OrganismoJudicial.art165":
        return bloqueo(
            "incompleto", t, "PDF p. 28, solo epígrafe entre los arts. 164 y 167"
        )
    if k == "ReservasTerritoriales.art19":
        return bloqueo(
            "incompleto", t, "TXT, el supuesto queda interrumpido antes del art. 20"
        )
    if k in {"Lavado.art43", "Divisas.art4"} or (
        k.startswith("Penal.") and "inconstitucional" in t.lower()
    ):
        return bloqueo("inconstitucional", t[:150])
    if k == "ActualizacionTributaria.art61":
        return bloqueo("suspendido", t.split(").")[0] + ")")
    if re.match(r"^(?:[^.]{0,44}\. )?\W*(?:suprimido|se suprime)", t, re.I):
        return bloqueo("suprimido", t)
    if (
        k
        in {
            "Comercio.art302",
            "Tributario.art84",
            "IVA.art25",
            "Civil.art2170",
            "Civil.art2175",
        }
        or k.startswith("Penal.")
        and "derogad" in t.lower()
        or re.match(r"^\W*derogad[oa]\b", t, re.I)
    ):
        m = re.search("derogad", t, re.I)
        return bloqueo("derogado", t[max(0, m.start() - 15) : m.start() + 135])


def manual(k):
    if k == "Trabajo.art169":
        return Lectura(
            "mandato",
            "Organismo Ejecutivo",
            "dictar los reglamentos de transporte mediante acuerdos por conducto del Ministerio de Trabajo y Previsión Social",
            "obliga",
            "aplicación del Código a empresas de transporte aéreo o terrestre",
            cotejo="PDF pp. 44-45, continuación en columna izquierda",
        )
    if k == "TransitoCompilado.art105":
        return Lectura(
            "mandato",
            "conductor de bicicleta",
            "circular por el arcén derecho",
            "obliga",
            "arcén transitable y suficiente",
            "vía o parte especialmente destinada",
            cotejo="PDF pp. 63-64, continuación antes del art. 106",
        )
    if k == "TransitoCompilado.art112":
        return Lectura(
            "limite",
            "automóvil ligero sin remolque en autopista urbana",
            "velocidad dentro del máximo general",
            excepcion="límite específico señalizado",
            unidad="kmPorHora",
            sup=90,
            cotejo="PDF p. 66, inciso a y reducción para pesados o remolques",
        )
    if k == "AceptacionCargos.art15":
        return Lectura(
            "limite",
            "publicación del Decreto 10-2019 en el Diario Oficial",
            "transcurrido el plazo inicial de un mes",
            unidad="meses",
            inf=1,
            cotejo="PDF p. 3, lectura del plazo en OCR",
        )
    if k == "Penal1889.art1":
        return Lectura(
            "negacion",
            "acción u omisión",
            "punibilidad",
            "niega",
            excepcion="calificación y pena por ley anterior a su perpetración",
            cotejo="Lectura histórica del primer artículo",
        )
    if k == "Penal1889.art106":
        return Lectura(
            "consecuencia",
            "amnistía",
            "extinción completa de la pena y todos sus efectos",
            cotejo="Lectura histórica de la amnistía",
        )


# Las cláusulas se conservan en su idioma y grafía de origen. Una condición
# residual forma parte del átomo literal y debe cotejarse antes de simular.
NOTA = re.compile(
    r"(?:\*\[Artículo incorporado|<nowiki>|\* ?(?:Reformado|Adicionado|Derogado) por|REM[IÍ]TASE AL|PASE AL ORGANISMO|EMITIDO EN EL PALACIO|Queda rigurosamente prohibida, sin la autorización)",
    re.I,
)
INCISO = re.compile(
    r"(?:^| )(?:(?:[a-z]|\d{1,2})\)|\d{1,2}[º°ª]?[.]\-?|[a-z]\.|[•●]) +"
)
PRE = re.compile(
    r"^(Si |Cuando |En caso de |Siempre que |Una vez |Para que |Al |En los casos |De no |Salvo |A falta de |Quien |El que |Los que |Quienes )",
    re.I,
)
EXCEP = re.compile(
    r"[, ]+((?:salvo|excepto|a menos que|a excepción de|exceptuando|a no ser que)\b.+)$",
    re.I,
)
MODAL = re.compile(
    r"\b(?:(?P<prohibe>no (?:se )?(?:podrán?|pueden?|deberán?|deben?)|(?:queda|está|es|será) prohibid[oa]|se proh[íi]be[n]?)|(?P<derecho>(?:tienen?|tendrán?) derecho (?:a|al))|(?P<obliga>deberán?|deben?|tendrán? que|(?:está|están|estará|estarán|queda|quedan) obligad[oa]s? a)|(?P<permite>podrán?|pueden?)|(?P<requiere>se requiere[n]?|es requisito|es necesario|requiere[n]?))\b",
    re.I,
)
VERBO = re.compile(
    r"\b(?:es|son|serán?|están?|constituye[n]?|comprende[n]?|incluye[n]?|tienen?|gozan?|queda[n]?|corresponde[n]?|consiste[n]?|se (?:entiende[n]?|considera[n]?|denomina[n]?|declara[n]?|crea[n]?|establece[n]?|integra[n]?|clasifica[n]?|rige[n]?|aplica[n]?|regula[n]?|compone[n]?)|[a-záéíóúñü]{3,}(?:ará|erá|irá)n?)\b",
    re.I,
)
PENA = re.compile(
    r"\b(?:ser[áa]n? (?:castigad[oa]s?|penad[oa]s?|sancionad[oa]s?)|incurrir[áa]n? en|sufrir[áa]n?|se (?:castigar[áa]n?|impondrá[n]?|aplicará[n]?|penará[n]?))\b",
    re.I,
)
EDITOR = re.compile(
    r"^(?:nota\b|reformado por|ver art[ií]culo|según expediente|decreto n[uú]mero|dado en |comun[ií]quese|fuente:|congreso de la república|página \d)",
    re.I,
)


def limpiar(x):
    return x.strip(' \t,;:.-*¡!"“”')


def enunciados(t):
    for parrafo in t.split("\n"):
        p = " ".join(parrafo.split()).strip()
        if not p or EDITOR.match(p) or NOTA.match(p):
            continue
        p = NOTA.split(p, 1)[0].strip()
        for f in re.split(r"(?<=[a-záéíóúñ)\d]\.) +(?=[A-ZÁÉÍÓÚÑ(])", p):
            f = limpiar(f)
            if (
                len(f) >= 18
                and not EDITOR.match(f)
                and not re.search(
                    r"derogad[oa] por|inconstitucional|[©]|INFILE|lexifina/|decreto del congreso número",
                    f,
                    re.I,
                )
            ):
                yield f


def separar(f):
    e = EXCEP.search(f)
    exc = e[1] if e else ""
    if e:
        f = f[: e.start()]
    pre = ""
    if PRE.match(f) and ", " in f:
        a, b = f.split(", ", 1)
        if (
            len(a) > 6
            and len(b) > 12
            and not re.match(
                r"^(?:y|o|que|e|de|en|por|a|con|para|ni|sean?|cuando|según|si|salvo|excepto)\b",
                b,
                re.I,
            )
        ):
            if a.lower().startswith("salvo ") and not exc:
                exc = a
            else:
                pre = a
            f = b
    return pre, f, exc


def limite(f):
    if re.search(
        r"no (?:será |se )?aplic|no se impondr|no exced|excepto|salvo|a excepción|no podrá ser inferior",
        f,
        re.I,
    ):
        return
    for c in cotas(f):
        if len(f) < len(c["operador"]) + 12 or len(f) > 540:
            continue
        return Lectura(
            "limite",
            f,
            c["operador"],
            unidad=c["unidad"],
            inf=c["minimo"],
            sup=c["maximo"],
        )


def sancion(f):
    for m in PENA.finditer(f):
        a, b = limpiar(f[: m.start()]), limpiar(f[m.start() :])
        if "aplicar" in m[0].lower() and not re.search(
            "pena|multa|prisión|arresto", b, re.I
        ):
            continue
        if len(b) < 12 or re.search(r"\b(?:no|ni|que|y|o|cuando)$", a, re.I):
            continue
        if len(a) > 9 and not a.lower().startswith(
            ("en igual", "con la", "con las", "en la pena", "con igual")
        ):
            return Lectura("sancion", a, b)
        r = re.search(
            r"(?:, |: | )((?:el que|los que|quien|quienes|al que|a los que|[1I] ?[oº°9Q?]?.?[-. ]+)[^:]{12,})$",
            f,
            re.I,
        )
        if r and r.start() > 16:
            return Lectura("sancion", r[1], f[: r.start()])


def modal(f):
    pre, cuerpo, exc = separar(f)
    m = MODAL.search(cuerpo)
    if not m:
        return
    a, b = limpiar(cuerpo[: m.start()]), limpiar(cuerpo[m.end() :])
    if a.lower() == "se" and pre:
        a = ""
    if (
        len(a) < 3
        and not pre
        or len(b) < 6
        or re.search(
            r"\b(?:no|ni|ningún|ninguna|nadie|nunca|tampoco|que|si|y|o|para|sin|cuando|sólo|únicamente|solo)\b",
            a,
            re.I,
        )
        or re.match(r"^(?:no |ni |ser que |que |y |o |,)", b, re.I)
        or (PRE.match(cuerpo) and not pre)
    ):
        return
    if m.lastgroup == "permite" and re.match(
        r"^(?:ser|haber|existir|entenderse|considerarse|resultar|constituir|llegar|ocurrir)\b",
        b,
        re.I,
    ):
        return
    if not pre and (
        cola := re.search(
            r",? ((?:si|siempre que|cuando|en caso de|a condición de) .{9,})$", b, re.I
        )
    ):
        pre, b = cola[1], b[: cola.start()]
    if len(b) >= 6:
        return Lectura("mandato", a or pre, b, m.lastgroup, pre if a else "", exc)


def supuesto(f):
    pre, cuerpo, exc = separar(f)
    if (
        pre
        and len(pre) > 9
        and (VERBO.search(cuerpo) or MODAL.search(cuerpo) or PENA.search(cuerpo))
    ):
        return Lectura("consecuencia", pre, cuerpo, excepcion=exc)
    m = re.search(r",? ((?:siempre que|cuando|si|en caso de) .{12,})$", cuerpo, re.I)
    if (
        m
        and "cuando menos" not in m[1].lower()
        and m.start() > 20
        and VERBO.search(cuerpo[: m.start()])
    ):
        return Lectura("consecuencia", m[1], cuerpo[: m.start()], excepcion=exc)


def predicado(f):
    for m in VERBO.finditer(f):
        a, b = limpiar(f[: m.start()]), limpiar(f[m.start() :])
        if (
            len(a) < 5
            or len(b) < 10
            or re.search(
                r"\b(?:que|para|de|el|los|las|la|y|o|se|del|cuyo|cuando|como|por|en|a|según|no|si|al|su|sus)$",
                a,
                re.I,
            )
        ):
            continue
        if a.lower().startswith(
            (
                "cuando ",
                "si ",
                "salvo ",
                "a menos ",
                "en caso de ",
                "excepto ",
                "siempre que ",
            )
        ):
            continue
        if re.search(
            r"\b(?:que|cuando|si|para que|siempre que|siempre y cuando)\b", a, re.I
        ):
            continue
        return Lectura("predicacion", a, b)


def enumerar(t):
    # Abarca encabezados seguidos por una lista en el párrafo siguiente.
    for m in re.finditer(
        r"(?:^|[.:;] )(?P<cab>[^.:;]{10,900})(?:[:·] |\. (?=[a-z]\)))", t
    ):
        a = limpiar(m["cab"])
        b = t[m.end() :]
        if not re.search(
            r"\b(?:son|los siguientes|las siguientes|siguiente[s]?|atribuciones|funciones|integrada|integrado|corresponde|deben|consiste|clasifican|contendr[áa]|deberán?|podrán?|indican|requisitos|obligaciones|actividades|objetivos|cumplir|facultades|causas|incluye[n]?|mencionan|comprende[n]?|derechos|principios|casos|establecen|deberes|integrar[áa]n?|establece|requerirá|contener|presentar|efectos)\b",
            a,
            re.I,
        ) or re.search(
            r"as[ií]$|art[íi]culo [0-9]+$|se reforma|se adiciona|decreto n[uú]mero|INFILE",
            a,
            re.I,
        ):
            continue
        b = INCISO.sub("", b, count=1) if INCISO.match(b) else b
        b = re.split(
            r"; | \b(?:[b-zB-Z]\)|[b-z]\.|[2-9][º°.]+|[2-9]\)) |[.]\s+(?=[A-ZÁÉÓÚÍ])",
            b,
            1,
        )[0]
        if (
            12 <= len(b) <= 440
            and not re.search(
                "derogad|suprimid|inconstitucion|[{}]|^\\d+ En |^art[íi]culo |INFILE",
                b,
                re.I,
            )
            and len(a) >= 10
            and len(limpiar(b)) > 8
            and not COLA.search(limpiar(b))
        ):
            return Lectura("enumeracion", a, limpiar(b))


def relacion(f):
    # Conservar la cópula y el signo de negación juntos. En estos casos
    # no se deduce un permiso a partir del verbo poder.
    for m in re.finditer(
        r"\b(?:(?:no |también )?(?:se |le |les )?(?:será[n]?|sera[n]?|deber[áa]n?|podr[áa]n?|tendr[áa]n?|estará[n]?|puede[n]?|debe[n]?|incurrir[áa]n?|[a-záéíóúñ]{3,}(?:irá|erá|ará|drá|rá))n?|(?:no )?(?:se )?(?:rige[n]?|goza[n]?|obliga[n]?|puede[n]?|debe[n]?|tiene[n]?|está[n]?|proh[íi]be[n]?|ejerce[n]?|establece[n]?|aplica[n]?|extingue[n]?|prescribe[n]?|comprende[n]?|constituye[n]?|faculta[n]?|responde[n]?|señala[n]?|regula[n]?|reconoce[n]?|considera[n]?|es|son))\b",
        f,
        re.I,
    ):
        a, b = limpiar(f[: m.start()]), limpiar(f[m.start() :])
        if (
            len(a) < 6
            or len(b) < 12
            or re.search(
                r"\b(?:ni|que|no|quien|cuando|y|o|si|los|lo|la|del|a|por|para|de|se|al|en|como|cual|N o|del que|siempre)$",
                a,
                re.I,
            )
        ):
            continue
        if (
            re.search(r"^\b(?:El que|Los que|Cuando|Si|Quien|Quienes)\b", a, re.I)
            and len(a) < 17
        ):
            continue
        if re.search("queda as[ií]|ADICIONADO por|REFORMADO por", b, re.I):
            continue
        e = EXCEP.search(b)
        if e and e.start() > 10:
            return Lectura("predicacion", a, b[: e.start()], excepcion=e[1])
        return Lectura("predicacion", a, b)


def pospuesta(f):
    if re.match(
        r"^(?:[Nn]o |[Ss]e |[Ee]st[áa] |[Qq]ueda |[Ss]er[áa] |[Dd]eber[áa] )", f
    ):
        m = re.search(
            r"\b(?:en caso de|a los que|cuando|siempre que|el que|a quien|para los|por parte de|a las personas|por el|por la) .{12,}$",
            f,
            re.I,
        )
        if m and m.start() > 16:
            return Lectura("consecuencia", m[0], limpiar(f[: m.start()]))


COLA = re.compile(
    r"\b(?:la|las|los|el|con|de|se|que|un|en|a|y|o|como|por|del|para|podrá|deberá|sin|su|será|serán|al|si)$",
    re.I,
)


def proponer(k, texto):
    bruto = texto.split("\n", 1)[1]
    t = " ".join(bruto.split())
    if x := excluida(k, t) or manual(k):
        return x
    if not k.startswith("Penal1889.") and (r := enumerar(t)):
        # En las listas de funciones el pronombre «ello» remite al ministerio
        # del epígrafe. Conservar el nombre y la grafía de la copia.
        if k.startswith("OrganismoEjecutivo.") and t.lstrip("*").startswith(
            "MINISTERIO DE "
        ):
            return Lectura("enumeracion", limpiar(t.split(".", 1)[0]), r.efecto)
        return r
    frases = [
        f
        for f in dict.fromkeys([*enunciados(bruto), *enunciados(t)])
        if not re.search(
            r"queda as[ií]|[{}]|es reformado|en art[íi]culo \d+ constitucional|fecha de publicación del decreto|incorporado desde",
            f,
            re.I,
        )
    ]
    for fn in (limite, sancion, modal, supuesto, predicado, relacion, pospuesta):
        for f in frases:
            if len(f) > 920:
                continue
            if (r := fn(f)) and not COLA.search(r.efecto) and not COLA.search(r.sujeto):
                return r


def leer_tabla(ruta, clave):
    with ruta.open(encoding="utf8", newline="") as archivo:
        filas = {}
        for fila in csv.DictReader(archivo, delimiter="\t", quoting=csv.QUOTE_NONE):
            k = fila[clave]
            if k in filas or None in fila or None in fila.values():
                raise ValueError(f"Fila ambigua en {ruta}: {k}")
            filas[k] = fila
        return filas


def preparar(base, textos):
    # Reconstruir también las lecturas originales para comparar las sustituciones.
    tabla = leer_tabla(base.parent / "datos/articulos.tsv", "origen")
    iniciales = leer_tabla(DIR / "corte_revision.tsv", "origen")
    if tabla.keys() != textos.keys():
        raise ValueError(
            "Actualizar el inventario de encabezados con Audit.lean --exportar"
        )
    seleccion = leer_tabla(Path(__file__).with_name("lecturas.tsv"), "cita")
    for ruta, fila in tabla.items():
        if int(fila["reglas"]) and ruta not in iniciales:
            continue
        k, texto = textos[ruta]
        if fila["encabezado"].strip() != texto.splitlines()[0][7:].strip():
            raise ValueError(f"Cambió el encabezado de {k}")
        if k in seleccion:
            if excluida(k, " ".join(texto.split("\n", 1)[1].split())):
                raise ValueError(f"Lectura manual sobre un bloqueo en {k}")
            r = seleccion.pop(k)
            x = Lectura(
                "manual",
                r["sujeto"],
                r["efecto"],
                r["modo"],
                r["condicion"],
                r["excepcion"],
                cotejo=r["cotejo"],
            )
        else:
            x = proponer(k, texto)
        if not x or not x.efecto or (not x.sujeto and x.tipo not in BLOQUEOS):
            raise ValueError(f"Falta revisar {k} en {ruta}")
        if x.sujeto and x.sujeto in (x.condicion, x.excepcion, x.efecto):
            raise ValueError(f"Premisa redundante en {k}")
        if x.sup is not None and x.sup < x.inf:
            raise ValueError(f"Intervalo invertido en {k}")
        yield k, x
    if seleccion:
        raise ValueError(f"Selecciones sin usar: {list(seleccion)}")


BLOQUEOS = {"derogado", "suprimido", "inconstitucional", "suspendido", "incompleto"}


def modulos_formalizacion(base, textos, cadena):
    carpeta = base / "Formalizacion"
    cab = "-- Generado por scripts/generar.py"
    nombres, filas = [], []
    propuestas = dict(preparar(base, textos))
    incorporadas, archivos = revision(base, textos, propuestas, cadena)
    yield from archivos
    for k, x in propuestas.items():
        if k in incorporadas:
            continue
        historia = HISTORIA.get(k.split(".")[0], "") or clave_derogacion(k)
        sup = "none" if x.sup is None else f"some {x.sup}"
        campos = [
            k,
            cadena(k),
            "." + x.tipo,
            cadena(x.sujeto),
            cadena(x.condicion),
            cadena(x.excepcion),
            "." + x.modo,
            cadena(x.efecto),
            cadena(x.unidad),
            str(x.inf),
            sup,
            cadena(historia),
            cadena(x.cotejo),
        ]
        filas.append("⟨" + ", ".join(campos) + "⟩")
    for i in range(0, len(filas), 200):
        nombre = f"Bloque{i // 200:02d}"
        nombres.append(nombre)
        salida = [
            cab,
            "import Guatemala.Formalizacion.Modelo",
            "import Guatemala.Catalogo",
            "",
            "namespace Guatemala.Formalizacion",
            "",
        ]
        partes = []
        for j in range(i, min(i + 200, len(filas)), 20):
            partes.append(f"parte{j}")
            salida += [
                f"private def parte{j} : List Ficha := [",
                "  " + ",\n  ".join(filas[j : j + 20]) + "]",
                "",
            ]
        salida += [
            f"def fichas{nombre} : List Ficha := " + " ++ ".join(partes),
            "",
            "end Guatemala.Formalizacion",
            "",
        ]
        yield carpeta / "Datos" / f"{nombre}.lean", "\n".join(salida)
    salida = [cab] + [f"import Guatemala.Formalizacion.Datos.{n}" for n in nombres]
    salida += [
        "",
        "namespace Guatemala.Formalizacion",
        "",
        "def fichas : List Ficha := " + " ++ ".join("fichas" + n for n in nombres),
        "",
        "end Guatemala.Formalizacion",
        "",
    ]
    yield carpeta / "Datos.lean", "\n".join(salida)
