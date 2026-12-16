import Guatemala.Modelo

namespace Guatemala.Proteccion

/- Propuesta de triaje institucional. Datos sintéticos por diligencia, sin nombres,
   fechas, partidos, identificadores de expedientes ni imputaciones individuales. -/
inductive Dato where
  | si | no | desconocido | contradictorio
  deriving Repr, DecidableEq

structure Escenario where
  riesgo : Dato := .desconocido
  indiciosDeViolencia : Dato := .desconocido
  denunciaContraInterviniente : Dato := .desconocido
  ordenVigente : Dato := .desconocido
  alcanzaDiligencia : Dato := .desconocido
  competenciaAcreditada : Dato := .desconocido
  requisitosProcesales : Dato := .desconocido
  deriving Repr

inductive Revision where
  | verificarHabilitacion | aclararOrden | posibleInterferencia | sinCruceIdentificado
  deriving Repr, DecidableEq

structure Evaluacion where
  atenderRiesgoUrgente : Bool
  evaluarViolencia : Bool
  respetarOrden : Bool
  revisionIndependiente : Bool
  diligencia : Revision
  deriving Repr, BEq

def incierto (d : Dato) : Bool := d == .desconocido || d == .contradictorio

def cruce (e : Escenario) : Revision :=
  if incierto e.ordenVigente || (e.ordenVigente == .si && incierto e.alcanzaDiligencia)
    then .aclararOrden
  else if e.ordenVigente == .si && e.alcanzaDiligencia == .si then .posibleInterferencia
  else if e.competenciaAcreditada != Dato.si || e.requisitosProcesales != Dato.si
    then .verificarHabilitacion
  else .sinCruceIdentificado

/-- La salida organiza revisiones independientes. No concede potestades,
    declara delitos, deja sin efecto órdenes ni suspende expedientes. -/
def evaluar (e : Escenario) : Evaluacion :=
  let r := cruce e
  { atenderRiesgoUrgente := e.riesgo == .si || e.riesgo == .contradictorio
    evaluarViolencia := e.indiciosDeViolencia != Dato.no || e.riesgo != Dato.no
    respetarOrden := e.ordenVigente != Dato.no
    revisionIndependiente := e.denunciaContraInterviniente != Dato.no ||
      r == .posibleInterferencia || r == .aclararOrden
    diligencia := r }

/-- La coincidencia de roles puede motivar una segunda revisión, sin modificar
    el alcance jurídico de una orden ni la valoración de riesgo. -/
theorem denuncia_sola (e : Escenario) (d : Dato) :
    let otro := evaluar {e with denunciaContraInterviniente := d}
    otro.diligencia = (evaluar e).diligencia ∧
    otro.atenderRiesgoUrgente = (evaluar e).atenderRiesgoUrgente ∧
    otro.evaluarViolencia = (evaluar e).evaluarViolencia := by
  exact ⟨rfl, rfl, rfl⟩

theorem concurrencia (e : Escenario) (orden : e.ordenVigente = .si)
    (alcance : e.alcanzaDiligencia = .si) (urgencia : e.riesgo = .si) :
    (evaluar e).respetarOrden = true ∧ (evaluar e).atenderRiesgoUrgente = true ∧
    (evaluar e).revisionIndependiente = true ∧
    (evaluar e).diligencia = .posibleInterferencia := by
  simp [evaluar, cruce, incierto, orden, alcance, urgencia]

theorem habilitacion_necesaria (e : Escenario)
    (h : (evaluar e).diligencia = .sinCruceIdentificado) :
    e.competenciaAcreditada = .si ∧ e.requisitosProcesales = .si := by
  change cruce e = _ at h
  unfold cruce at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h
  · contradiction
  · rename_i neg
    simpa using neg

/-- Dos diligencias hipotéticas de un mismo control de fondos. La valoración
    del alcance se aporta desde fuera y puede variar entre actuaciones. -/
def documental : Escenario := {
  denunciaContraInterviniente := .si, ordenVigente := .si, alcanzaDiligencia := .no
  competenciaAcreditada := .si, requisitosProcesales := .si }

def contacto : Escenario :=
  { documental with alcanzaDiligencia := .si, riesgo := .si, indiciosDeViolencia := .si }

end Guatemala.Proteccion
