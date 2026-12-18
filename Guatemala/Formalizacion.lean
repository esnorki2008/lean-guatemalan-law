import Guatemala.Formalizacion.Datos
import Std.Data.HashMap

namespace Guatemala.Formalizacion

private def indice : Std.HashMap Cita Ficha :=
  Std.HashMap.ofList (fichas.map fun f => (f.origen.cita, f))

def buscar (id : Cita) : Option Ficha := indice[id]?

def reglasHipoteticas : List Regla := fichas.flatMap Ficha.reglas

private def etiqueta {α : Type} [Repr α] (x : α) : String :=
  ((reprStr x).splitOn ".").getLast?.getD ""

def tabla : String := Id.run do
  let mut filas := #["origen\tcita\testado\ttipo\thistoria\tsujeto\tcondicion\texcepcion\tmodo\tefecto_o_indicio\tunidad\tminimo\tmaximo\treglas\tcotejo"]
  for f in fichas do
    let origen := s!"{f.origen.fuente.archivo}#L{f.origen.linea}"
    let estado := if f.bloqueada then "bloqueo" else "hipótesis"
    let modo := if f.bloqueada then "" else etiqueta f.modo
    let minimo := if f.unidad.isEmpty then "" else toString f.inferior
    let maximo := (f.superior.map toString).getD ""
    let nota := if f.cotejo.isEmpty then "extracción automática" else f.cotejo
    filas := filas.push (String.intercalate "\t" [origen, f.nombre, estado, etiqueta f.tipo,
      f.historia, f.sujeto, f.condicion, f.excepcion, modo, f.efecto, f.unidad,
      minimo, maximo, toString f.reglas.length, nota])
  return String.intercalate "\n" filas.toList ++ "\n"

end Guatemala.Formalizacion
