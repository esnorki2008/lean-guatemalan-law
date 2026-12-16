import Guatemala.Auditoria.Ficha

namespace Guatemala.Auditoria

/-- El parámetro literal activa la interpretación amplia controvertida. -/
def choqueConmuta (meses : Nat) (aceptacion administracion literal : Bool) : Bool :=
  (aceptacion && literal && meses <= 60) && administracion

theorem choque_conmuta_iff (m : Nat) (a p l : Bool) :
    choqueConmuta m a p l = true ↔ a = true ∧ p = true ∧ l = true ∧ m ≤ 60 := by
  cases a <;> cases p <;> cases l <;> simp [choqueConmuta]

def conmuta : Hallazgo := {
  id := "IMP-01"
  titulo := "Posible choque de la conmutación con una exclusión penal"
  normas := [art .penal 51, art .corrupcion 3, art .aceptacionCargos 6]
  prueba := certificar ``choque_conmuta_iff choque_conmuta_iff
  supuesto := "Pena final por aceptación hasta 60 meses, delito contra la administración pública y lectura amplia del art. 491 Sexies."
  vigencia := "Decretos 31-2012 y 10-2019 según sus copias. El art. 51.7 y su reforma son una sola prohibición."
  antecedente := "Sin fallo incorporado que resuelva esta concurrencia. El conflicto depende de la lectura."
  entidades := ["Juzgado penal", "Ministerio Público", "Defensa"]
  impacto := "Dos lecturas de una pena idéntica pueden producir conclusiones incompatibles sobre la conmuta."
  propuesta := "Indicar expresamente en el procedimiento de aceptación cuáles exclusiones del art. 51 se mantienen."
}

end Guatemala.Auditoria
