import Guatemala.Reformas.Decreto34
import Guatemala.Jurisprudencia.CC1491

namespace Guatemala.Vigencia

open Std.Time

def registro : List Cambio := Reformas.decreto34 :: Jurisprudencia.cc1491

def estadoEn := estadoTexto registro

inductive Dictamen where
  | fragmentoConservado | versionReformada | pendiente | bloqueada
  deriving Repr, BEq, DecidableEq

/-- Solo se admite la formulación cotejada. Una regla nueva sobre el mismo artículo
    no hereda autorización por compartir su cita o su objeto. -/
def estudio20 : Regla :=
  ⟨Mineria.art20, [.hecho "solicitudLicenciaExplotacionMinera"], .requiere,
    "estudioImpactoAmbientalParaLicencia"⟩

private def coincideRegla (r s : Regla) : Bool :=
  r.origen.cita == s.origen.cita && r.origen.texto == s.origen.texto &&
  r.condiciones == s.condiciones && r.objeto == s.objeto && r.modo == s.modo

def revisarRegla (d : PlainDate) (r : Regla) : Dictamen :=
  match estadoEn d r.origen with
  | .parcial => if coincideRegla r estudio20 then .fragmentoConservado else .bloqueada
  | .reemplazado => if coincideRegla r Reformas.exclusion82 then .versionReformada else .bloqueada
  | .sinVerificar => .pendiente
  | _ => .bloqueada

def admitir (d : PlainDate) (r : Regla) : Bool :=
  match revisarRegla d r with
  | .fragmentoConservado | .versionReformada => true
  | _ => false

theorem sin_respaldo (d : PlainDate) (r : Regla)
    (h : estadoEn d r.origen = .sinVerificar) : admitir d r = false := by
  simp [admitir, revisarRegla, h]

theorem fragmento_excluido (d : PlainDate) (r : Regla)
    (h : estadoEn d r.origen = .parcial) (otro : r.objeto ≠ estudio20.objeto) :
    admitir d r = false := by
  simp [admitir, revisarRegla, h, coincideRegla, otro]

structure Consulta where
  evidencia : Evidencia
  /-- Incluye candidatos sin respaldo. Una exclusión de uso no niega el hecho. -/
  detalle : List (Cita × Dictamen)
  fundamentos : List Cambio

def consultarEn (d : PlainDate) (rs : List Regla) (c : Caso) (a b : Modo) (x : String) : Consulta :=
  let candidatas := (Reformas.exclusion82 :: rs).filter fun r =>
    r.objeto == x && (r.modo == a || r.modo == b) && r.condiciones.all (Condicion.cumple c)
  let ids := (candidatas.map (·.origen.cita)).eraseDups
  ⟨consultar (candidatas.filter (admitir d)) c a b x,
   candidatas.map fun r => (r.origen.cita, revisarRegla d r),
   ids.flatMap (cambiosEn registro d)⟩

end Guatemala.Vigencia
