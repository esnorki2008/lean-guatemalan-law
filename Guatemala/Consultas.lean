import Guatemala.Catalogo
import Std.Data.HashMap

namespace Guatemala

def entrada (ley : Ley) : Option Entrada := catalogo.find? (·.ley == ley)

def documentos : List Documento := catalogo.flatMap Entrada.documentos

def articulos : List Articulo := documentos.flatMap Documento.articulos

private def porCita : Std.HashMap Cita Articulo :=
  articulos.foldl (fun m a => m.insert a.cita a) {}

def buscar (id : Cita) : Option Articulo := porCita[id]?

/-- Incluye todas las secciones, apariciones y sufijos del número indicado. -/
def buscarNumero (ley : Ley) (n : Nat) : List Articulo :=
  match entrada ley with
  | none => []
  | some e => (e.documentos.flatMap Documento.articulos).filter (·.cita.numero == n)

private def minusculas (s : String) : String :=
  s.map fun c => match c with
    | 'Á' => 'á' | 'É' => 'é' | 'Í' => 'í' | 'Ó' => 'ó' | 'Ú' => 'ú'
    | 'Ü' => 'ü' | 'Ñ' => 'ñ' | _ => c.toLower

def buscarTexto (texto : String) : List Cita :=
  let patron := minusculas texto
  articulos.filterMap fun a =>
    if (minusculas a.texto).contains patron then some a.cita else none

structure Coincidencia where
  archivo : String
  linea : Nat
  deriving Repr, BEq

/-- Busca por línea también en preámbulos y fragmentos sin encabezado.
    Una coincidencia no asigna número de artículo al pasaje. -/
def buscarEnFuentes (ley : Ley) (texto : String) : List Coincidencia :=
  let patron := minusculas texto
  match entrada ley with
  | none => []
  | some e => e.documentos.flatMap fun d =>
    (d.original.splitOn "\n").zipIdx.filterMap fun (linea, i) =>
      if (minusculas linea).contains patron then some ⟨d.fuente.archivo, i + 1⟩ else none

end Guatemala
