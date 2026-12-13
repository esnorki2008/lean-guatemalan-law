import Guatemala.Textos.Antejuicio
import Guatemala.Textos.Penal
import Guatemala.Textos.ProcesalPenal

namespace Guatemala.Antejuicio

/-- Artículo 17 k y m. El denominador es el total de integrantes.
La suma de votos puede ser inferior al total. -/
inductive Votacion where
  | invalida | conLugar | sinLugar | aDisposicionDelPleno
  deriving Repr, BEq, DecidableEq

def votar (total favor contra : Nat) : Votacion :=
  if total = 0 ∨ total < favor + contra then .invalida
  else if 2 * total ≤ 3 * favor then .conLugar
  else if 2 * total ≤ 3 * contra then .sinLugar
  else .aDisposicionDelPleno

theorem sin_doble_mayoria (total favor contra : Nat)
    (positivo : 0 < total) (valido : favor + contra ≤ total)
    (h : 2 * total ≤ 3 * favor) : 3 * contra < 2 * total := by omega

theorem espera_iff (total favor contra : Nat) :
    votar total favor contra = .aDisposicionDelPleno ↔
    0 < total ∧ favor + contra ≤ total ∧ 3 * favor < 2 * total ∧
    3 * contra < 2 * total := by
  unfold votar
  split
  · simp; omega
  split
  · simp; omega
  split <;> simp <;> omega

theorem ejemplo_160 :
    votar 160 106 54 = .aDisposicionDelPleno ∧ votar 160 107 53 = .conLugar ∧
    votar 160 53 107 = .sinLugar ∧ votar 160 107 54 = .invalida := by decide

end Guatemala.Antejuicio

namespace Guatemala.Multa

/-- Valores enteros por día según las dos escalas transcritas. -/
def penal (q : Nat) : Prop := 5 ≤ q ∧ q ≤ 100
def procesal (q : Nat) : Prop := 1 ≤ q ∧ q ≤ 25

theorem interseccion (q : Nat) : penal q ∧ procesal q ↔ 5 ≤ q ∧ q ≤ 25 := by
  unfold penal procesal
  omega

theorem discrepancia (q : Nat) :
    (penal q ∧ ¬ procesal q) ∨ (procesal q ∧ ¬ penal q) ↔
    (1 ≤ q ∧ q < 5) ∨ (25 < q ∧ q ≤ 100) := by
  unfold penal procesal
  omega

end Guatemala.Multa

namespace Guatemala.Jornada

/-- Comparación estrictamente numérica del art. 102 g constitucional
    y del primer párrafo del art. 116 de la copia del Código de Trabajo. -/
theorem diferencia_topes_diurnos (horas : Nat) :
    (horas ≤ 48 ∧ ¬ horas ≤ 44) ↔ 45 ≤ horas ∧ horas ≤ 48 := by
  omega

end Guatemala.Jornada
