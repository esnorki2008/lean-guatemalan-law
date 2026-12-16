import Guatemala.Auditoria.Ficha

namespace Guatemala.Auditoria

/-- Umbral hipotético inclusivo. Un indicio contable no acredita propósito de evasión. -/
def revisarCompras (umbral : Nat) (mismaNecesidad : Option Bool) (montos : List Nat) : Bool :=
  mismaNecesidad == some true && montos.length >= 2 &&
  montos.all (fun m => 0 < m && m < umbral) && umbral <= montos.sum

theorem indicio_agregado (u a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (a1 : a < u) (b1 : b < u) :
    revisarCompras u (some true) [a, b] = true ↔ u ≤ a + b := by
  simp [revisarCompras, ha, hb, a1, b1]
  exact decide_eq_true_iff

def compras : Hallazgo := {
  id := "COR-01"
  titulo := "Posible fraccionamiento de contrataciones"
  normas := [art .contrataciones 4, art .contrataciones 38, art .contrataciones 43, art .contrataciones 81]
  prueba := certificar ``indicio_agregado indicio_agregado
  supuesto := "Dos montos positivos de una necesidad común, ambos bajo un umbral inclusivo parametrizado. Revisar cuando el total lo alcance."
  vigencia := "Simulación sobre una copia histórica. El usuario del modelo debe acreditar modalidad, periodo, excepciones y umbral aplicables."
  antecedente := "Antecedente administrativo de fiscalización en Morales, Izabal. Sin condena judicial inferida."
  fuentes := ["https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=40"]
  entidades := ["Unidad compradora", "Contraloría General de Cuentas"]
  impacto := "El examen aislado de operaciones puede omitir un conjunto relevante. El cálculo no acredita delito ni intención."
  propuesta := "Vincular cada adquisición al plan anual, agrupar necesidades comparables y publicar la justificación de las excepciones."
}

end Guatemala.Auditoria
