import Guatemala.Consultas
import Guatemala.Referencias

namespace Guatemala.Auditoria

inductive Resultado where
  | sinEncabezado | variasCoincidencias | destinoMarcado | unico
  deriving Repr, BEq, DecidableEq

/-- Si se repite un número sin sufijo, todas sus apariciones son candidatas.
Una mención sin sección no permite preferir el articulado ordinario. -/
def clave (s : Sufijo) : Sufijo :=
  match s with
  | .repeticion _ => .base
  | otro => otro

def coincide (r : Referencia) (c : Cita) : Bool :=
  r.destino == c.ley && r.numero == c.numero && r.sufijo == clave c.sufijo

def candidatas (r : Referencia) : List Articulo :=
  (buscarNumero r.destino r.numero).filter fun a => coincide r a.cita

def clasificar : List Marca → Resultado
  | [] => .sinEncabezado
  | [.sinVerificar] => .unico
  | [_] => .destinoMarcado
  | _ :: _ :: _ => .variasCoincidencias

def revisar (r : Referencia) : Resultado := clasificar ((candidatas r).map Articulo.marca)

theorem sin_encabezado_iff (ms : List Marca) :
    clasificar ms = .sinEncabezado ↔ ms = [] := by
  match ms with
  | [] => simp [clasificar]
  | [m] => cases m <;> simp [clasificar]
  | _ :: _ :: _ => simp [clasificar]

theorem unico_iff (ms : List Marca) :
    clasificar ms = .unico ↔ ms = [.sinVerificar] := by
  match ms with
  | [] => simp [clasificar]
  | [m] => cases m <;> simp [clasificar]
  | _ :: _ :: _ => simp [clasificar]

theorem cita_de_candidata (r : Referencia) (a : Articulo) (h : a ∈ candidatas r) :
    coincide r a.cita = true := (List.mem_filter.mp h).2

/-- Pruebas negativas con cambios mínimos en los datos de entrada. -/
theorem mutaciones :
    clasificar [.sinVerificar] = .unico ∧
    clasificar [] = .sinEncabezado ∧
    clasificar [.derogado] = .destinoMarcado ∧
    clasificar [.suprimido] = .destinoMarcado ∧
    clasificar [.sinVerificar, .derogado] = .variasCoincidencias ∧
    clave (.repeticion 2) = .base ∧ clave .bis ≠ clave .base := by decide

end Guatemala.Auditoria
