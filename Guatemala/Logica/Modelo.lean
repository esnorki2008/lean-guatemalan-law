import Guatemala.Modelo

namespace Guatemala.Logica

/-- Solo comparación de magnitudes. Los días sin calificación no se convierten. -/
inductive Unidad where
  | horas | dias | diasHabiles | diasCalendario | meses | anios
  deriving Repr, DecidableEq

inductive Modalidad where
  | obliga | prohibe | permite | derecho | consecuencia
  deriving Repr, DecidableEq

inductive Lectura where
  | rango (unidad : Unidad) (minimo : Nat) (maximo : Option Nat)
  | clausula (modo : Modalidad) (condicion preambulo salvedad : String)
  deriving Repr

structure Control where
  origen : Articulo
  linea : Nat
  literal : String
  operador : String
  objeto : String
  lectura : Lectura
  deriving Repr

inductive Dato where
  | si | no | desconocido | contradictorio
  deriving Repr, DecidableEq

/-- Una evaluación corresponde a una cláusula concreta. El alcance comprende
    sujeto, edición, referencias, presupuestos y excepciones residuales.
    La lectura automática nunca se presupone correcta. -/
structure Supuestos where
  alcance : Dato := .desconocido
  condicion : Dato := .desconocido
  excepcion : Dato := .desconocido
  conductaRealizada : Dato := .desconocido
  cantidad : Option (Unidad × Nat) := none
  deriving Repr

inductive Resultado where
  | insuficiente | conflicto | fueraDeSupuesto | excepcion | unidadDistinta
  | inferior | dentro | superior | deber | prohibicion | compatible | posibleIncumplimiento
  | facultad | derecho | consecuencia
  deriving Repr, DecidableEq

def comparar (n a : Nat) (b : Option Nat) : Resultado :=
  if n < a then .inferior else if b.any (· < n) then .superior else .dentro

def contrastar : Modalidad → Dato → Resultado
  | .obliga, .si | .prohibe, .no => .compatible
  | .obliga, .no | .prohibe, .si => .posibleIncumplimiento
  | .obliga, .desconocido => .deber
  | .prohibe, .desconocido => .prohibicion
  | .obliga, .contradictorio | .prohibe, .contradictorio => .conflicto
  | .permite, _ => .facultad
  | .derecho, _ => .derecho
  | .consecuencia, _ => .consecuencia

/-- Evaluación condicional sobre el texto de la copia, aislada de las consultas fechadas. -/
def evaluar (l : Lectura) (s : Supuestos) : Resultado :=
  match s.alcance with
  | .contradictorio => .conflicto
  | .desconocido => .insuficiente
  | .no => .fueraDeSupuesto
  | .si =>
    match l with
    | .rango u a b =>
      match s.cantidad with
      | none => .insuficiente
      | some (v, n) => if u = v then comparar n a b else .unidadDistinta
    | .clausula m condicion _ salvedad =>
      let c := if condicion.isEmpty then Dato.si else s.condicion
      let e := if salvedad.isEmpty then Dato.no else s.excepcion
      if c == .contradictorio || e == .contradictorio then .conflicto
      else if c == .no then .fueraDeSupuesto
      else if e == .si then .excepcion
      else if c == .desconocido || e == .desconocido then .insuficiente
      else contrastar m s.conductaRealizada

def Control.simular (c : Control) (s : Supuestos) : Resultado :=
  evaluar c.lectura s

theorem intervalo_iff (n a b : Nat) :
    comparar n a (some b) = .dentro ↔ a ≤ n ∧ n ≤ b := by
  simp [comparar]
  split <;> simp_all <;> omega

theorem rango_abierto (n a : Nat) :
    comparar n a none = .dentro ↔ a ≤ n := by
  simp [comparar]

theorem sin_alcance (l : Lectura) (s : Supuestos) :
    evaluar l {s with alcance := .desconocido} = .insuficiente := rfl

theorem salvedad_pendiente (m : Modalidad) (c p e : String) (h : e.isEmpty = false) (d : Dato) :
    evaluar (.clausula m c p e) {alcance := .si, condicion := .si, conductaRealizada := d} =
      .insuficiente := by
  simp [evaluar, h]

theorem facultad_no_obliga (d : Dato) :
    contrastar .permite d ≠ .posibleIncumplimiento := by cases d <;> decide

end Guatemala.Logica
