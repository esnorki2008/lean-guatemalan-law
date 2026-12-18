"""Decisiones documentales explícitas y detección de lagunas en las propuestas.

Las señales automáticas solo priorizan la revisión. Nunca autorizan una regla.
"""

from collections import defaultdict
import csv
from hashlib import sha256
from pathlib import Path
import re

DIR = Path(__file__).resolve().parent


def filas(nombre):
    with (DIR / nombre).open(encoding="utf8", newline="") as archivo:
        for fila in csv.DictReader(archivo, delimiter="\t", quoting=csv.QUOTE_NONE):
            if None in fila or not all(v and v == v.strip() for v in fila.values()):
                raise ValueError(f"Fila incompleta en {nombre}: {fila}")
            yield fila


def premisa(s):
    m = re.fullmatch(r"([a-zA-Z]\w*)(?:(<=|>=)([0-9]+)|=(\d+)\.\.(\d+))", s)
    if m:
        if m[2]:
            return ("maximo" if m[2] == "<=" else "minimo", m[1], int(m[3]))
        if int(m[4]) > int(m[5]):
            raise ValueError(s)
        return ("intervalo", m[1], int(m[4]), int(m[5]))
    if not re.fullmatch(r"[!@]?[a-zA-Z]\w*", s):
        raise ValueError(f"Premisa no reconocida {s}")
    if s.startswith("@"):
        return ("lectura", s[1:])
    return ("negativo", s[1:]) if s.startswith("!") else ("hecho", s)


def incisos(t):
    # Solo para listas identificadas una a una. No dividir en puntos internos.
    t = t.replace("ﬁ", "fi").replace("ﬂ", "fl").replace("\xad ", "")
    ms = list(re.finditer(r"(?<!\S)([a-z]|[1-9]\d?)\)(?=\s|\w)", t))
    if len(ms) < 2 or ms[0][1] not in ("1", "a"):
        raise ValueError("Lista sin inicio")
    for i, m in enumerate(ms):
        if m[1] != (str(i + 1) if ms[0][1] == "1" else chr(97 + i)):
            raise ValueError(f"Secuencia de incisos interrumpida en {m[1]}")
        fin = ms[i + 1].start() if i + 1 < len(ms) else len(t)
        miembro = t[m.end() : fin].strip()
        if not miembro or re.search(
            r"\b(?:por|a|de|en|al|para|la|del|que|el|literal)$", miembro
        ):
            raise ValueError(f"Inciso incompleto {miembro}")
        yield m[1], miembro


def decisiones(cuerpos):
    reglas = defaultdict(list)
    motivos = defaultdict(list)
    for r in filas("reglas_revisadas.tsv"):
        k = r["cita"]
        cs = tuple(premisa(s) for s in r["condiciones"].split(";"))
        if len(set(x[1] for x in cs)) != len(cs):
            raise ValueError(f"Premisas incompatibles o duplicadas en {k}")
        regla = (cs, r["modo"], r["objeto"])
        if regla in reglas[k]:
            raise ValueError(f"Regla duplicada en {k}")
        reglas[k].append(regla)
        if r["fundamento"] not in motivos[k]:
            motivos[k].append(r["fundamento"])
    for r in filas("listas_revisadas.tsv"):
        k = r["cita"]
        if k in reglas:
            raise ValueError(f"Lista duplicada en {k}")
        for letra, literal in incisos(cuerpos[k]):
            # Conclusión de pertenencia, sin inferir cumplimiento o exigibilidad.
            objeto = f"{r['supuesto']} incluye {letra}) {literal}"
            reglas[k].append(((premisa(r["supuesto"]),), "afirma", objeto))
        motivos[k].append("Enumeración documental. " + r["fundamento"])
    return reglas, motivos


PATRONES = {
    "posible cambio normativo": r"\b(?:inconstitucional\w*|derogad[oa]s?|suprimid[oa]|suspendid[oa]|reformad[oa]|adicionad[oa])\b",
    "salvedad": r"\b(?:salvo|a excepción de|excepto|a menos que|sin perjuicio|no obstante|exceptúan?|únicamente|en su caso|siempre y cuando)\b",
    "remisión": r"\b(?:art[ií]culos? [0-9]+(?: bis)?|incisos? [a-z]\)|artículo anterior|párrafo anterior|capítulo anterior|decreto (?:número )?\d+-\d+)\b",
    "condición": r"\b(?:si|cuando|en caso de|a condición de|siempre que|a falta de|previa|previo|de no|mientras)\b",
    "magnitud": r"\b(?:horas?|días?|meses|años?|plazos?|por ciento|quetzales|kilómetros|mínimo|máximo)\b",
    "modalidad": r"\b(?:deberán?|deben?|podrán?|pueden?|se prohíbe|tendrán? derecho|queda prohibid[ao]|no se permite|están? obligad[oa]s?)\b",
    "negación": r"\b(?:no|nunca|tampoco|ningún|ninguna|nadie)\b",
}
PATRONES = {k: re.compile(p, re.I) for k, p in PATRONES.items()}


def contraste(x, t):
    """Testigos de diferencias entre una lectura inicial y su fuente.

    La falta de una cadena literal no prueba la omisión de su significado.
    Conservar la propuesta permite cotejar también las que ya fueron sustituidas.
    """
    resto = t
    for parte in sorted(
        (x.sujeto, x.condicion, x.excepcion, x.efecto), key=len, reverse=True
    ):
        if parte:
            resto = resto.replace(parte, " " * len(parte), 1)
    resultados = []
    for atributo, etiqueta in [
        ("salvedad", "salvedad fuera de la lectura literal"),
        ("condición", "condición fuera de la lectura literal"),
        ("negación", "negación fuera de la lectura literal"),
        ("remisión", "remisión fuera de la lectura literal"),
        ("magnitud", "magnitud fuera de la lectura literal"),
        ("modalidad", "modalidad fuera de la lectura literal"),
    ]:
        if m := PATRONES[atributo].search(resto):
            resultados.append(
                (etiqueta, t[max(0, m.start() - 25) : m.end() + 54].strip())
            )
    if x.modo == "afirma" and (m := PATRONES["modalidad"].search(x.efecto)):
        resultados.append(("modalidad dentro de un objeto afirmativo", m[0]))
    if x.tipo == "enumeracion":
        marcas = re.findall(r"(?<!\S)(?:[a-z]|[1-9]\d?)[).](?=\s|\w)", resto)
        if marcas:
            resultados.append(("otras marcas de inciso", " ".join(marcas[:25])))
    return resultados


def senales(k, x, t):
    """Extraer un testigo por riesgo. Un indicio por sí solo no resuelve el caso."""
    partes = " ".join((x.sujeto, x.condicion, x.excepcion, x.efecto))
    faltan = t
    for parte in sorted(
        (x.sujeto, x.condicion, x.excepcion, x.efecto), key=len, reverse=True
    ):
        if parte:
            faltan = faltan.replace(parte, " ", 1)
    hallazgos = []
    if k.startswith("Penal1889."):
        hallazgos.append(
            ("histórico", "OCR del Código Penal de 1889, comprobar contra 27234.pdf")
        )
    elif k.split(".")[0] in {
        "Lavado",
        "FinanciamientoTerrorismo",
        "ReglamentoContrataciones1992",
    }:
        hallazgos.append(("edición histórica", "conservar la restricción de edición"))
    if re.search(r"[\ufffd¦]|[a-záéíóúñ][!0-9|][a-záéíóúñ]|[a-z]·[a-z]", t, re.I):
        hallazgos.append(("transcripción", "caracteres anómalos dentro del texto"))
    for tipo, p in PATRONES.items():
        if m := p.search(t):
            recorte = t[max(0, m.start() - 25) : m.end() + 54]
            hallazgos.append((tipo, recorte))
    incs = re.findall(r"(?:^|\s)(?:\d{1,2}|[a-z])\)\s*", t)
    if len(incs) > 1:
        hallazgos.append(("lista", f"{len(incs)} marcas de inciso en el cuerpo"))
    if x.tipo == "limite" and x.efecto in x.sujeto:
        hallazgos.append(("cota", "el supuesto reproduce el operador numérico"))
    if x.tipo == "sancion":
        hallazgos.append(
            ("sanción", "separar conducta, imputación, escala y excepciones")
        )
    if x.tipo == "mandato" and not x.condicion and PATRONES["condición"].search(partes):
        hallazgos.append(
            ("premisa", "condición interna sin separar del sujeto o del objeto")
        )
    resto = " ".join(faltan.split()).strip(" *;.,:-")
    if len(resto) > 45:
        hallazgos.append(("texto fuera de los campos", resto[:115]))
    return hallazgos


# Son motivos para retener la hipótesis, nunca dictámenes de vigencia.
RESERVAS = {
    "Comercio.art854": "El cuerpo incorpora el art. 855. El plazo supletorio de seis meses no pertenece al art. 854 sobre el conjunto artístico.",
    "Ninez.trans13": "La frase de cómputo termina en «de esta Asimismo». Cotejar la unión de las cláusulas antes de fijar el inicio de los tres meses.",
    "AutoridadPortuaria.art46": "El objeto de las actuaciones de transferencia aparece como «——.» en la copia. No atribuir los sesenta días a una actuación indeterminada.",
    "Comercio.art798": "El PDF p. 86 deja incompleto el ámbito territorial y confunde leyes con leves. Hace falta otra copia de la cláusula de responsabilidad.",
    "Comercio.art1Aparicion2": "La referencia a tasas reaparece tras disposiciones finales. Identificar el decreto de origen antes de atribuir la regla al Código de Comercio.",
    "ProcesalCivilMercantil.art499": "El PDF p. 128 y el de Zaragoza dicen previsto. La edición de WIPO dice no previsto. La negación invierte el supuesto de supletoriedad.",
    "TransitoCompilado.art48": "El encabezado reúne 48 ter y 48 quárter. Separar la excepción al chaleco de la regla sobre casco antes de evaluar el equipo.",
}
HISTORICAS = {
    "Penal1889": "Código histórico. Art. 488 del Código de 1936. Revisar el OCR con 27234.pdf para estudios históricos.",
    "ReglamentoContrataciones1992": "El art. 83 del AG 122-2016 identifica el AG 1056-92 en su cláusula derogatoria. Conservar el ámbito histórico.",
    "Lavado": "Decreto 15-2026, arts. 119 y 126. Distinguir trámites anteriores y nueva regulación antes de usar el Decreto 67-2001.",
    "FinanciamientoTerrorismo": "Decreto 15-2026, arts. 119 y 126. Distinguir trámites anteriores y nueva regulación antes de usar el Decreto 58-2005.",
}
DEROGACIONES = {
    "historicoRegistroCivil": "Ley del RENAP, Decreto 90-2005, art. 103. La derogación expresa comprende esta disposición del Código Civil.",
    "historicoAduanas2012": "Decreto 14-2013, art. 73. Derogación del libro III y de los arts. 119 a 149 del Decreto 10-2012.",
    "historicoDefensaPenal": "Decreto 129-97, art. 63. Derogación de los arts. 527 a 537 y 540 a 544 del Código Procesal Penal.",
}


def clave_derogacion(k):
    # Respetar sufijos y disposiciones transitorias con numeración independiente.
    if m := re.fullmatch(
        r"(Civil|ActualizacionTributaria|ProcesalPenal)\.art([0-9]+)", k
    ):
        ley, n = m[1], int(m[2])
        if ley == "Civil" and (369 <= n <= 437 or n == 441):
            return "historicoRegistroCivil"
        if ley == "ActualizacionTributaria" and 119 <= n <= 149:
            return "historicoAduanas2012"
        if ley == "ProcesalPenal" and (527 <= n <= 537 or 540 <= n <= 544):
            return "historicoDefensaPenal"
    return ""


RESULTADO = {
    "catálogo": "conservar en simulación",
    "lectura parcial": "conservar en simulación",
    "varias reglas": "reformular",
    "condición": "reformular",
    "atribución": "reformular",
    "modalidad": "reformular",
    "cómputo": "reformular",
    "remisión o edición": "verificar remisión o edición",
    "texto o cita": "cotejar texto o cita",
}


def campos_lectura(x):
    return (
        x.tipo,
        x.sujeto,
        x.condicion,
        x.excepcion,
        x.modo,
        x.efecto,
        x.unidad,
        str(x.inf) if x.unidad else "",
        str(x.sup) if x.sup is not None else "",
        x.cotejo or "extracción automática",
    )


def individuales(propuestas):
    notas = {}
    for fila in filas("revision_individual.tsv"):
        k = fila["cita"]
        if k in notas or k not in propuestas or fila["criterio"] not in RESULTADO:
            raise ValueError(f"Revisar cita o criterio de revisión individual de {k}")
        x = propuestas[k]
        huella = sha256("\t".join(campos_lectura(x)).encode()).hexdigest()
        if x.tipo != fila["tipo"] or huella != fila["sha256_lectura"]:
            raise ValueError(f"Cambió la hipótesis de {k}, repetir su revisión")
        notas[k] = fila
    return notas


def informe_individual(raiz, ubicaciones, notas):
    grupos = defaultdict(list)
    for k, nota in notas.items():
        origen = ubicaciones[k]
        grupos[origen.split("/")[1]].append((origen, k, nota))
    lineas = [
        "# Revisión individual de propuestas en simulación",
        "",
        f"El informe reúne {len(notas):,} fichas de {len(grupos)} instrumentos. "
        "Los enlaces abren el encabezado de la copia. Las notas identifican un aspecto "
        "de cada propuesta y no acreditan cobertura completa ni vigencia.",
        "",
        "La [tabla de revisión](datos/revision.tsv) muestra la hipótesis, los fragmentos y los indicios. "
        "Consulta los [criterios y cotejos externos](REVISION.md) para interpretar los resultados.",
        "",
        "| Recomendación | Fichas |",
        "|---|---:|",
    ]
    for estado in dict.fromkeys(RESULTADO.values()):
        total = sum(RESULTADO[f["criterio"]] == estado for f in notas.values())
        lineas.append(f"| {estado.capitalize()} | {total:,} |")
    for slug, items in grupos.items():
        ruta = f"leyes/{slug}/index.md"
        titulo = (raiz / ruta).read_text("utf8").splitlines()[0].removeprefix("# ")
        lineas.extend(
            [
                "",
                f"## [{titulo}]({ruta})",
                "",
                "| Cita de la copia | Recomendación | Criterio | Observación |",
                "|---|---|---|---|",
            ]
        )
        for origen, k, nota in items:
            categoria = nota["criterio"]
            cita = (
                k.split(".")[1]
                .replace("art", "Art. ")
                .replace("trans", "Trans. ")
                .replace("Aparicion", " · aparición ")
            )
            texto = nota["alcance"].replace("|", "&#124;")
            lineas.append(
                f"| [{cita}]({origen}) | {RESULTADO[categoria].capitalize()} | {categoria} | {texto} |"
            )
    return "\n".join(lineas) + "\n"


def dictamen(k, motivos, notas):
    clave = clave_derogacion(k)
    if k in motivos and (k in RESERVAS or k.split(".")[0] in HISTORICAS or clave):
        raise ValueError(f"Incorporación incompatible con la reserva de {k}")
    if clave:
        return "solo histórica", DEROGACIONES[clave]
    if k in motivos:
        return "incorporación parcial", " | ".join(motivos[k])
    if k in RESERVAS:
        return "reserva documental", RESERVAS[k]
    ley = k.split(".")[0]
    if ley in HISTORICAS:
        return "solo histórica", HISTORICAS[ley]
    if k not in notas:
        raise ValueError(f"Falta la revisión de {k}")
    nota = notas[k]
    return RESULTADO[nota["criterio"]], nota["alcance"]


def pendientes(raiz, originales, propuestas, reglas, estados):
    """Enlazar cada hipótesis conservada y cada bloqueo al encabezado real."""
    grupos = defaultdict(lambda: defaultdict(list))
    carpetas = set()
    for k, x in propuestas.items():
        if k in reglas:
            continue
        origen = originales[k]
        carpeta = origen.split("/")[1]
        carpetas.add(carpeta)
        estado = estados[k] if x.sujeto else "bloqueo"
        enlace = f"[{k.split('.')[1]}]({origen})"
        if not x.sujeto:
            enlace += f" ({x.tipo})"
        grupos[estado][carpeta].append(enlace)
    cantidad = len(propuestas) - len(reglas)
    lineas = [
        "# Cobertura pendiente por artículo",
        "",
        f"Hay {cantidad:,} encabezados fuera del motor documental en {len(carpetas)} instrumentos. "
        "Cada enlace identifica el encabezado por archivo y línea. Una regla puede cubrir solo una parte del artículo.",
        "",
        "Véanse el [alcance de la revisión](REVISION.md), las [decisiones](datos/revision.tsv) "
        "y las [fichas y bloqueos](datos/formalizaciones.tsv).",
    ]
    for estado in (
        *dict.fromkeys(RESULTADO.values()),
        "reserva documental",
        "solo histórica",
        "bloqueo",
    ):
        leyes = grupos.pop(estado, {})
        total = sum(map(len, leyes.values()))
        lineas.extend(["", f"## {estado.capitalize()} · {total:,}", ""])
        for slug, enlaces in sorted(leyes.items(), key=lambda par: -len(par[1])):
            ruta = f"leyes/{slug}/index.md"
            titulo = (raiz / ruta).read_text("utf8").splitlines()[0].removeprefix("# ")
            lineas.extend(
                [f"### [{titulo}]({ruta}) · {len(enlaces)}", "", ", ".join(enlaces), ""]
            )
    if grupos:
        raise ValueError(f"Faltan decisiones en el resumen {list(grupos)}")
    return "\n".join(lineas).rstrip() + "\n"


def revision(base, textos, propuestas, cadena):
    corte = list(filas("corte_revision.tsv"))
    originales = {r["cita"]: r for r in corte}
    if (
        len(originales) != 2593
        or len(corte) != len(originales)
        or len({r["origen"] for r in corte}) != len(corte)
        or not RESERVAS.keys() <= originales.keys()
    ):
        raise ValueError("Revisar conjunto inicial de 2593 hipótesis")
    cuerpos = {
        k: " ".join(t.split("\n", 1)[1].split())
        for k, t in textos.values()
        if k in originales
    }
    reglas, motivos = decisiones(cuerpos)
    if not reglas.keys() <= originales.keys() <= propuestas.keys():
        raise ValueError("Cambio de cohorte o regla sin propuesta")
    notas = individuales(propuestas)
    if notas.keys() - originales.keys():
        raise ValueError("Revisión individual fuera del corte original")
    informes = [
        "origen\tcita\ttipo_inicial\tdecision\treglas_motor\tindicios\tfragmento_o_alerta\tfundamento"
        "\tsujeto_inicial\tcondicion_inicial\texcepcion_inicial\tmodo_inicial\tefecto_inicial"
        "\tunidad_inicial\tminimo_inicial\tmaximo_inicial\tcotejo_inicial\tcontraste_literal\tcriterio_individual"
    ]
    lean = []
    estados = {}
    for k, r in originales.items():
        origen = r["origen"]
        if (
            textos[origen][0] != k
            or sha256(cuerpos[k].encode()).hexdigest() != r["sha256"]
        ):
            raise ValueError(f"Cambió la copia de {k}, repetir el cotejo")
        x = propuestas[k]
        if not x.sujeto:
            raise ValueError(f"Bloqueo sobrevenido en {k}")
        riesgos = senales(k, x, cuerpos[k])
        # Se distinguen los indicios de la propuesta original de las reglas sustitutas.
        estado, nota = dictamen(k, motivos, notas)
        if k in notas and estado not in RESULTADO.values():
            raise ValueError(f"Decisiones incompatibles para {k}")
        estados[k] = estado
        informes.append(
            "\t".join(
                (
                    origen,
                    k,
                    x.tipo,
                    estado,
                    str(len(reglas.get(k, []))),
                    ", ".join(s for s, _ in riesgos) or "sin indicio automático",
                    " | ".join(e.strip() for _, e in riesgos) or "—",
                    nota,
                    *campos_lectura(x)[1:],
                    " | ".join(f"{tipo} «{s}»" for tipo, s in contraste(x, cuerpos[k]))
                    or "sin diferencia detectada por estos patrones",
                    notas[k]["criterio"] if k in notas else "—",
                )
            )
        )
        for cs, modo, obj in reglas.get(k, []):

            def condicion(c):
                return " ".join(["." + c[0], cadena(c[1]), *map(str, c[2:])])

            condiciones = ", ".join(condicion(c) for c in cs)
            lean.append(f"⟨{k}, [{condiciones}], .{modo}, {cadena(obj)}⟩")
    salida = [
        "-- Generado desde las decisiones de scripts/reglas_revisadas.tsv y scripts/listas_revisadas.tsv",
        "import Guatemala.Catalogo",
        "",
        "namespace Guatemala",
        "",
    ]
    grupos = []
    for i in range(0, len(lean), 20):
        grupos.append(f"grupo{i}")
        salida += [
            f"private def grupo{i} : List Regla := [",
            "  " + ",\n  ".join(lean[i : i + 20]) + "]",
            "",
        ]
    salida += [
        "def reglasRevisadas : List Regla := " + " ++ ".join(grupos),
        "",
        "end Guatemala",
        "",
    ]
    ubicaciones = {k: origen for origen, (k, _) in textos.items()}
    alertas = ["origen\tcita\tclave_historica_recomendada\tfundamento"]
    for k, origen in ubicaciones.items():
        if k not in propuestas and (clave := clave_derogacion(k)):
            alertas.append("\t".join([origen, k, clave, DEROGACIONES[clave]]))
    return set(reglas), [
        (
            base.parent / "REVISION_INDIVIDUAL.md",
            informe_individual(base.parent, ubicaciones, notas),
        ),
        (
            base.parent / "COBERTURA_PENDIENTE.md",
            pendientes(base.parent, ubicaciones, propuestas, reglas, estados),
        ),
        (base.parent / "datos" / "alertas-derogacion.tsv", "\n".join(alertas) + "\n"),
        (base / "Reglas" / "Revision.lean", "\n".join(salida)),
        (base.parent / "datos" / "revision.tsv", "\n".join(informes) + "\n"),
    ]
