import Guatemala.Auditoria.Ficha
import Guatemala.Umbrales

namespace Guatemala.Auditoria

/-- Sin un evento de nueva votación ni una regla de vencimiento, la transición
    conserva el resultado del Pleno. No presupone que el Congreso omita actuar. -/
def sinNuevaVotacion (inicial : Antejuicio.Votacion) : Nat → Antejuicio.Votacion
  | 0 => inicial
  | n + 1 => sinNuevaVotacion inicial n

theorem espera_sin_plazo (n total favor contra : Nat) (valida : 0 < total)
    (suma : favor + contra ≤ total) (f : 3 * favor < 2 * total) (c : 3 * contra < 2 * total) :
    sinNuevaVotacion (Antejuicio.votar total favor contra) n = .aDisposicionDelPleno := by
  induction n with
  | zero => exact (Antejuicio.espera_iff total favor contra).mpr ⟨valida, suma, f, c⟩
  | succ n ih => exact ih

def espera : Hallazgo := {
  id := "VAC-01"
  titulo := "Antejuicio pendiente tras una votación sin mayoría calificada"
  normas := [art .antejuicio 17, art .antejuicio 18]
  prueba := certificar ``espera_sin_plazo espera_sin_plazo
  supuesto := "Art. 17 k y m. Sin dos tercios en ningún sentido y sin otro acto, pasar días no resuelve el expediente."
  vigencia := "Lectura del procedimiento en Pleno. Revisar otras reglas de agenda y receso antes de inferir una laguna."
  antecedente := "Ejemplo legislativo del 11-09-2017, págs. 7–56. Sin fallo judicial incorporado."
  fuentes := ["https://www.congreso.gob.gt/assets/uploads/info_legislativo/diario_de_sesiones/1525713744_Diario%20final%20so%2061_11-09-2017.pdf#page=56"]
  entidades := ["Pleno del Congreso", "Dirección Legislativa"]
  impacto := "Puede prolongarse la incertidumbre sin una nueva decisión."
  propuesta := "Fijar un plazo para volver a agendar y publicar el estado y las razones de la demora, sin resolver el fondo por silencio."
}

end Guatemala.Auditoria
