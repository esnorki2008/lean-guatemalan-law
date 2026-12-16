import Guatemala.Auditoria.Contradicciones
import Guatemala.Auditoria.VaciosLegales
import Guatemala.Auditoria.Impunidad
import Guatemala.Auditoria.Corrupcion
import Guatemala.Auditoria.DilacionesProcesales
import Guatemala.Auditoria.ConflictosCompetencia
import Guatemala.Auditoria.Constitucionalidad
import Guatemala.Consultas

namespace Guatemala.Auditoria

open Vigencia Std.Time

def hallazgos : List Hallazgo :=
  [escalas, espera, conmuta, compras, amparos, proteccion, mineria, suspension82]

def porNorma (id : Cita) : List Hallazgo := hallazgos.filter (·.normas.contains id)

private def unir (xs : List String) := String.intercalate " | " xs

private def fila (xs : List String) : String :=
  String.intercalate "\t" (xs.map fun s => (s.replace "\n" " ").replace "\t" " ")

private def sitio (a : Articulo) := s!"{a.fuente.archivo}#L{a.linea}"

def tablaVigencia : IO String := do
  let mut lineas := [fila ["artículo", "origen", "tipo", "instrumento", "publicación", "desde_control",
    "fin_exclusivo", "ancla_local", "alcance", "fuentes"]]
  for e in registro do
    let a := e.articulo
    unless !e.ancla.isEmpty && (a.texto.splitOn e.ancla).length == 2 &&
      !e.fuentes.isEmpty && e.cubre e.desde do
      throw <| IO.userError s!"Alcance o fuente sin cotejar en {sitio a}"
    lineas := lineas ++ [fila [s!"{a.fuente.nombre} art. {a.cita.numero}", sitio a,
      reprStr e.tipo, e.instrumento, toString e.publicacion, toString e.desde,
      (e.hasta.map toString).getD "abierto", e.ancla, e.alcance, unir e.fuentes]]
  return String.intercalate "\n" lineas ++ "\n"

def tablaHallazgos (d : PlainDate) : IO String := do
  let mut lineas := [fila ["id", "título", "fecha", "normativa_y_control_de_copia", "teorema",
    "supuesto", "vigencia", "antecedente", "entidades", "impacto", "propuesta", "fuentes"]]
  for h in hallazgos do
    let mut normas := #[]
    for id in h.normas do
      let some a := buscar id | throw <| IO.userError s!"Sin fuente en {h.id}"
      normas := normas.push s!"{a.fuente.nombre} art. {id.numero} ({sitio a}, {repr (estadoEn d a)})"
    unless !normas.isEmpty && !h.entidades.isEmpty &&
      [h.titulo, h.vigencia, h.antecedente, h.supuesto, h.impacto, h.propuesta].all (!·.isEmpty) do
      throw <| IO.userError s!"Ficha incompleta {h.id}"
    lineas := lineas ++ [fila [h.id, h.titulo, toString d, unir normas.toList, h.prueba.nombre.toString,
      h.supuesto, h.vigencia, h.antecedente, unir h.entidades, h.impacto, h.propuesta,
      if h.fuentes.isEmpty then "Ver normativa local" else unir h.fuentes]]
  return String.intercalate "\n" lineas ++ "\n"

end Guatemala.Auditoria
