import Guatemala
import Guatemala.Motor.Inventario

/-- No modifica el diccionario aprobado. El archivo de propuesta es descartable. -/
def main : IO Unit := do
  IO.FS.writeFile ".lake/vocabulario.propuesto.tsv"
    (Guatemala.Motor.inventario (Guatemala.Reformas.exclusion82 :: Guatemala.reglas))
