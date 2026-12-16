"""Casos sintéticos de regresión para las lecturas automáticas. Ejecutar desde la raíz."""
import unittest

from controles import clausula, cotas, extraer


class Controles(unittest.TestCase):
    def test_negacion(self):
        for sujeto in ["Ninguna autoridad", "Ningún tribunal", "Nadie", "Solo la unidad"]:
            self.assertIsNone(clausula(sujeto + " puede decidir esta cuestión"))
        self.assertEqual(clausula("La unidad no puede decidir esta cuestión")["tipo"], "prohibe")
        self.assertIsNone(clausula("La unidad no podrá decidir sino con autorización"))

    def test_guarda_y_excepcion(self):
        c = clausula("Si vence el plazo, la unidad deberá notificar el resultado, salvo fuerza mayor")
        self.assertEqual((c["tipo"], c["previo"], c["sujeto"], c["objeto"], c["salvo"]),
                         ("obliga", "Si vence el plazo", "la unidad", "notificar el resultado", "salvo fuerza mayor"))
        c = clausula("El interesado podrá solicitar copias cuando acredite representación")
        self.assertEqual(c["previo"], "cuando acredite representación")
        self.assertIsNone(clausula("Si se recibe el dato, se verifica y se coteja, se ordenará su inscripción"))
        self.assertIsNone(clausula("El juez podrá solicitar y deberá informar el cambio"))

    def test_numeros(self):
        c, = cotas("prisión de seis meses a un año")
        self.assertEqual((c["minimo"],c["maximo"],c["unidad"]), (6,12,"meses"))
        self.assertEqual(list(cotas("prisión de tres años a dos meses")), [])
        self.assertEqual(list(cotas("dentro de los cinco (6) días")), [])
        for texto, unidad in [("tres días hábiles","diasHabiles"), ("tres días","dias"),
                               ("tres días calendario","diasCalendario"), ("veinticuatro horas","horas")]:
            dato, = cotas("dentro de " + texto)
            self.assertEqual(dato["unidad"], unidad)
        self.assertIsNone(next(cotas("por lo menos quince días"))["maximo"])

    def test_exclusiones(self):
        texto = "###### Artículo 20\n\nLa autoridad deberá informar al solicitante."
        for modulo,ident in [("Mineria","art20"), ("DelincuenciaOrganizada","art82"),
                            ("Penal1889","art20"), ("Civil","art20Aparicion2")]:
            self.assertEqual(list(extraer(modulo,ident,texto,1)), [])
        self.assertEqual(list(extraer("Civil","art20",texto+" Derogado.",1)), [])
        caso, = extraer("Civil","art20",texto,12)
        self.assertEqual(caso.linea,14)


if __name__ == "__main__":
    unittest.main()
