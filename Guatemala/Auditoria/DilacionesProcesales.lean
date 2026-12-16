import Guatemala.Auditoria.Ficha

namespace Guatemala.Auditoria

/-- Intervalos en la misma escala de tiempo y con extremos [inicio, fin).
    Se descuenta el solapamiento para no contar dos veces una paralización. -/
def demora (a b c d : Nat) : Nat :=
  (b - a) + (d - c) - (min b d - max a c)

theorem demora_solapada (a b c d : Nat) (h : a ≤ c) (i : c ≤ b) (j : b ≤ d) :
    demora a b c d = d - a := by
  unfold demora
  omega

def amparos : Hallazgo := {
  id := "DIL-01"
  titulo := "Demoras acumuladas bajo revisión de amparo"
  normas := [art .amparo 33, art .amparo 46]
  prueba := certificar ``demora_solapada demora_solapada
  supuesto := "Dos paralizaciones efectivas documentadas en una misma causa. Solo se cuentan los días cubiertos por al menos una."
  vigencia := "Métrica de seguimiento, sin un plazo sancionador inventado. La interposición no equivale a suspensión."
  antecedente := "Corte IDH, serie C 101, párrs. 204–207. Dilaciones constatadas en ese proceso."
  fuentes := ["https://corteidh.or.cr/docs/casos/articulos/seriec_101_esp.pdf"]
  entidades := ["Tribunal de amparo", "Órgano que tramita la causa"]
  impacto := "La superposición puede inflar el tiempo atribuido a los recursos. La duración sola no prueba mala fe."
  propuesta := "Publicar inicio, término y fundamento de cada suspensión, auditar retrasos y garantizar defensa antes de sancionar."
}

end Guatemala.Auditoria
