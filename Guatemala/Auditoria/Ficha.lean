import Guatemala.Modelo

namespace Guatemala.Auditoria

/-- El testigo exige un término que demuestre la proposición al compilar la ficha. -/
structure Certificado where
  nombre : Lean.Name
  enunciado : Prop
  prueba : enunciado

def certificar {p : Prop} (nombre : Lean.Name) (prueba : p) : Certificado :=
  ⟨nombre, p, prueba⟩

structure Hallazgo where
  id : String
  titulo : String
  normas : List Cita
  prueba : Certificado
  supuesto : String
  vigencia : String
  antecedente : String
  fuentes : List String := []
  entidades : List String
  impacto : String
  propuesta : String

def art (ley : Ley) (numero : Nat) : Cita := { ley, numero }

end Guatemala.Auditoria
