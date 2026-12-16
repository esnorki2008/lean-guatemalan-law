import Guatemala.Motor.Vocabulario
import Guatemala.Reformas.Vigencia

namespace Guatemala.Motor

/-- Solo conceptos revisados para conservar sujeto, acto, instante y contexto.
    Otras coincidencias de nombre siguen requiriendo revisión. -/
def enlaces : List String :=
  ["impreso", "cartel", "periodico", "radiodifusion", "ciudadano", "guatemalteco",
   "guatemaltecoOrigen", "perdidaCiudadania", "organizacionPolitica", "finProcesoElectoral",
   "presuncionComorencia", "personaJuridicaCivil", "sociedadFormaMercantil", "representantePatronal",
   "trabajadorLaboral", "delitoCulposoArt12",
   "contratoCivil", "ausenteCivil", "contratoPerfeccionado", "condicionResolutoriaRealizada",
   "infraccionSocietariaArt39", "contratoTiempoIndefinido", "enPeriodoPrueba",
   "jornadaMixtaArt117", "jornadaExtraordinaria", "cumpleDiasComputablesArt131",
   "autorPenal", "complicePenal", "imputado", "excepcionArt32", "reiteracionIntrafamiliar",
   "impuesto", "arbitrio", "sujetoPasivoTributario", "confusionTributaria",
   "vinculoContratoIndividualTrabajo", "revocacionSuspension", "suspensionDeclaracionExtincion"]

def pendiente (c : Caso) (r : Regla) : Bool :=
  enlaces.contains r.objeto && r.aplica c &&
    match r.modo with
    | .afirma => !c.hechos.contains r.objeto
    | .niega => !c.negativos.contains r.objeto
    | _ => false

def nuevas (rs : List Regla) (c : Caso) := rs.filter (pendiente c)

theorem paso_justificado (rs : List Regla) (c : Caso) (r : Regla) (h : r ∈ nuevas rs c) :
    r ∈ rs ∧ r.aplica c = true ∧ (r.modo = .afirma ∨ r.modo = .niega) := by
  obtain ⟨hr,hp⟩ := List.mem_filter.mp h
  unfold pendiente at hp
  cases hm : r.modo <;> simp [hm] at hp ⊢ <;> exact ⟨hr, hp.1.2⟩

def avanzar (c : Caso) (paso : List Regla) : Caso :=
  let obtener := fun m => (paso.filter (·.modo == m)).map (·.objeto)
  { c with hechos := (c.hechos ++ obtener .afirma).eraseDups
           negativos := (c.negativos ++ obtener .niega).eraseDups }

theorem persistencia (c : Caso) (paso : List Regla) (x : String) :
    (x ∈ c.hechos → x ∈ (avanzar c paso).hechos) ∧
    (x ∈ c.negativos → x ∈ (avanzar c paso).negativos) := by
  simp [avanzar]
  exact ⟨Or.inl, Or.inl⟩

private def falta (c : Caso) (r : Regla) : Bool :=
  match r.modo with
  | .afirma => !c.hechos.contains r.objeto
  | .niega => !c.negativos.contains r.objeto
  | _ => false

private theorem decrece (rs : List Regla) (c : Caso) (r : Regla) (cola : List Regla)
    (h : nuevas rs c = r :: cola) :
    (rs.filter (falta (avanzar c (r :: cola)))).length < (rs.filter (falta c)).length := by
  let paso := r :: cola
  let sig := avanzar c paso
  have hr : r ∈ nuevas rs c := by rw [h]; exact List.mem_cons_self
  have ⟨mem, _, modo⟩ := paso_justificado rs c r hr
  have hp := (List.mem_filter.mp hr).2
  have antes : r ∈ rs.filter (falta c) := by
    apply List.mem_filter.mpr
    exact ⟨mem, (Bool.and_eq_true_iff.mp hp).2⟩
  have despues : falta sig r = false := by
    rcases modo with m | m <;> simp [falta, m, sig, paso, avanzar] <;>
      exact Or.inr ⟨r, ⟨Or.inl rfl, by rw [m]; rfl⟩, rfl⟩
  have mono (s : Regla) : falta sig s = true → falta c s = true := by
    cases m : s.modo <;> simp [falta, m, sig, avanzar] <;> grind
  have eq : rs.filter (falta sig) = (rs.filter (falta c)).filter (falta sig) := by
    rw [List.filter_filter]
    congr 1
    funext s
    cases ha : falta sig s with
    | false => simp
    | true => simp [mono s ha]
  change (rs.filter (falta sig)).length < _
  rw [eq, List.length_filter_lt_length_iff_exists]
  exact ⟨r, antes, by simp [despues]⟩

/-- Las rondas son simultáneas. Se guardan las premisas y las citas de cada
    derivación nueva, incluso cuando dos reglas aportan el mismo hecho. -/
structure Cierre (rs : List Regla) where
  final : Caso
  rondas : List (List Regla)
  saturado : nuevas rs final = []

def cerrar (rs : List Regla) (c : Caso) (pasos : List (List Regla)) : Cierre rs :=
  match h : nuevas rs c with
  | [] => ⟨c, pasos.reverse, h⟩
  | r :: resto => cerrar rs (avanzar c (r :: resto)) ((r :: resto) :: pasos)
termination_by (rs.filter (falta c)).length
decreasing_by exact decrece rs c r resto h

inductive Alcance where
  | documental
  | fechado (dia : Std.Time.PlainDate)

def seleccionar (rs : List Regla) : Alcance → List Regla
  | .documental => rs
  | .fechado d => (Reformas.exclusion82 :: rs).filter (Vigencia.admitir d)

theorem fechado_con_respaldo (rs : List Regla) (d : Std.Time.PlainDate) (r : Regla)
    (h : r ∈ seleccionar rs (.fechado d)) : Vigencia.admitir d r = true :=
  (List.mem_filter.mp h).2

structure Respuesta where
  evidencia : Evidencia
  rondas : List (List Regla)
  conflictos : List String
  control : Option Vigencia.Consulta

def resolver (rs : List Regla) (modo : Alcance) (entrada : EntradaCaso)
    (a b : Modo) (objeto : Clave .objeto) : Except String Respuesta := do
  validarReglas rs
  let permitidas := seleccionar rs modo
  let cierre := cerrar permitidas entrada.caso []
  let c := cierre.final
  let conflictos := (c.hechos.filter (c.negativos.contains ·)).eraseDups
  let control := match modo with
    | .documental => none
    | .fechado d => some (Vigencia.consultarEn d rs c a b objeto.nombre)
  return ⟨consultar permitidas c a b objeto.nombre, cierre.rondas, conflictos, control⟩

def preguntar (rs : List Regla) (modo : Alcance) (c : Caso)
    (a b : Modo) (x : String) : Except String Respuesta := do
  resolver rs modo (← validar c) a b (← clave .objeto x)

end Guatemala.Motor
