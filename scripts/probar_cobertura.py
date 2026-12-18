"""Contrasta las tablas de Lean con los encabezados y líneas de las copias."""

import csv
import re
import unittest
from collections import Counter, defaultdict
from pathlib import Path
from hashlib import sha256
from unittest.mock import patch

from formalizar import Lectura
from revision import (
    RESULTADO,
    clave_derogacion,
    dictamen,
    filas,
    incisos,
    individuales,
    premisa,
)

RAIZ = Path(__file__).resolve().parents[1]


def tabla(nombre):
    with (RAIZ / "datos" / nombre).open(encoding="utf8", newline="") as archivo:
        yield from csv.DictReader(archivo, delimiter="\t", quoting=csv.QUOTE_NONE)


class Cobertura(unittest.TestCase):
    def test_revision(self):
        corte = {f["cita"]: f for f in filas("corte_revision.tsv")}
        inventario = {f["origen"]: f for f in tabla("articulos.tsv")}
        fichas = {f["origen"]: f for f in tabla("formalizaciones.tsv")}
        restantes = {k for k, f in fichas.items() if f["estado"] == "hipótesis"}
        decisiones = Counter()
        total = 0
        self.assertEqual(len(corte), 2593)
        for r in tabla("revision.tsv"):
            k, origen, estado = r["cita"], r["origen"], r["decision"]
            self.assertEqual(corte.pop(k)["origen"], origen)
            self.assertTrue(r["fundamento"].strip(), k)
            self.assertEqual(r["reglas_motor"], inventario[origen]["reglas"], k)
            n = int(r["reglas_motor"])
            total += n
            decisiones[estado] += 1
            self.assertEqual(n > 0, estado == "incorporación parcial", k)
            if n:
                self.assertNotIn(origen, fichas)
            else:
                restantes.remove(origen)
                self.assertEqual(fichas[origen]["cita"], k)
                for campo in (
                    "sujeto",
                    "condicion",
                    "excepcion",
                    "modo",
                    "efecto",
                    "unidad",
                    "minimo",
                    "maximo",
                    "cotejo",
                ):
                    nombre = "efecto_o_indicio" if campo == "efecto" else campo
                    self.assertEqual(r[campo + "_inicial"], fichas[origen][nombre], k)
                if clave := clave_derogacion(k):
                    self.assertEqual(fichas[origen]["historia"], clave, k)
                self.assertEqual(
                    bool(fichas[origen]["historia"]), estado == "solo histórica", k
                )
        self.assertFalse(corte or restantes)
        self.assertEqual(total, 1192)
        self.assertEqual(
            decisiones,
            {
                "incorporación parcial": 525,
                "solo histórica": 598,
                "reserva documental": 7,
                "conservar en simulación": 305,
                "reformular": 797,
                "verificar remisión o edición": 241,
                "cotejar texto o cita": 120,
            },
        )

    def test_revision_individual(self):
        notas = {x["cita"]: x for x in filas("revision_individual.tsv")}
        self.assertEqual(len(notas), 1463)
        fichas = {r["cita"]: r for r in tabla("formalizaciones.tsv")}
        informe = (RAIZ / "REVISION_INDIVIDUAL.md").read_text("utf8")
        enlaces = re.findall(r"\]\((leyes/[^)]+\.md#L[0-9]+)\)", informe)
        origenes = []
        for r in tabla("revision.tsv"):
            k = r["cita"]
            if k not in notas:
                self.assertEqual(r["criterio_individual"], "—", k)
                self.assertNotIn(r["decision"], RESULTADO.values())
                continue
            nota, ficha = notas.pop(k), fichas[k]
            self.assertEqual(
                (ficha["estado"], ficha["historia"], r["reglas_motor"]),
                ("hipótesis", "", "0"),
                k,
            )
            self.assertEqual(nota["criterio"], r["criterio_individual"], k)
            self.assertEqual(nota["alcance"], r["fundamento"], k)
            self.assertEqual(r["decision"], RESULTADO[nota["criterio"]], k)
            campos = [
                ficha[c]
                for c in (
                    "tipo",
                    "sujeto",
                    "condicion",
                    "excepcion",
                    "modo",
                    "efecto_o_indicio",
                    "unidad",
                    "minimo",
                    "maximo",
                    "cotejo",
                )
            ]
            self.assertEqual(
                nota["sha256_lectura"],
                sha256("\t".join(campos).encode()).hexdigest(),
                k,
            )
            origenes.append(r["origen"])
        self.assertFalse(notas)
        self.assertCountEqual(origenes, enlaces)
        self.assertEqual(len({x.split("/")[1] for x in origenes}), 63)

    def test_no_reutilizar_revision(self):
        nota = next(filas("revision_individual.tsv"))
        k = nota["cita"]
        with patch("revision.filas", return_value=[nota]):
            with self.assertRaisesRegex(ValueError, "Cambió la hipótesis"):
                individuales({k: Lectura(nota["tipo"], "otro sujeto", "otro efecto")})
        with self.assertRaisesRegex(ValueError, "Falta la revisión"):
            dictamen(k, {}, {})

    def test_enlaces_y_alertas(self):
        pendientes = (RAIZ / "COBERTURA_PENDIENTE.md").read_text("utf8")
        enlaces = re.findall(r"\]\((leyes/[^)]+\.md#L[0-9]+)\)", pendientes)
        self.assertCountEqual(
            enlaces, [r["origen"] for r in tabla("formalizaciones.tsv")]
        )
        anteriores = {r["origen"]: int(r["reglas"]) for r in tabla("articulos.tsv")}
        for r in tabla("revision.tsv"):
            anteriores.pop(r["origen"])
        for r in tabla("alertas-derogacion.tsv"):
            self.assertGreater(anteriores.pop(r["origen"]), 0)
            self.assertEqual(
                r["clave_historica_recomendada"], clave_derogacion(r["cita"])
            )
        for k in (
            "Civil.art368",
            "Civil.art438",
            "Civil.art441Bis",
            "ProcesalPenal.art538",
            "ProcesalPenal.art539",
            "ActualizacionTributaria.trans132",
            "ActualizacionTributaria.art150",
        ):
            self.assertEqual(clave_derogacion(k), "", k)

    def test_controles_revision(self):
        for k in (
            "Penal1889.art106",
            "Comercio.art854",
            "Civil.art407",
            "ProcesalPenal.art530",
            "ActualizacionTributaria.art133",
        ):
            with self.assertRaises(ValueError):
                dictamen(k, {k: ["incorporación accidental"]}, [])
        self.assertEqual(premisa("!excepcion"), ("negativo", "excepcion"))
        self.assertEqual(premisa("horas<=48"), ("maximo", "horas", 48))
        self.assertEqual(premisa("horas>=49"), ("minimo", "horas", 49))
        self.assertEqual(premisa("dias=1..20"), ("intervalo", "dias", 1, 20))
        for valor in ("dias=20..1", "!!hecho", "horas<-1", "dias>20"):
            with self.assertRaises(ValueError):
                premisa(valor)
        self.assertEqual(
            list(incisos("Tipos a) uno. b) dos.")), [("a", "uno."), ("b", "dos.")]
        )
        for texto in (
            "a) uno c) tres",
            "1) uno 2) la",
            "b) dos c) tres",
            "1) uno 1) uno",
        ):
            with self.assertRaises(ValueError):
                list(incisos(texto))

    def test_formalizaciones(self):
        fuentes = {}
        for ruta in (RAIZ / "leyes").glob("*/*.md"):
            if ruta.name.lower() == "index.md":
                continue
            origen = None
            for n, linea in enumerate(ruta.read_text("utf8").splitlines(), 1):
                if linea.startswith("###### Artículo "):
                    origen = f"{ruta.relative_to(RAIZ).as_posix()}#L{n}"
                    fuentes[origen] = []
                elif linea.startswith("##"):
                    origen = None
                elif origen:
                    fuentes[origen].append(linea)

        pendientes = {r["origen"] for r in tabla("articulos.tsv") if r["reglas"] == "0"}
        nombres = set()
        tipos = Counter()
        for r in tabla("formalizaciones.tsv"):
            origen = r["origen"]
            self.assertIn(origen, pendientes)
            pendientes.remove(origen)
            self.assertNotIn(r["cita"], nombres)
            nombres.add(r["cita"])
            self.assertTrue(r["efecto_o_indicio"].strip(), origen)
            self.assertIn(r["estado"], ("hipótesis", "bloqueo"))
            tipos[r["estado"]] += 1
            if r["estado"] == "bloqueo":
                self.assertIn(
                    r["tipo"],
                    {
                        "derogado",
                        "suprimido",
                        "suspendido",
                        "inconstitucional",
                        "incompleto",
                    },
                )
                self.assertEqual(
                    (r["reglas"], r["modo"], r["sujeto"]), ("0", "", ""), origen
                )
            else:
                self.assertNotIn(
                    r["sujeto"].lower(),
                    {"", "también", "además", "asimismo", "siempre", "tampoco", "se"},
                    origen,
                )
                self.assertTrue(r["modo"], origen)
                self.assertEqual(bool(r["unidad"]), r["tipo"] == "limite", origen)
                ramas = 1 + int(bool(r["maximo"])) + int(int(r["minimo"] or 0) > 0)
                self.assertEqual(int(r["reglas"]), ramas, origen)
            if r["cotejo"] == "extracción automática":
                cuerpo = " ".join(" ".join(fuentes[origen]).split())
                for campo in ("sujeto", "condicion", "excepcion", "efecto_o_indicio"):
                    self.assertIn(r[campo], cuerpo, f"{origen} · {campo}")
        self.assertFalse(pendientes)
        self.assertEqual(tipos, {"hipótesis": 2068, "bloqueo": 131})

    def test_inventario(self):
        # La clave es la ubicación física. No agrupar por número ni por título.
        encabezados = {}
        ubicaciones = {}
        for ruta in (RAIZ / "leyes").glob("*/*.md"):
            if ruta.name.lower() == "index.md":
                continue
            archivo = ruta.relative_to(RAIZ).as_posix()
            actual = None
            for numero, linea in enumerate(
                ruta.read_text(encoding="utf8").split("\n"), 1
            ):
                origen = f"{archivo}#L{numero}"
                if linea.startswith("###### Artículo "):
                    actual = origen
                    encabezados[origen] = linea[7:].rstrip()
                if actual:
                    ubicaciones[origen] = actual

        controles = Counter(ubicaciones[c["origen"]] for c in tabla("controles.tsv"))
        totales = defaultdict(Counter)
        vistas = set()
        for fila in tabla("articulos.tsv"):
            origen = fila["origen"]
            self.assertNotIn(origen, vistas)
            vistas.add(origen)
            self.assertEqual(encabezados[origen], fila["encabezado"].rstrip(), origen)
            n, m = int(fila["reglas"]), int(fila["controles"])
            self.assertGreaterEqual(n, 0, origen)
            self.assertEqual(m, controles[origen], origen)
            self.assertEqual(n > 0, fila["estado"] == "con regla", origen)
            self.assertEqual(
                n == 0 and m > 0, fila["estado"] == "solo candidato", origen
            )
            totales[origen.split("/")[1]].update(
                encabezados=1,
                reglas=n,
                con_reglas=int(n > 0),
                con_controles=int(m > 0),
                con_ambos=int(n > 0 and m > 0),
                unión=int(n + m > 0),
                sin_regla_ni_control=int(n + m == 0),
            )
        for ficha in tabla("formalizaciones.tsv"):
            totales[ficha["origen"].split("/")[1]].update(
                hipotesis=int(ficha["estado"] == "hipótesis"),
                bloqueos=int(ficha["estado"] == "bloqueo"),
            )
        self.assertSetEqual(vistas, set(encabezados))
        for fila in tabla("cobertura.tsv"):
            carpeta = fila["carpeta"]
            self.assertIn(carpeta, totales)
            self.assertEqual(fila["sin_ficha_ni_regla"], "0", carpeta)
            for campo, valor in totales.pop(carpeta).items():
                self.assertEqual(valor, int(fila[campo]), f"{carpeta} · {campo}")
        self.assertFalse(totales)


if __name__ == "__main__":
    unittest.main()
