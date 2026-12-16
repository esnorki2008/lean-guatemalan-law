import Guatemala.Modelo
import Std.Time

namespace Guatemala.Vigencia

open Std.Time

/-- Límite de las consultas de esta edición, sin presunción de actualización integral. -/
def corte := date("2026-12-12")

inductive Tipo where
  | reforma | inconstitucionalidadParcial | inconstitucionalidadTotal
  | derogacion | suspension | sinVigenciaPrevia
  deriving Repr, BEq

structure Cambio where
  articulo : Articulo
  tipo : Tipo
  instrumento : String
  publicacion : PlainDate
  /-- Inicio inclusivo del efecto documentado o de la constancia de baja anterior. -/
  desde : PlainDate
  hasta : Option PlainDate := none  -- fin exclusivo
  ancla : String
  alcance : String
  fuentes : List String

def Cambio.cubre (e : Cambio) (d : PlainDate) : Bool :=
  e.desde.toEpochDay.val <= d.toEpochDay.val && e.hasta.all (fun fin => d.toEpochDay.val < fin.toEpochDay.val)

/-- Arts. 140 y 141 del Decreto 1-86. Solo para un fallo estimatorio general.
    Un antecedente de suspensión requiere verificar su publicación y alcance. -/
def efectoGeneral (publicacion : PlainDate) (suspension : Option PlainDate) : PlainDate :=
  suspension.getD (publicacion.addDays 1)

theorem retroaccion (p s : PlainDate) : efectoGeneral p (some s) = s := rfl

inductive EstadoTexto where
  | sinVerificar | marcaEditorial | parcial | reemplazado | excluido | ambiguo | fueraDeCorte
  deriving Repr, BEq, DecidableEq

def estadoCambio (c : Cambio) : EstadoTexto :=
  match c.tipo with
  | .reforma => .reemplazado
  | .inconstitucionalidadParcial => .parcial
  | _ => .excluido

def cambiosEn (registro : List Cambio) (d : PlainDate) (id : Cita) : List Cambio :=
  registro.filter fun e => e.articulo.cita == id && e.cubre d

def estadoTexto (registro : List Cambio) (d : PlainDate) (a : Articulo) : EstadoTexto :=
  if corte.toEpochDay.val < d.toEpochDay.val then .fueraDeCorte
  else if a.marca != Marca.sinVerificar then .marcaEditorial
  else match cambiosEn registro d a.cita with
    | [] => .sinVerificar
    | [e] => estadoCambio e
    | _ => .ambiguo

end Guatemala.Vigencia
