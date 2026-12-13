import Guatemala

open Guatemala

def citar (id : Cita) : String :=
  match buscar id with
  | none => s!"Cita ausente {repr id}"
  | some a =>
    let encabezado := (a.texto.splitOn "\n").headD ""
    let seccion := if id.transitoriasYFinales then " (transitorias y finales)" else ""
    s!"{a.fuente.nombre}, {encabezado.drop 7}{seccion} — {a.fuente.archivo} L{a.linea}"

def mostrar (etiqueta : String) (e : Evidencia) : IO Unit := do
  IO.println s!"\n{etiqueta} · {repr e.estado}"
  for id in e.favor do IO.println s!"  + {citar id}"
  for id in e.contra do IO.println s!"  − {citar id}"

def main : IO Unit := do
  IO.println s!"{catalogo.length} entradas, {articulos.length} citas, {reglas.length} reglas."
  IO.println s!"{citar ProcesalPenal.art264Bis.cita} · {repr ProcesalPenal.art264Bis.procedencia}"
  IO.println (citar Penal.art274A.cita)
  let jornada : Caso := {
    lecturas := ["compararTopesDiurnos102gY116PrimerParrafo"]
    cantidades := [("horasEfectivasSemanales", 45)] }
  mostrar "Comparación numérica de topes diurnos con 45 horas efectivas"
    (consultar reglas jornada .afirma .niega "dentroDeTopeSemanalDiurno")
  IO.println s!"Antejuicio con 106 votos contra 54 de 160: {repr (Antejuicio.votar 160 106 54)}"
  let escala : Caso := {
    hechos := ["compararEscalasConversionMulta"]
    cantidades := [("quetzalesPorDia", 50)] }
  mostrar "Q50 por día en las dos escalas de conversión de multa"
    (consultar reglas escala .afirma .niega "quetzalesPorDiaEnEscala")
  for r in referencias.filter (·.origen == AceptacionCargos.art2.cita) do
    IO.println s!"Remisión literal {r.literal} · {repr (Auditoria.revisar r)}"
    for a in Auditoria.candidatas r do IO.println (citar a.cita)
  IO.println "Hipótesis de lectura sobre la suspensión del funcionamiento de un partido"
  mostrar "Se exige cooperación del partido y se informa que no cooperó"
    (suspensionPartido (casoPartido .incluyePartidos true (some false)))
  mostrar "El requisito de cooperación se limita a otras entidades"
    (suspensionPartido (casoPartido .soloOtrasEntidades true (some false)))
  mostrar "Sin hechos aportados" (suspensionPartido {})
  mostrar "51 votos de 101 con el primer entero superior a la mitad"
    (Electoral.evaluarMayoria .primerEnteroSobreLaMitad 51 101)
  mostrar "51 votos de 101 con la mitad exacta más uno"
    (Electoral.evaluarMayoria .mitadExactaMasUno 51 101)
  let c : Caso := { hechos := ["segundaEleccionPresidencial"], cantidades := [("diasDesdePrimera", 45)] }
  mostrar "Segunda elección a los 45 días, solo el intervalo"
    (consultar reglas c .afirma .niega "dentroDePlazoSegundaEleccion")
  IO.println "\nReglas asociadas al artículo consultado"
  IO.println (citar Electoral.art15Bis.cita)
  for r in reglasDe Electoral.art15Bis.cita do
    IO.println s!"  {repr r.condiciones} → {repr r.modo} {r.objeto}"
