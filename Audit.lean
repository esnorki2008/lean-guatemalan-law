import Guatemala

open Guatemala Guatemala.Auditoria

#print axioms Formalizacion.bloqueo_absoluto
#print axioms Formalizacion.sin_aceptar
#print axioms Formalizacion.historico_aislado
#print axioms Formalizacion.conclusion_con_regla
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
#print axioms Vigencia.retroaccion
#print axioms Vigencia.sin_respaldo
#print axioms Vigencia.fragmento_excluido
#print axioms reforma_no_anticipada
#print axioms espera_sin_plazo
#print axioms choque_conmuta_iff
#print axioms indicio_agregado
#print axioms demora_solapada
#print axioms Proteccion.denuncia_sola
#print axioms Proteccion.concurrencia
#print axioms Proteccion.habilitacion_necesaria
#print axioms Motor.paso_justificado
#print axioms Motor.persistencia
#print axioms Motor.cerrar
#print axioms Motor.fechado_con_respaldo
#print axioms Logica.intervalo_iff
#print axioms Logica.rango_abierto
#print axioms Logica.sin_alcance
#print axioms Logica.salvedad_pendiente
#print axioms Logica.facultad_no_obliga

private def etiqueta : Resultado → String
  | .sinEncabezado => "sin encabezado"
  | .variasCoincidencias => "varias coincidencias"
  | .destinoMarcado => "destino marcado"
  | .unico => "único sin marca"

private def lugar (a : Articulo) : String := s!"{a.fuente.archivo}#L{a.linea}"

/-- Una fila por cita, sin fusionar sufijos, repeticiones o transitorios.
    Las alertas textuales sirven para priorizar el cotejo, sin decidir vigencia. -/
private def detalleArticulos : String := Id.run do
  let mut cantidades : Std.HashMap Cita Nat := {}
  for r in reglas do
    let k := r.origen.cita
    cantidades := cantidades.insert k (cantidades.getD k 0 + 1)
  let mut filas := #["origen\tencabezado\treglas\tcontroles\testado\talertas"]
  for a in articulos do
    let n := cantidades.getD a.cita 0
    let m := (Logica.controlesDe a.cita).length
    let estado := if n > 0 then "con regla"
      else if a.marca == .suprimido then "suprimido"
      else if a.marca == .derogado then "derogado"
      else if a.cita.ley == .penal1889 then "histórico 1889"
      else if m > 0 then "solo candidato"
      else "sin regla ni candidato"
    let rotulo := ((a.texto.splitOn "\n").headD "").drop 7
    let t := a.texto.toLower
    let marcas := ["derogad", "inconstitucional", "se suprime", "suspendido provisionalmente"].filter
      (fun s => t.contains s)
    let avisos := String.intercalate " | " (marcas ++ indiciosTexto a)
    let avisos := if avisos.isEmpty then "—" else avisos
    filas := filas.push s!"{lugar a}\t{rotulo.toString.replace "\t" " "}\t{n}\t{m}\t{estado}\t{avisos}"
  return String.intercalate "\n" filas.toList ++ "\n"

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
  let mut filas := #["carpeta\tmódulo\tarchivos\tencabezados\tcon_reglas\treglas\tremisiones\tcopia_lexifina\tincorporados_lexifina\tcon_controles\tcláusulas\trangos\tcon_ambos\tunión\tsin_regla_ni_control\thipotesis\tbloqueos\tsin_ficha_ni_regla"]
  for e in catalogo do
    let rs := reglas.filter (·.origen.cita.ley == e.ley)
    let citas := Std.HashSet.ofList (rs.map (·.origen.cita))
    let n := citas.size
    let m := (referencias.filter (·.origen.ley == e.ley)).length
    let origenes := (e.documentos.flatMap Documento.articulos).map Articulo.procedencia
    let copia := (origenes.filter (· == .copiaLexifina)).length
    let agregados := (origenes.filter (· == .incorporacionLexifina)).length
    let cs := (e.documentos.flatMap Documento.articulos).flatMap (Logica.controlesDe ·.cita)
    let ids := Std.HashSet.ofList (cs.map (·.origen.cita))
    let ambos := (ids.toList.filter citas.contains).length
    let total := n + ids.size - ambos
    let fs := (e.documentos.flatMap Documento.articulos).filterMap (Formalizacion.buscar ·.cita)
    let bloqueos := (fs.filter (·.bloqueada)).length
    let rangos := (cs.filter (·.esRango)).length
    filas := filas.push s!"{e.carpeta}\t{repr e.ley}\t{e.documentos.length}\t{e.encabezados}\t{n}\t{rs.length}\t{m}\t{copia}\t{agregados}\t{ids.size}\t{cs.length-rangos}\t{rangos}\t{ambos}\t{total}\t{e.encabezados-total}\t{fs.length-bloqueos}\t{bloqueos}\t{e.encabezados-n-fs.length}"
  return String.intercalate "\n" filas.toList ++ "\n"

def main (args : List String) : IO Unit := do
  let inventariadas := Reformas.exclusion82 :: reglas
  if let .error e := Motor.validarReglas inventariadas then throw (IO.userError e)
  unless Motor.inventario inventariadas == Motor.vocabulario &&
      (← IO.FS.readFile "datos/vocabulario.tsv").replace "\r\n" "\n" == Motor.vocabulario do
    throw (IO.userError "Revisar diferencias con datos/vocabulario.tsv")
  let tabla ← informe
  let cambios ← tablaVigencia
  let fichas ← tablaHallazgos Vigencia.corte
  let exportar := args == ["--exportar"]
  if exportar then IO.FS.createDirAll "datos"
  for (ruta, valor) in [("datos/cobertura.tsv", resumen), ("datos/articulos.tsv", detalleArticulos),
      ("datos/formalizaciones.tsv", Formalizacion.tabla), ("datos/remisiones.tsv", tabla),
      ("datos/vigencia.tsv", cambios), ("datos/hallazgos.tsv", fichas),
      ("datos/alertas-texto.tsv", tablaTexto reglas), ("datos/controles.tsv", Logica.tablaControles)] do
    if exportar then IO.FS.writeFile ruta valor
    else if (← IO.FS.readFile ruta).replace "\r\n" "\n" != valor then
      throw <| IO.userError s!"Desactualizado {ruta}. Regenerar con --exportar."
  IO.println s!"{Formalizacion.fichas.length} fichas complementarias, {Formalizacion.reglasHipoteticas.length} reglas hipotéticas."
  let estados := referencias.map revisar
  IO.println s!"{hallazgos.length} fichas y {Vigencia.registro.length} controles de vigencia."
  for t in [Resultado.unico, .sinEncabezado, .variasCoincidencias, .destinoMarcado] do
    IO.println s!"{etiqueta t} = {(estados.filter (· == t)).length}"
