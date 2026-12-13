import Guatemala.Consultas
import Guatemala.Auditoria
import Guatemala.Umbrales
import Guatemala.Reglas.Adicionales
import Guatemala.Reglas.Ampliacion
import Guatemala.Reglas.Constitucion
import Guatemala.Reglas.Amparo
import Guatemala.Reglas.Electoral
import Guatemala.Reglas.Orden
import Guatemala.Reglas.Pensamiento
import Guatemala.Mayoria

namespace Guatemala

def reglas : List Regla :=
  Constitucion.reglas ++ Amparo.reglas ++ Electoral.reglas ++
  Orden.reglas ++ Pensamiento.reglas ++ reglasAdicionales ++ reglasAmpliacion

def reglasDe (id : Cita) : List Regla :=
  reglas.filter fun r => r.origen.cita == id

/-- Escenarios separados para el alcance del calificativo final del art. 40
de Orden Público y la relación entre suspender y afectar del art. 139 constitucional. -/
inductive Alcance where
  | incluyePartidos | soloOtrasEntidades
  deriving Repr

def casoPartido (alcance : Alcance) (suspenderEsAfectar : Bool)
    (cooperacion : Option Bool := none) : Caso :=
  let supuestos := if suspenderEsAfectar then ["suspensionEsAfectacion"] else []
  { hechos := ["emergencia", "aplicacionOrdenPublico", "partido"] ++
      (if cooperacion == some true then ["cooperaConCausa"] else [])
    negativos := if cooperacion == some false then ["cooperaConCausa"] else []
    lecturas := match alcance with
      | .incluyePartidos => supuestos
      | .soloOtrasEntidades => "calificativoSoloParaOtrasEntidades" :: supuestos }

def suspensionPartido (c : Caso) : Evidencia :=
  consultar reglas c .permite .prohibe "suspenderFuncionamientoPartido"

end Guatemala
