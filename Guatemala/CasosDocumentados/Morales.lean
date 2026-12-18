import Guatemala.Auditoria.Corrupcion

namespace Guatemala.Morales

/- Contraloría General de Cuentas, Municipalidad de Morales, ejercicio 2012,
   pp. 29–32. Programa 13, renglón 262, 15 de agosto. Véase AUDITORIA.md.
   Esta selección de cuatro facturas ilustra el filtro, no todo el hallazgo. -/

/-- Número de factura e importe con IVA en centavos. -/
def facturas : List (Nat × Nat) :=
  [(2586, 5_327_031), (2587, 6_138_500), (2588, 3_100_500), (2589, 4_526_000)]

def importes := facturas.map Prod.snd

/-- Primer centavo que excede Q90,000 según el criterio del informe, p. 30. -/
def umbral : Nat := 90_000 * 100 + 1

def alerta (mismaNecesidad : Option Bool) : Bool :=
  Auditoria.revisarCompras umbral mismaNecesidad importes

#guard importes.sum == 19_092_031
#guard alerta (some true)
#guard !alerta (some false)
#guard !alerta none
#guard !Auditoria.revisarCompras umbral (some true) [4_500_000, 4_500_000]
#guard Auditoria.revisarCompras umbral (some true) [4_500_000, 4_500_001]

end Guatemala.Morales
