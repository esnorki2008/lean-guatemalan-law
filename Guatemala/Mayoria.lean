import Guatemala.Textos.Electoral

namespace Guatemala.Electoral

/-- Dos maneras de entender «la mitad más uno» en el artículo 201.
Se comparan fórmulas sin elegir jurisprudencia ni una regla de redondeo. -/
inductive LecturaMayoria where
  | primerEnteroSobreLaMitad
  | mitadExactaMasUno
  deriving Repr

def alcanza (lectura : LecturaMayoria) (votos total : Nat) : Bool :=
  match lectura with
  | .primerEnteroSobreLaMitad => decide (total < 2 * votos)
  | .mitadExactaMasUno => decide (total + 2 ≤ 2 * votos)

/-- El total es el denominador ya determinado para la consulta.
Un recuento imposible no aporta evidencia. -/
def evaluarMayoria (lectura : LecturaMayoria) (votos total : Nat) : Evidencia :=
  if total = 0 ∨ total < votos then ⟨[], []⟩
  else if alcanza lectura votos total then ⟨[art201.cita], []⟩
  else ⟨[], [art201.cita]⟩

theorem coinciden_con_total_par (votos k : Nat) :
    alcanza .primerEnteroSobreLaMitad votos (2*k) =
    alcanza .mitadExactaMasUno votos (2*k) := by
  simp [alcanza]
  omega

theorem difieren_en_el_minimo_impar (k : Nat) :
    alcanza .primerEnteroSobreLaMitad (k+1) (2*k+1) = true ∧
    alcanza .mitadExactaMasUno (k+1) (2*k+1) = false := by
  simp [alcanza]
  omega

end Guatemala.Electoral
