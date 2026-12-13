import Guatemala

open Guatemala Guatemala.Auditoria

#print axioms evidencia_local
#print axioms sin_apoyo
#print axioms Electoral.coinciden_con_total_par
#print axioms Electoral.difieren_en_el_minimo_impar
#print axioms Antejuicio.sin_doble_mayoria
#print axioms Antejuicio.espera_iff
#print axioms Antejuicio.ejemplo_160
#print axioms Multa.interseccion
#print axioms Multa.discrepancia
#print axioms Jornada.diferencia_topes_diurnos
#print axioms sin_encabezado_iff
#print axioms unico_iff
#print axioms cita_de_candidata
#print axioms mutaciones

private def etiqueta : Resultado → String
  | .sinEncabezado => "sin encabezado"
  | .variasCoincidencias => "varias coincidencias"
  | .destinoMarcado => "destino marcado"
  | .unico => "único sin marca"

private def lugar (a : Articulo) : String := s!"{a.fuente.archivo}#L{a.linea}"

private def informe : IO String := do
  let mut filas := #["origen\tliteral\tdestino\tresultado\tcoincidencias"]
  for r in referencias do
    let some a := buscar r.origen | throw <| IO.userError "Origen ausente"
    let some d := entrada r.destino | throw <| IO.userError "Destino fuera del catálogo"
    let candidatos := candidatas r
    let enlaces := String.intercalate " | " (candidatos.map lugar)
    let estado := etiqueta (clasificar (candidatos.map Articulo.marca))
    let literal := r.literal.replace "\t" " "
    filas := filas.push s!"{a.fuente.archivo}#L{r.linea}\t{literal}\t{d.carpeta}\t{estado}\t{enlaces}"
  return String.intercalate "\n" filas.toList ++ "\n"

private def resumen : String := Id.run do
  let mut filas := #["carpeta\tmódulo\tarchivos\tencabezados\tcon_reglas\treglas\tremisiones\tcopia_lexifina\tincorporados_lexifina"]
  for e in catalogo do
    let rs := reglas.filter (·.origen.cita.ley == e.ley)
    let n := (rs.map (·.origen.cita)).eraseDups.length
    let m := (referencias.filter (·.origen.ley == e.ley)).length
    let origenes := (e.documentos.flatMap Documento.articulos).map Articulo.procedencia
    let copia := (origenes.filter (· == .copiaLexifina)).length
    let agregados := (origenes.filter (· == .incorporacionLexifina)).length
    filas := filas.push s!"{e.carpeta}\t{repr e.ley}\t{e.documentos.length}\t{e.encabezados}\t{n}\t{rs.length}\t{m}\t{copia}\t{agregados}"
  return String.intercalate "\n" filas.toList ++ "\n"

def main (args : List String) : IO Unit := do
  let tabla ← informe
  let exportar := args == ["--exportar"]
  if exportar then IO.FS.createDirAll "datos"
  for (ruta, valor) in [("datos/cobertura.tsv", resumen), ("datos/remisiones.tsv", tabla)] do
    if exportar then IO.FS.writeFile ruta valor
    else if (← IO.FS.readFile ruta).replace "\r\n" "\n" != valor then
      throw <| IO.userError s!"Desactualizado {ruta}. Regenerar con --exportar."
  let estados := referencias.map revisar
  for t in [Resultado.unico, .sinEncabezado, .variasCoincidencias, .destinoMarcado] do
    IO.println s!"{etiqueta t} = {(estados.filter (· == t)).length}"
