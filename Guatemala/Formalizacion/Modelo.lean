import Guatemala.Modelo

namespace Guatemala.Formalizacion

inductive Tipo where
  | mandato | sancion | negacion | consecuencia | predicacion
  | enumeracion | limite | manual
  | derogado | suprimido | inconstitucional | suspendido | incompleto
  deriving Repr, BEq, DecidableEq

def Tipo.bloqueo : Tipo → Bool
  | .derogado | .suprimido | .inconstitucional | .suspendido | .incompleto => true
  | _ => false

/-- Una lectura parcial por encabezado. Para los bloqueos, efecto conserva el
    indicio documental en vez de una conclusión sobre un caso. -/
structure Ficha where
  origen : Articulo
  nombre : String
  tipo : Tipo
  sujeto : String
  condicion : String
  excepcion : String
  modo : Modo
  efecto : String
  unidad : String
  inferior : Nat
  superior : Option Nat
  historia : String
  cotejo : String
  deriving Repr

def Ficha.bloqueada (f : Ficha) : Bool :=
  f.tipo.bloqueo || f.origen.marca != .sinVerificar

/-- La aceptación incluye el alcance de las cláusulas residuales y las remisiones. -/
def Ficha.clave (f : Ficha) := "hipotesis:" ++ f.nombre

def Ficha.objeto (f : Ficha) : String :=
  match f.tipo with
  | .enumeracion => "incluye " ++ f.efecto
  | .limite => "cumple la cota «" ++ f.efecto ++ "»"
  | _ => f.efecto

def Ficha.premisas (f : Ficha) : List Condicion :=
  [.lectura f.clave, .hecho f.sujeto] ++
  (if f.historia.isEmpty then [] else [.lectura f.historia]) ++
  (if f.condicion.isEmpty then [] else [.hecho f.condicion]) ++
  (if f.excepcion.isEmpty then [] else [.negativo f.excepcion])

/-- Cada cota da lugar a ramas disjuntas sobre naturales. Quedar fuera
    niega exclusivamente el cumplimiento de la cota. -/
def Ficha.reglas (f : Ficha) : List Regla :=
  if f.bloqueada then [] else
  let regla := fun (m : Modo) (cs : List Condicion) =>
    Regla.mk f.origen (f.premisas ++ cs) m f.objeto
  if f.tipo != .limite then [regla f.modo []] else
  let antes := if f.inferior == 0 then [] else
    [regla .niega [.maximo f.unidad (f.inferior - 1)]]
  match f.superior with
  | none => regla .afirma [.minimo f.unidad f.inferior] :: antes
  | some b => regla .afirma [.intervalo f.unidad f.inferior b] ::
              regla .niega [.minimo f.unidad (b+1)] :: antes

inductive Respuesta where
  | bloqueo (tipo : Tipo)
  | insuficiente | conflicto | excepcion
  | conclusion (modo : Modo) (objeto : String)
  deriving Repr, BEq, DecidableEq

def Ficha.aceptada (f : Ficha) (c : Caso) : Bool :=
  c.lecturas.contains f.clave && (f.historia.isEmpty || c.lecturas.contains f.historia)

def Ficha.conflicto (f : Ficha) (c : Caso) : Bool :=
  let datos := c.cantidades.filter (·.1 == f.unidad)
  [f.sujeto, f.condicion, f.excepcion].any (fun x =>
    !x.isEmpty && c.hechos.contains x && c.negativos.contains x) ||
    (f.tipo == .limite && datos.eraseDups.length > 1)

def Ficha.simular (f : Ficha) (c : Caso) : Respuesta :=
  if f.bloqueada then .bloqueo f.tipo
  else if !f.aceptada c then .insuficiente
  else if f.conflicto c then .conflicto
  else if !f.excepcion.isEmpty && c.hechos.contains f.excepcion then .excepcion
  else match f.reglas.find? (Regla.aplica c) with
    | none => .insuficiente
    | some r => .conclusion r.modo r.objeto

theorem bloqueo_absoluto (f : Ficha) (c : Caso) (h : f.bloqueada = true) :
    f.reglas = [] ∧ f.simular c = .bloqueo f.tipo := by
  simp [Ficha.reglas, Ficha.simular, h]

theorem sin_aceptar (f : Ficha) (c : Caso) (h : f.bloqueada = false)
    (hn : c.lecturas.contains f.clave = false) : f.simular c = .insuficiente := by
  simp at hn
  simp [Ficha.simular, Ficha.aceptada, h, hn]

theorem historico_aislado (f : Ficha) (c : Caso) (h : f.bloqueada = false)
    (hh : f.historia.isEmpty = false) (hn : c.lecturas.contains f.historia = false) :
    f.simular c = .insuficiente := by
  simp at hn
  simp [Ficha.simular, Ficha.aceptada, h, hh, hn]

theorem conclusion_con_regla (f : Ficha) (c : Caso) (m : Modo) (x : String)
    (h : f.simular c = .conclusion m x) :
    ∃ r ∈ f.reglas, r.aplica c = true ∧ r.modo = m ∧ r.objeto = x := by
  unfold Ficha.simular at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  next r hr =>
    cases h
    exact ⟨r, List.mem_of_find?_eq_some hr, List.find?_some hr, rfl, rfl⟩

end Guatemala.Formalizacion
