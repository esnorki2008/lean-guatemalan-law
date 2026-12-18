import Guatemala
import Std.Data.HashSet

open Guatemala

def comprobar (ok : Bool) (detalle : String) : IO Unit := do
  unless ok do throw (IO.userError detalle)

def verificarFuentes : IO Unit := do
  comprobar (catalogo.length == 90 && (catalogo.map Entrada.ley).eraseDups.length == 90)
    "Catálogo incompleto o duplicado"
  comprobar (documentos.length == 209 &&
    (documentos.map (·.fuente.archivo)).eraseDups.length == 209) "Documentos faltantes o repetidos"
  for e in catalogo do
    let items := e.documentos.flatMap Documento.articulos
    comprobar (items.length == e.encabezados && items.all (·.cita.ley == e.ley)) e.carpeta
    comprobar (reglas.any (·.origen.cita.ley == e.ley)) s!"Sin reglas en {e.carpeta}"
    comprobar (e.documentos.all (·.fuente.archivo.startsWith ("leyes/" ++ e.carpeta ++ "/")))
      s!"Carpeta incorrecta {e.carpeta}"
  for d in documentos do
    let s ← IO.FS.readFile d.fuente.archivo
    comprobar (s.replace "\r\n" "\n" == d.original) d.fuente.archivo
    let lineas := (s.splitOn "\n").toArray
    comprobar ((lineas.filter (·.startsWith "###### Artículo ")).size == d.partes.length)
      s!"Encabezados sin representar en {d.fuente.archivo}"
    for a in d.articulos do
      let cabecera := lineas[a.linea - 1]?.getD ""
      comprobar (cabecera.startsWith "###### Artículo " && a.texto.startsWith cabecera.trimAsciiEnd.toString)
        s!"{d.fuente.archivo} línea {a.linea}"
      comprobar ((buscar a.cita).map (·.texto) == some a.texto) s!"Índice por cita {repr a.cita}"
  let ids := articulos.map Articulo.cita
  comprobar (ids.length == 13013 && (Std.HashSet.ofList ids).size == ids.length)
    "Citas duplicadas o faltantes"
  for (ley, n) in [(.constitucion, 308), (.electoral, 277), (.amparo, 195),
                   (.pensamiento, 82), (.orden, 45), (.penal, 552), (.procesalPenal, 576),
                   (.trabajo, 436), (.comercio, 1059)] do
    comprobar ((ids.filter (·.ley == ley)).length == n) s!"Recuento de {repr ley}"
  let originales := articulos.filter fun a =>
    [Ley.constitucion, .electoral, .amparo, .pensamiento, .orden].contains a.cita.ley
  let activas := originales.filter (·.marca == .sinVerificar)
  comprobar (activas.length == 887) "Marcas de supresión o derogación"
  for a in originales do
    comprobar ((reglasDe a.cita).isEmpty == (a.marca != .sinVerificar)) s!"Cobertura {repr a.cita}"
  for r in reglas do
    comprobar ((buscar r.origen.cita).map (·.texto) == some r.origen.texto &&
      r.origen.marca == .sinVerificar && !r.objeto.isEmpty) s!"Regla {r.objeto}"
  let cubiertos := Std.HashSet.ofList (reglas.map (·.origen.cita))
  comprobar (lotes.length == 253 && reglas.length == 14268 && cubiertos.size == 10814)
    "Cambió el inventario. Revisar la cobertura por artículo y por instrumento."
  IO.println s!"{catalogo.length} entradas, {documentos.length} archivos reconstruidos, {ids.length} citas únicas, {reglas.length} reglas sobre {cubiertos.size} artículos."

def verificarConsultas : IO Unit := do
  let a := casoPartido .incluyePartidos true (some false)
  let b := casoPartido .soloOtrasEntidades true (some false)
  comprobar ((suspensionPartido a).estado == .adverso) "Alcance inclusivo"
  comprobar (suspensionPartido b == ⟨[Orden.art40.cita], [Constitucion.art139.cita]⟩)
    "Fuentes opuestas en una lectura"
  comprobar ((suspensionPartido b).estado == .conflicto) "Conflicto explícito"
  comprobar ((suspensionPartido (casoPartido .incluyePartidos true (some true))).estado == .conflicto)
    "Cooperación expresa"
  comprobar ((suspensionPartido (casoPartido .soloOtrasEntidades false)).estado == .favorable)
    "Sin identificar suspensión y afectación"
  comprobar ((suspensionPartido {}).estado == .indeterminado) "Caso vacío"
  comprobar ((tensiones reglas b).map Tension.objeto == ["suspenderFuncionamientoPartido"])
    "Detección de tensión"
  comprobar ((consultar reglas b .permite .prohibe "apelar").estado == .indeterminado)
    "El conflicto no genera una conclusión ajena"
  let medio : Caso := { hechos := ["emisionPensamiento", "emergencia", "organoPublicidad"] }
  let reincidente := { medio with hechos := "reincidenciaTrasAmonestacionArt35" :: medio.hechos }
  comprobar ((consultar reglas medio .permite .prohibe "censuraPrevia").estado == .adverso)
    "No presumir reincidencia"
  comprobar (consultar reglas reincidente .permite .prohibe "censuraPrevia" ==
    ⟨[Orden.art35.cita], [Constitucion.art35.cita, Pensamiento.art1.cita]⟩)
    "Conservar tres fuentes sin resolver vigencia ni jerarquía"
  let impreso : Nat → Caso := fun n =>
    { hechos := ["impreso", "contenidoLibro"], cantidades := [("paginas", n)] }
  for (n, libro, folleto) in [(4,false,false), (5,false,true), (99,false,true), (100,true,false)] do
    let c := impreso n
    comprobar (!(apoyos reglas c .afirma "libro").isEmpty == libro) s!"Libro de {n} páginas"
    comprobar (!(apoyos reglas c .afirma "folleto").isEmpty == folleto) s!"Folleto de {n} páginas"
  let medidas : Caso := { impreso 4 with cantidades := [("paginas", 4), ("paginas", 100)] }
  comprobar (apoyos reglas medidas .afirma "folleto").isEmpty "No mezclar mediciones"
  let peticion : Caso := { hechos := ["peticionAmparo", "procesoElectoral", "materiaElectoral"] }
  comprobar (apoyos reglas peticion .requiere "plazo5Dias").isEmpty "Excepciones desconocidas"
  let sinExcepciones : Caso :=
    { peticion with negativos := ["riesgoNormaInconstitucional", "violacionManifiestamentePosible"] }
  comprobar (apoyos reglas sinExcepciones .requiere "plazo5Dias" == [Amparo.art20.cita])
    "Plazo electoral"
  comprobar (apoyos reglas sinExcepciones .requiere "plazo30Dias").isEmpty "Plazos separados"
  let excepcion := { peticion with hechos := "riesgoNormaInconstitucional" :: peticion.hechos }
  comprobar (apoyos reglas excepcion .exime "plazoArt20" == [Amparo.art20.cita]) "Excepción"
  let limites := [(5000,100), (5001,200), (10000,200), (10001,400), (20000,400), (20001,600),
                  (50000,600), (50001,1000), (75000,1000), (75001,1250), (100000,1250), (100001,1500)]
  for (n, minimo) in limites do
    let c : Caso := { hechos := ["comiteCivico"], cantidades := [("empadronados", n)] }
    let objetos := ((reglasDe Electoral.art99.cita).filter (Regla.aplica c)).map Regla.objeto
    comprobar (objetos == [s!"minimo{minimo}Afiliados"]) s!"Umbral electoral {n}"
  let suspendida : Regla := ⟨Orden.art3, [], .permite, "prueba"⟩
  comprobar (!suspendida.aplica {}) "Derogación explícita"
  comprobar ((buscar ⟨.electoral, 205, .ter, false⟩).map Articulo.cita == some Electoral.art205Ter.cita)
    "Sufijo ter"
  comprobar ((buscar ⟨.electoral, 15, .bis, false⟩).map Articulo.cita == some Electoral.art15Bis.cita)
    "Sufijo bis"
  comprobar ((buscar ⟨.electoral, 205, .bis, false⟩).isNone) "No completar numeración ausente"
  comprobar (Constitucion.art1.cita != Constitucion.trans1.cita) "Numeración transitoria"
  comprobar ((buscarTexto "EXHIBICIÓN PERSONAL").contains Constitucion.art263.cita) "Búsqueda"
  comprobar ((Electoral.evaluarMayoria .primerEnteroSobreLaMitad 51 101).estado == .favorable)
    "Primer entero"
  comprobar ((Electoral.evaluarMayoria .mitadExactaMasUno 51 101).estado == .adverso)
    "Suma literal"
  comprobar ((Electoral.evaluarMayoria .mitadExactaMasUno 101 100).estado == .indeterminado)
    "Recuento inválido"
  for (dias, estado) in [([44], Estado.adverso), ([45], .favorable), ([60], .favorable),
                         ([61], .adverso), ([44,60], .conflicto), ([], .indeterminado)] do
    let c : Caso := { hechos := ["segundaEleccionPresidencial"],
                       cantidades := dias.map (fun n => ("diasDesdePrimera", n)) }
    let e := consultar reglas c .afirma .niega "dentroDePlazoSegundaEleccion"
    comprobar (e.estado == estado) s!"Días de segunda elección {repr dias}"
    if estado == .favorable then
      comprobar (e.favor == [Constitucion.art184.cita, Electoral.art201.cita]) "Concordancia entre leyes"
  IO.println "Consultas, conflictos, excepciones y límites verificados."

def verificarAmpliacion : IO Unit := do
  comprobar (Comercio.art1.cita != Comercio.art1Aparicion2.cita &&
    (buscarNumero .comercio 1).length == 2) "Dos apariciones del artículo 1"
  comprobar (Ninez.trans1.cita.transitoriasYFinales && !Ninez.art1.cita.transitoriasYFinales)
    "Transitorias de niñez"
  comprobar (Penal.art195Quater.cita.sufijo == .quater &&
    Penal.art303Quinquies.cita.sufijo == .quinquies) "Sufijos adicionales"
  comprobar ((buscarEnFuentes .transitoCompilado "Artículo 23.- Vía pública").any
    (·.archivo.endsWith "00-preambulo.md")) "Ley dentro del preámbulo"
  comprobar ((buscarNumero .transitoCompilado 83).isEmpty &&
    !(buscarEnFuentes .transitoCompilado "Artículo 83. Formato").isEmpty)
    "No inventar un encabezado para una sección incrustada"
  let caso : Caso := { negativos := ["sentenciaFirme"] }
  comprobar (apoyos reglas caso .prohibe "ejecutarPena" == []) "Excluir el código histórico"
  comprobar (apoyos reglas { caso with lecturas := ["historico1889"] } .prohibe "ejecutarPena" ==
    [Penal1889.art2.cita]) "Consulta histórica explícita"
  for q in [0:102] do
    let c : Caso := { hechos := ["compararEscalasConversionMulta"], cantidades := [("quetzalesPorDia", q)] }
    let e := consultar reglas c .afirma .niega "quetzalesPorDiaEnEscala"
    let esperado := if q < 1 || q > 100 then Estado.adverso
      else if q < 5 || q > 25 then Estado.conflicto else Estado.favorable
    comprobar (e.estado == esperado) s!"Escalas de conversión en Q{q}"
  let c : Caso := {
    hechos := ["penaFinalAceptacion", "condenaDelitoContraAdministracionPublica"]
    cantidades := [("mesesPrision", 60)] }
  comprobar ((consultar reglas c .permite .prohibe "conmutarPrision").estado == .adverso)
    "No presumir la lectura literal del art. 491 Sexies"
  let literal := { c with lecturas := ["conmutaLiteral491Sexies"] }
  comprobar ((consultar reglas literal .permite .prohibe "conmutarPrision").estado == .conflicto)
    "Lecturas opuestas sobre la conmuta"
  comprobar (referencias.any fun r => r.origen == AceptacionCargos.art2.cita &&
    r.destino == .penal && r.numero == 76) "No sustituir Penal por Procesal Penal"
  for r in referencias do
    let some art := buscar r.origen | throw (IO.userError "Remisión sin origen")
    let linea := (art.texto.splitOn "\n")[r.linea - art.linea]?.getD ""
    comprobar (r.linea >= art.linea && linea.contains r.literal) s!"Remisión sin literal {r.literal}"
  IO.println s!"{referencias.length} referencias comprobadas en origen. Pruebas adicionales superadas."

def verificarIncorporaciones : IO Unit := do
  let nuevas := articulos.filter (·.procedencia == .incorporacionLexifina)
  comprobar (nuevas.length == 121) "Artículos incorporados a los códigos"
  for (ley, n) in [(Ley.penal, 33), (.procesalPenal, 21), (.comercio, 45), (.trabajo, 22)] do
    comprobar ((nuevas.filter (·.cita.ley == ley)).length == n) s!"Procedencia en {repr ley}"
  comprobar ((articulos.filter (·.procedencia == .copiaLexifina)).length == 773)
    "Artículos de copias secundarias completas o parciales"
  comprobar (Penal.art274A.cita.sufijo == .letra 'A' &&
    Penal.art274G.cita.sufijo == .letra 'G' && ProcesalPenal.art25Quater.cita.sufijo == .quater)
    "Letras y Quater sin tilde"
  comprobar ((buscarNumero .turismo 18).length == 2 && (buscarNumero .turismo 19).length == 2)
    "Numeración reiterada de INGUAT"
  comprobar ((buscarNumero .canteras 1).isEmpty && Canteras.art11.procedencia == .copiaLexifina)
    "No inventar un encabezado de Canteras"
  let beneficio := fun (c : Caso) =>
    (consultar reglas c .permite .prohibe "beneficioArrestoDomiciliario264Bis").estado
  let base : Caso := { hechos := ["causanteAccidenteTransito"] }
  comprobar (beneficio base == .indeterminado) "No dar por descartadas las exclusiones"
  for e in exclusiones264Bis do
    comprobar (beneficio { base with hechos := e :: base.hechos } == .adverso) e
  let ordinario := { base with negativos := "transporteComercial264Bis" :: exclusiones264Bis }
  comprobar (beneficio ordinario == .favorable) "Ausencias explícitas"
  comprobar (beneficio { ordinario with hechos := "sinLicenciaVigente" :: base.hechos } == .conflicto)
    "Conservar datos contradictorios"
  let comercial : Caso := {
    hechos := "transporteComercial264Bis" :: base.hechos
    negativos := exclusiones264Bis }
  comprobar (beneficio comercial == .indeterminado) "Garantía desconocida"
  comprobar (beneficio { comercial with hechos := "garantiaCivilSuficienteAnteJuzgado" :: comercial.hechos }
    == .favorable) "Garantía acreditada"
  for (h, estado) in [(44, Estado.favorable), (45, .conflicto), (48, .conflicto), (49, .adverso)] do
    let c : Caso := {
      lecturas := ["compararTopesDiurnos102gY116PrimerParrafo"]
      cantidades := [("horasEfectivasSemanales", h)] }
    comprobar ((consultar reglas c .afirma .niega "dentroDeTopeSemanalDiurno").estado == estado)
      s!"Comparación de topes diurnos a las {h} horas"
  let cambio : Caso := { hechos := ["cambioDeCondicionesPactadas"] }
  let plazo := "notificarAlTitularCon45DiasDeAnticipacion"
  comprobar (apoyos reglas cambio .obliga plazo == []) "Excepciones del contrato desconocidas"
  let comun := { cambio with negativos := ["ajusteSolicitadoYAprobado", "medidaExcepcionalPorRiesgo"] }
  comprobar (apoyos reglas comun .obliga plazo == [TarjetasCredito.art5.cita]) "Aviso ordinario"
  let limite : Caso := { hechos := ["emisorModificaLimiteCredito"] }
  comprobar (apoyos reglas limite .obliga "comunicarCambioAlTitular" == [TarjetasCredito.art5.cita] &&
    apoyos reglas limite .requiere "verificacionPreviaCapacidadPago" == [TarjetasCredito.art6.cita])
    "El cambio de límite activa dos deberes con fuentes distintas"
  let solicitado : Caso := { hechos := "ajusteSolicitadoYAprobado" :: cambio.hechos }
  comprobar (apoyos reglas solicitado .obliga plazo == [] &&
    apoyos reglas solicitado .permite "notificarAntesDelPlazoOrdinario" == [TarjetasCredito.art5.cita])
    "Ajuste solicitado por el titular y aprobado por el emisor"
  let riesgo : Caso := { hechos := "medidaExcepcionalPorRiesgo" :: cambio.hechos }
  comprobar (apoyos reglas riesgo .obliga plazo == [] &&
    apoyos reglas riesgo .obliga "notificarInmediatamenteAlTitular" == [TarjetasCredito.art5.cita])
    "Aviso inmediato en el supuesto excepcional"
  IO.println "Procedencia, excepciones y umbrales de las nuevas copias verificados."

open Guatemala.Auditoria Guatemala.Vigencia Std.Time

def verificarVigencia : IO Unit := do
  comprobar (registro.length == 9 && (hallazgos.map (·.id)).eraseDups.length == 8 &&
    hallazgos.length == 8) "Controles y fichas sin duplicar"
  let _ ← tablaVigencia
  let _ ← tablaHallazgos corte
  comprobar ((porNorma Mineria.art20.cita).map (·.id) == ["CST-01"]) "Rastreo por artículo"
  for n in [19,20,21,24,27,75,81] do
    let some a := buscar (art .mineria n) | throw (IO.userError "Artículo minero ausente")
    comprobar (estadoEn (date("2008-06-19")) a == .sinVerificar &&
      estadoEn (date("2008-06-20")) a == .parcial) "Inicio del fallo general parcial"
  comprobar (estadoEn corte Mineria.art86 == .excluido &&
    estadoEn corte Mineria.art22 == .sinVerificar) "Baja previa y artículo sin revisar"
  comprobar (estadoTexto (registro ++ registro) corte Mineria.art20 == .ambiguo)
    "Eventos solapados requieren revisión"
  let plazo := { Reformas.decreto34 with hasta := some (date("2025-01-01")) }
  comprobar (plazo.cubre (date("2024-12-31")) && !plazo.cubre (date("2025-01-01")))
    "Fin exclusivo"
  comprobar (efectoGeneral (date("2024-02-28")) none == date("2024-02-29") &&
    efectoGeneral (date("2024-02-28")) (some (date("2023-12-20"))) == date("2023-12-20"))
    "Día siguiente y retroacción por publicación de la suspensión"
  let solicitud : Caso := { hechos := ["solicitudLicenciaExplotacionMinera"] }
  let silencio := { estudio20 with modo := Modo.permite, objeto := "aprobarPorSilencio" }
  let intento := { estudio20 with condiciones := [] }
  let rs := silencio :: intento :: reglas
  comprobar ((consultar rs solicitud .permite .prohibe silencio.objeto).estado == .favorable &&
    (consultarEn corte rs solicitud .permite .prohibe silencio.objeto).evidencia.estado == .indeterminado &&
    revisarRegla corte intento == .bloqueada) "La mutación no hereda el respaldo del estudio"
  comprobar ((consultarEn corte reglas solicitud .requiere .exime estudio20.objeto).evidencia.favor ==
    [Mineria.art20.cita]) "Se conserva la exigencia del estudio"
  let entidad : Caso := { hechos := ["organizacionPolitica"] }
  let anterior := { Reformas.exclusion82 with modo := Modo.afirma }
  let probar := fun d => consultarEn d [anterior] entidad .afirma .niega "aplicacionArt82"
  comprobar ((probar (date("2024-12-06"))).evidencia.estado == .indeterminado &&
    (probar (date("2024-12-07"))).evidencia.estado == .adverso &&
    (probar corte).fundamentos.length == 1 && revisarRegla corte anterior == .bloqueada &&
    (probar (corte.addDays 1)).evidencia.estado == .indeterminado)
    "Versión previa, reforma y límite de cobertura"
  comprobar (estadoEn corte { Mineria.art20 with marca := .derogado } == .marcaEditorial)
    "Una marca editorial exige verificación"
  IO.println "Fechas, fragmentos, versión reformada y trazabilidad verificados."

open Guatemala.Proteccion in
def verificarAuditoria : IO Unit := do
  comprobar (revisarCompras 100 (some true) [49,51] &&
    !revisarCompras 100 none [49,51] && !revisarCompras 100 (some true) [49,50] &&
    !revisarCompras 100 (some false) [60,60]) "Indicios de compras agrupadas"
  comprobar (demora 1 5 3 9 == 8 && demora 1 4 6 9 == 6 && demora 1 9 2 3 == 8)
    "Intervalos solapados, disjuntos y contenidos"
  comprobar (sinNuevaVotacion (Antejuicio.votar 160 106 54) 365 == .aDisposicionDelPleno)
    "El tiempo por sí solo no resuelve el antejuicio"
  for m in [59, 60, 61] do
    for l in [false, true] do
      let caso : Caso := {
        hechos := ["penaFinalAceptacion", "condenaDelitoContraAdministracionPublica"]
        cantidades := [("mesesPrision", m)]
        lecturas := if l then ["conmutaLiteral491Sexies"] else [] }
      let e := consultar reglas caso .permite .prohibe "conmutarPrision"
      comprobar (choqueConmuta m true true l == (e.estado == .conflicto))
        "La condición del choque debe coincidir con las reglas de la copia"
  let a := evaluar documental
  let b := evaluar contacto
  comprobar (a.respetarOrden && a.revisionIndependiente && a.diligencia == .sinCruceIdentificado &&
    b.respetarOrden && b.atenderRiesgoUrgente && b.evaluarViolencia &&
    b.diligencia == .posibleInterferencia && b.revisionIndependiente)
    "Distinguir actuaciones y preservar la atención urgente"
  for d in [Dato.desconocido, Dato.contradictorio] do
    comprobar ((evaluar {documental with ordenVigente := d}).diligencia == .aclararOrden &&
      (evaluar {documental with alcanzaDiligencia := d}).diligencia == .aclararOrden &&
      (evaluar {documental with requisitosProcesales := d}).diligencia == .verificarHabilitacion)
      "La información dudosa no despeja una restricción"
  comprobar ((evaluar {documental with riesgo := .contradictorio}).atenderRiesgoUrgente &&
    (evaluar {documental with indiciosDeViolencia := .si}).evaluarViolencia)
    "Una función pública no excluye violencia"
  IO.println "Ocho fichas y escenarios de revisión independiente verificados."

private def exigir {α : Type} (r : Except String α) : IO α :=
  match r with
  | .ok a => pure a
  | .error msg => throw (IO.userError msg)

private def rechazo {α : Type} : Except String α → Bool
  | .error _ => true
  | .ok _ => false

open Guatemala.Motor in
def verificarMotor : IO Unit := do
  let conjunto := Reformas.exclusion82 :: reglas
  exigir (validarReglas conjunto)
  comprobar (inventario conjunto == vocabulario &&
    (← IO.FS.readFile "datos/vocabulario.tsv").replace "\r\n" "\n" == vocabulario)
    "Revisar el inventario y recompilar el diccionario"
  for (rol, alias, canonico) in aliasEntrada do
    comprobar (!conocido rol alias && (← exigir (clave rol alias)).nombre == canonico)
      "Alias sin correspondencia o que tapa un término ya registrado"
  for k in enlaces do
    comprobar (conocido .hecho k && conocido .objeto k) s!"Enlace huérfano {k}"
  comprobar (rechazo (clave .hecho "sociedadAnomima") &&
    rechazo (clave .objeto "comercianteX") && rechazo (clave .cantidad "sociedadAnonima") &&
    rechazo (validar { negativos := ["municipalidadd"] }) &&
    rechazo (validar { lecturas := ["inventada"] }) &&
    rechazo (validarReglas [{ estudio20 with objeto := "estudioIimpacto" }]))
    "Los errores de clave o rol no pueden caer en indeterminado"
  let sociedad : Caso := { hechos := ["sociedad anónima"] }
  let socio ← exigir (preguntar reglas .documental sociedad .afirma .niega "comerciante")
  comprobar (socio.evidencia.favor == [Comercio.art3.cita] &&
    socio.rondas.flatten.any (·.origen.cita == Comercio.art10.cita))
    "Cadena de los arts. 10 y 3 de Comercio con alias"
  let conFecha ← exigir (preguntar reglas (.fechado corte) sociedad .afirma .niega "comerciante")
  comprobar (conFecha.rondas.isEmpty && conFecha.evidencia.estado == .indeterminado)
    "El control temporal también alcanza premisas intermedias"
  let entidad ← exigir (preguntar reglas (.fechado corte) { hechos := ["organizacionPolitica"] }
    .afirma .niega "aplicacionArt82")
  comprobar (entidad.evidencia.estado == .adverso &&
    entidad.control.any (fun x => x.evidencia == entidad.evidencia && x.fundamentos.length == 1))
    "Conservar fundamento de una regla reformada"
  let p : Caso := { hechos := ["reproduccionMecanicaDeIdeas", "paraFijarEnLugarPublico", "fijadoEnSitioPublico"] }
  let impreso ← exigir (preguntar reglas .documental p .afirma .niega "publicado")
  comprobar (impreso.evidencia.favor.contains Pensamiento.art4.cita &&
    impreso.rondas.map (fun t => t.map (·.objeto)) == [["impreso"], ["cartel"]])
    "Encadenamiento de tres artículos de Emisión del Pensamiento"
  let misma ← exigir (preguntar reglas.reverse .documental p .afirma .niega "publicado")
  comprobar (misma.evidencia == impreso.evidencia) "Cadena independiente del orden de los tres artículos"
  let x : Regla := ⟨Pensamiento.art2, [.hecho "cartel"], .afirma, "impreso"⟩
  let y : Regla := ⟨Pensamiento.art3, [.hecho "impreso"], .afirma, "cartel"⟩
  let ciclo := [x,y]
  comprobar ((cerrar ciclo {} []).rondas.isEmpty &&
    (cerrar ciclo { hechos := ["cartel"] } []).rondas.length == 1)
    "Los ciclos no se autojustifican y alcanzan punto fijo"
  let t := cerrar [y, {y with modo := Modo.niega}] { hechos := ["impreso"] } []
  comprobar (t.final.hechos.contains "cartel" && t.final.negativos.contains "cartel")
    "Evidencia contradictoria permanece"
  comprobar ((cerrar [{y with modo := Modo.requiere}] { hechos := ["impreso"] } []).rondas.isEmpty)
    "Un requisito no se infiere como hecho"
  for (hs, a, b, objeto, id) in [
      (["variosFallecidos", "imposibleProbarOrdenDeMuertes"], Modo.prohibe, Modo.permite,
       "alegarTransmisionEntreCofallecidos", Civil.art3.cita),
      (["personaIndividual","prestaServiciosAPatronoBajoRelacionLaboral","ejercicioDerechoLaboral"],
       .prohibe,.permite,"represaliaPorEjercicio", Trabajo.art10.cita),
      (["malPorNegligenciaEnAccionLicita"], .requiere,.exime,
       "punibilidadExpresaParaSancionarCulpa", Penal.art12.cita),
      (["procesado"], .obliga,.prohibe,"tratoComoInocente", ProcesalPenal.art14.cita)] do
    let r ← exigir (preguntar reglas .documental
      { hechos := hs, negativos := ["sentenciaFirmeResponsabilidad"] } a b objeto)
    comprobar (r.evidencia.favor.contains id) objeto
  let puede := fun n => apoyos reglas { hechos := ["conciertoParaDelito", "resolucionDeEjecutarlo"],
                                         cantidades := [("personasConcertadas", n)] } .afirma "conspiracionArt17"
  comprobar ((puede 1).isEmpty && puede 2 == [Penal.art17.cita]) "Mínimo de personas en la lectura penal"
  comprobar ((apoyos reglas { hechos := ["conyugesEnActividadMercantilConjunta"] }
    .afirma "comerciante").isEmpty) "Una excepción desconocida queda abierta"
  comprobar (!(indiciosTexto AceptacionCargos.art6).isEmpty &&
    !(indiciosTexto Trabajo.art151).isEmpty && (indiciosTexto { Trabajo.art151 with texto := "Texto limpio" }).isEmpty)
    "Señales de transcripción con control negativo"
  IO.println "Vocabulario, encadenamiento, ciclos, cinco códigos y alertas de texto verificados."

private def escenarioBase (xs : List Condicion) : Caso :=
  xs.foldl (fun c p => match p with
    | .hecho x => { c with hechos := x :: c.hechos }
    | .negativo x => { c with negativos := x :: c.negativos }
    | .minimo x n | .maximo x n | .intervalo x n _ =>
      { c with cantidades := (x,n) :: c.cantidades }
    | .lectura x => { c with lecturas := x :: c.lecturas }) {}

def verificarMutaciones (rs : List Regla) : IO Unit := do
  for r in rs do
    let prueba := escenarioBase r.condiciones
    let detalle := s!"{r.objeto} · {r.origen.fuente.archivo}#L{r.origen.linea}"
    comprobar (r.aplica prueba && apoyos [r] prueba r.modo r.objeto == [r.origen.cita]) detalle
    comprobar (!({ r with origen := { r.origen with marca := .derogado } } : Regla).aplica prueba &&
      !({ r with origen := { r.origen with marca := .suprimido } } : Regla).aplica prueba)
      s!"Una marca debe bloquear la regla {detalle}"
    for c in r.condiciones do
      comprobar (!r.aplica (escenarioBase (r.condiciones.erase c))) s!"Premisa redundante {detalle}"
      let ensayar := fun (x : String) (n : Nat) =>
        r.aplica { prueba with cantidades := (x,n) :: prueba.cantidades.filter (·.1 != x) }
      match c with
      | .minimo x n => comprobar (n == 0 || !ensayar x (n-1)) detalle
      | .maximo x n => comprobar (!ensayar x (n+1)) detalle
      | .intervalo x a b =>
        comprobar (ensayar x b && !ensayar x (b+1) && (a == 0 || !ensayar x (a-1))) detalle
      | _ => pure ()

def verificarAmpliacionDeReglas : IO Unit := do
  let inicio := fun (si no : List String) (d : Nat) =>
    (consultar reglas {
      hechos := "inicioAccesoInformacion" :: si
      negativos := no
      cantidades := [("diasDesdePublicacionOficialIntegra",d)] }
      .afirma .niega "umbralInicialAccesoInformacion").estado
  let excepcion := ["articulo6o68o72"]
  comprobar (inicio [] [] 180 == .indeterminado && inicio [] excepcion 179 == .adverso &&
    inicio [] excepcion 180 == .favorable && inicio excepcion [] 0 == .favorable &&
    inicio excepcion excepcion 0 == .conflicto) "Acceso a la Información Pública, art. 72"
  let votar := fun (veces meses : Nat) (descartado : Bool) =>
    consultar reglas {
      hechos := ["mismaEleccion"]
      negativos := if descartado then ["modificadorDeEscalaNoModelado"] else []
      cantidades := [("votosEmitidosPorElMismoVotante",veces), ("mesesPrisionPropuestos",meses)] }
      .afirma .niega "dentroDeEscalaBasicaPrision"
  comprobar ((votar 1 12 true).estado == .indeterminado &&
    (votar 2 12 false).estado == .indeterminado &&
    (votar 2 11 true).estado == .adverso && (votar 2 12 true).favor == [Penal.art407D.cita] &&
    (votar 2 60 true).estado == .favorable && (votar 2 61 true).estado == .adverso)
    "Código Penal, art. 407 D, intervalo en meses"
  let derogacion := fun (codigo : String) (n : Nat) =>
    apoyos reglas { hechos := [codigo], cantidades := [("numeroArticuloBase",n)] }
      .afirma "derogacionExpresa"
  comprobar (derogacion "destinoCivil" 229 == [Adopciones.art67.cita] &&
    derogacion "destinoCivil" 251 == [Adopciones.art67.cita] &&
    (derogacion "destinoCivil" 252).isEmpty && (derogacion "destinoComercio" 229).isEmpty)
    "Adopciones, art. 67, instrumento y límites"
  let remate := fun (hechos : List String) =>
    apoyos reglas {hechos := "bienAdquiridoJudicialOExtrajudicialmenteSinRelacionConSuFuncionamiento" :: hechos}
      .obliga "ofrecerloEnPublicaSubastaConformeAlReglamento"
  comprobar ((remate []).isEmpty &&
    remate ["vencioElBienioDesdeLaAdquisicionSinEnajenacion"] == [BancoGuatemala.trans71.cita])
    "Banco de Guatemala, art. 71, falta de enajenación en el bienio"
  let descuento := fun (d : Nat) =>
    apoyos reglas {
      hechos := ["pagoMultaDePoliciaDeTransitoNacionalOMunicipal"]
      cantidades := [("diaHabilSiguienteALaImposicion", d)] }
      .derecho "descuentoDeUnCuartoDelMontoDeLaMulta"
  comprobar ((descuento 0).isEmpty && descuento 1 == [TransitoCompilado.art189.cita] &&
    descuento 5 == [TransitoCompilado.art189.cita] && (descuento 6).isEmpty)
    "Reglamento de Tránsito, art. 189, días hábiles siguientes"
  let costa := fun (m : Nat) (ancho : Option Nat) =>
    apoyos reglas {
      hechos := ["arrendamientoReservaOceanicaParaViviendaYRecreacion"]
      cantidades := ("superficieMetrosCuadrados", m) ::
        ancho.toList.map (fun n => ("anchoSobreCostaMetros", n)) }
      .afirma "dentroDeLimitesDimensionales"
  comprobar ((costa 2000 none).isEmpty && costa 2000 (some 80) == [ReservasTerritoriales.art6.cita] &&
    (costa 2001 (some 80)).isEmpty && (costa 2000 (some 81)).isEmpty)
    "Reservas territoriales, art. 6, área y ancho simultáneos"

def verificarLotes : IO Unit := do
  for (nombre, rs) in lotes do
    comprobar (!rs.isEmpty && rs.all (fun r => !r.condiciones.isEmpty)) s!"Lote vacío o sin condiciones: {nombre}"
  verificarMutaciones (Reformas.exclusion82 :: reglas)
  IO.println s!"Pruebas de activación, marcas y premisas de {reglas.length} reglas y la versión fechada."
  let abandono := fun (h : Nat) =>
    consultar reglas { hechos := ["vehiculoEnViaPublica"], cantidades := [("horasEnViaPublica", h)] }
      .afirma .niega "vehiculoAbandonado"
  comprobar ((abandono 37).estado == .favorable && (abandono 36).estado == .indeterminado)
    "Abandono de vehículo: umbral de 36 horas (Ley de Tránsito, art. 35)"
  let cepo := fun (pago : Bool) =>
    consultar reglas { hechos := ["vehiculoConCepo"] ++ (if pago then ["pagoDeMultaGastosYCostos"] else [])
                       negativos := if pago then [] else ["pagoDeMultaGastosYCostos"] }
      .permite .prohibe "liberarCepo"
  comprobar ((cepo true).estado == .favorable && (cepo false).estado == .adverso)
    "Liberación del cepo (Ley de Tránsito, art. 34)"

def verificarDesarrollo : IO Unit := do
  comprobar (reglasDesarrollo.length == 403 &&
    (reglasDesarrollo.map (·.origen.cita)).eraseDups.length == 290) "Revisar el lote de desarrollo"
  comprobar (reglasDesarrollo.all (fun r => !r.condiciones.isEmpty)) "Falta premisa de desarrollo"
  let contrato : Caso := { hechos := ["convenioCrearObligacion", "consentimientoPartes", "pactadoConformeLey"]
                           cantidades := [("partesContrato",2)] }
  let civil := fun c => Motor.preguntar reglas .documental c .obliga .exime "cumplirLoConvenido"
  let falta ← exigir (civil contrato)
  let completo ← exigir (civil {contrato with negativos := ["formalidadEsencialPorLey"]})
  comprobar (falta.evidencia.estado == .indeterminado &&
    completo.rondas.flatten.map (·.origen.cita) == [Civil.art1517.cita,Civil.art1518.cita] &&
    completo.evidencia.favor == [Civil.art1519.cita]) "Cadena civil con excepción esencial"
  let vacaciones := fun n => Motor.preguntar reglas .documental
    { hechos := ["anioContinuoMismoPatrono"], cantidades := [("diasComputablesVacaciones", n)] }
    .derecho .prohibe "vacacionesQuinceDiasHabilesMinimo"
  comprobar ((← exigir (vacaciones 149)).evidencia.estado == .indeterminado &&
    (← exigir (vacaciones 150)).evidencia.favor == [Trabajo.art130.cita])
    "Días computables del año laboral"
  let conf ← exigir (Motor.preguntar reglas .documental
    { hechos := ["acreedorYDeudorMismoSujetoActivoTributario"] }
    .afirma .niega "extincionObligacionTributaria")
  comprobar (conf.evidencia.favor == [Tributario.art35.cita]) "Confusión tributaria"
  let dato ← exigir (Motor.preguntar reglas .documental
    { hechos := ["encuadreLegalExcepcion", "amenazaEfectivaInteres", "danoSuperaInteresPublico"]
      negativos := ["amenazaEfectivaInteres"] } .afirma .niega "pruebaDeDano")
  comprobar (dato.evidencia.estado == .conflicto) "La prueba de daño admite datos en conflicto"
  let riesgo : Caso := { hechos := ["licitacionPublica", "satisfaceBasesSegunJunta"]
                         cantidades := [("numeroOferentes", 1)] }
  comprobar ((apoyos reglas riesgo .permite "adjudicarAOferenteUnico").isEmpty)
    "Un único oferente que satisface las bases no prueba la conveniencia"
  let excepciones := ["tribunalInicialIncompetente", "noProsecucionPorDefectoPromocionOEjercicio",
    "juiciosDiferentesNoUnificables"]
  let persecucion := fun (positivos negativos : List String) =>
    consultar reglas {hechos := "segundaPersecucionMismoHecho" :: positivos, negativos}
      .permite .prohibe "nuevaPersecucionMismoHecho"
  comprobar ((persecucion [] excepciones).contra == [ProcesalPenal.art17.cita])
    "Persecución reiterada sin excepciones"
  for x in excepciones do
    comprobar ((persecucion [x] []).favor == [ProcesalPenal.art17.cita] &&
      (persecucion [] (excepciones.erase x)).estado == .indeterminado &&
      (persecucion [x] excepciones).estado == .conflicto) s!"Excepción de persecución {x}"
  let tramite ← exigir (Motor.preguntar reglas .documental
    { hechos := ["suspensionCondicionalPersecucion", "nuevoDelitoDurantePrueba"] }
    .afirma .niega "impidePorSiSolaSuspenderEjecucionPena")
  comprobar (tramite.evidencia.contra == [ProcesalPenal.art29.cita] &&
    tramite.rondas.flatten.any (·.objeto == "revocacionSuspension"))
    "Separar suspensión de la persecución y suspensión de la ejecución"
  let heredero : Caso := { hechos := ["delitoAccionPrivada", "muerteAgraviado",
    "accionIniciadaPorOfendido"], negativos := ["excepcionCodigoPenalSucesores"] }
  comprobar ((apoyos reglas heredero .afirma "extincionPersecucionPenal").isEmpty &&
    apoyos reglas heredero .permite "continuarAccionPorHerederosOSucesores" == [ProcesalPenal.art32.cita])
    "Revisar la continuación de la acción iniciada por el ofendido"


open Guatemala.Logica in
def verificarControles : IO Unit := do
  let ids := Std.HashSet.ofList (controles.map (·.origen.cita))
  comprobar (ids.size == 3922 && controles.length == 5487 &&
    (controles.filter (·.esRango)).length == 880) "Cobertura de controles a revisar"
  comprobar ((controlesDe Mineria.art20.cita).isEmpty &&
    (controlesDe DelincuenciaOrganizada.art82.cita).isEmpty)
    "No crear controles automáticos con las copias desplazadas"
  for c in controles do
    comprobar (c.trazable && c.simular {} == .insuficiente) c.ubicacion
    match c.lectura with
    | .rango u a b =>
      let valor := fun n => c.simular { alcance := .si, cantidad := some (u,n) }
      comprobar (valor a == .dentro && (a == 0 || valor (a-1) == .inferior)) c.ubicacion
      if let some fin := b then
        comprobar (valor fin == .dentro && valor (fin+1) == .superior) c.ubicacion
      let otra := if u == .horas then Unidad.meses else Unidad.horas
      comprobar (c.simular { alcance := .si, cantidad := some (otra,a) } == .unidadDistinta) c.ubicacion
    | .clausula m pre _ salvedad =>
      let s : Supuestos := { alcance := .si, condicion := .si, excepcion := .no }
      comprobar (c.simular s == contrastar m .desconocido) c.ubicacion
      if !pre.isEmpty then
        comprobar (c.simular {s with condicion := .desconocido} == .insuficiente &&
          c.simular {s with condicion := .no} == .fueraDeSupuesto) c.ubicacion
      if !salvedad.isEmpty then
        comprobar (c.simular {s with excepcion := .si} == .excepcion &&
          c.simular {s with excepcion := .desconocido} == .insuficiente) c.ubicacion
  let rangos := (controlesDe Penal.art285.cita).filter (·.esRango)
  comprobar (rangos.map (·.simular {alcance := .si, cantidad := some (.meses, 37)}) ==
    [.superior,.dentro]) "Escalas separadas del art. 285"
  let some prenda := (controlesDe Civil.art891.cita).head? | throw (IO.userError "Sin regla de prenda")
  comprobar (prenda.simular {alcance := .si, conductaRealizada := .si} == .insuficiente &&
    prenda.simular {alcance := .si, excepcion := .no, conductaRealizada := .si} == .posibleIncumplimiento)
    "Comprobar la salvedad textual antes de evaluar la conducta"
  IO.println s!"{controles.length} controles literales comprobados en {ids.size} artículos."

open Formalizacion in
def verificarFormalizaciones : IO Unit := do
  let base := Std.HashSet.ofList (reglas.map (·.origen.cita))
  let ids := Std.HashSet.ofList (fichas.map (·.origen.cita))
  let claves := Std.HashSet.ofList (fichas.map (·.clave))
  comprobar (ids.size == 2199 && fichas.length == ids.size && claves.size == ids.size &&
    articulos.length == base.size + ids.size) "Cohorte complementaria duplicada o incompleta"
  for a in articulos do
    match Formalizacion.buscar a.cita with
    | none => comprobar (base.contains a.cita) s!"Falta {a.fuente.archivo}#L{a.linea}"
    | some f =>
      comprobar (!base.contains a.cita && f.origen.linea == a.linea &&
        f.origen.fuente.archivo == a.fuente.archivo && f.origen.texto == a.texto) f.nombre
  for f in fichas do
    let tag := f.nombre
    comprobar (!f.efecto.isEmpty && f.tipo.bloqueo == f.bloqueada) tag
    if f.origen.cita.ley == .penal1889 then
      comprobar (f.historia == "historico1889") tag
    if f.bloqueada then
      comprobar (f.reglas.isEmpty && f.simular (escenarioBase f.premisas) == .bloqueo f.tipo) tag
      continue
    comprobar (!f.sujeto.isEmpty && !f.reglas.isEmpty && f.simular {} == .insuficiente &&
      (f.tipo == .limite) == !f.unidad.isEmpty) tag
    for r in f.reglas do
      let c := escenarioBase r.condiciones
      comprobar (r.origen.cita == f.origen.cita && (f.reglas.filter (Regla.aplica c)).length == 1 &&
        f.simular c == .conclusion r.modo f.objeto) tag
      comprobar (f.simular { c with lecturas := c.lecturas.erase f.clave } == .insuficiente &&
        f.simular { c with negativos := f.sujeto :: c.negativos } == .conflicto) tag
      if !f.historia.isEmpty then
        comprobar (f.simular { c with lecturas := [f.clave] } == .insuficiente) tag
      if !f.excepcion.isEmpty then
        comprobar (f.simular { c with negativos := [] } == .insuficiente &&
          f.simular { c with hechos := f.excepcion :: c.hechos, negativos := [] } == .excepcion &&
          f.simular { c with hechos := f.excepcion :: c.hechos } == .conflicto) tag
    if f.tipo == .limite then
      let c := escenarioBase f.premisas
      let evaluar := fun n => f.simular { c with cantidades := [(f.unidad,n)] }
      comprobar (evaluar f.inferior == .conclusion .afirma f.objeto &&
        (f.inferior == 0 || evaluar (f.inferior-1) == .conclusion .niega f.objeto) &&
        f.simular { c with cantidades := [("otra",f.inferior)] } == .insuficiente &&
        f.simular { c with cantidades := [(f.unidad,0),(f.unidad,1)] } == .conflicto) tag
      if let some b := f.superior then
        comprobar (evaluar b == .conclusion .afirma f.objeto &&
          evaluar (b+1) == .conclusion .niega f.objeto) tag
  verificarMutaciones reglasHipoteticas
  let obtener : Articulo → IO Ficha := fun a =>
    match Formalizacion.buscar a.cita with
    | none => throw (IO.userError "Sin ficha")
    | some f => pure f
  let amnistia ← obtener Penal1889.art106
  comprobar (amnistia.sujeto == "amnistía" && amnistia.efecto.contains "extinción") amnistia.nombre
  for (a,clave) in [(Civil.art407,"historicoRegistroCivil"),
                     (ActualizacionTributaria.art133,"historicoAduanas2012"),
                     (ProcesalPenal.art530,"historicoDefensaPenal")] do
    let f ← obtener a
    comprobar (f.historia == clave && (reglasDe a.cita).isEmpty) f.nombre
  let derogado ← obtener OrganismoLegislativo.art134
  comprobar (derogado.tipo == .derogado) derogado.nombre
  for a in [OrganismoJudicial.art165, ReservasTerritoriales.art19, ReglamentoPresupuesto.trans93] do
    let f ← obtener a
    comprobar (f.tipo == .incompleto) f.nombre
  IO.println s!"{ids.size} fichas, {(fichas.filter (·.bloqueada)).length} bloqueos, {reglasHipoteticas.length} reglas hipotéticas comprobadas."

def verificarRevision : IO Unit := do
  let ids := Std.HashSet.ofList (reglasRevisadas.map (·.origen.cita))
  comprobar (ids.size == 525 && reglasRevisadas.length == 1192 &&
    reglasRevisadas.all (fun r => !r.condiciones.isEmpty &&
      !Motor.enlaces.contains r.objeto &&
      r.condiciones.all (fun c => match c with
        | .lectura _ => false
        | _ => true))) "Cambió la selección documental"
  for r in reglasRevisadas do
    let c := escenarioBase r.condiciones
    comprobar (!r.aplica {} && (Formalizacion.buscar r.origen.cita).isNone &&
      !Vigencia.admitir Vigencia.corte r) r.objeto
    let _ ← exigir (Motor.validar c)
    let _ ← exigir (Motor.clave .objeto r.objeto)
  let plazo := fun (a : Articulo) (hs ns : List String) (unidad objeto : String) (n : Nat) =>
    (consultar (reglasDe a.cita) { hechos := hs, negativos := ns, cantidades := [(unidad,n)] }
      .afirma .niega objeto).estado
  let grave := "faltaGraveCarreraJudicial"
  let gravisima := "faltaGravisimaCarreraJudicial"
  for (falta,otra,n) in [(grave,gravisima,20),(gravisima,grave,90)] do
    let caso := plazo CarreraJudicial.art45 ["suspensionSinGoceJuezOMagistrado",falta]
    let objeto := "cumpleMaximoDiasSuspensionJudicial" ++ toString n
    let limite := caso [otra] "diasSuspensionJudicial" objeto
    comprobar (limite n == .favorable && limite (n+1) == .adverso &&
      caso [] "diasSuspensionJudicial" objeto n == .indeterminado &&
      caso [otra] "horasSuspensionJudicial" objeto n == .indeterminado) falta
  let reglamento := fun hs => plazo Probidad.trans31 hs [] "diasDesdeVigenciaProbidad"
    "cumpleMaximoDiasDesdeVigenciaProbidad45"
  comprobar (reglamento ["emisionReglamentoProbidad"] 45 == .favorable &&
    reglamento ["emisionReglamentoProbidad"] 46 == .adverso &&
    reglamento ["declaracionJuradaPatrimonial"] 45 == .indeterminado)
    "Probidad, art. 31, el término solo corresponde al reglamento"
  let tope := fun (via : String) (pesado : Bool) (vel : Nat) =>
    let c : Caso := { hechos := [via] ++ (if pesado then ["vehiculoPesadoOConRemolque"] else []),
                       negativos := ["limiteEspecificoSenalizado"] ++
                         (if pesado then [] else ["vehiculoPesadoOConRemolque"]),
                       cantidades := [("velocidadKmH",vel)] }
    (consultar (reglasDe TransitoCompilado.art112.cita) c .afirma .niega
      "cumpleMaximoGenericoUrbano").estado
  for (via,n) in [("autopistaUrbana",90),("viaRapidaUrbana",80),("arteriaPrincipalUrbana",60),
                  ("arteriaSecundariaUrbana",50),("caminoOViaLocalUrbana",40),
                  ("viaResidencialControladaOZonaEscolarUrbana",30)] do
    for pesado in [false,true] do
      let v := if pesado then n-10 else n
      comprobar (tope via pesado v == .favorable && tope via pesado (v+1) == .adverso) via
  let c : Caso := { hechos := ["autopistaUrbana"], cantidades := [("velocidadKmH",90)],
                    negativos := ["vehiculoPesadoOConRemolque"] }
  let general := fun (caso : Caso) => (consultar reglas caso .afirma .niega "cumpleMaximoGenericoUrbano").estado
  comprobar (general c == .indeterminado &&
    general { c with hechos := "limiteEspecificoSenalizado" :: c.hechos } == .indeterminado &&
    general { c with negativos := ["limiteEspecificoSenalizado"] } == .indeterminado)
    "Reglamento de Tránsito, arts. 111 y 112, señalización y clase de vehículo"
  let laboral := fun (h : Nat) (ns : List String) =>
    apoyos reglas {
      hechos := ["tribunalConciliacion"], negativos := ns,
      cantidades := [("horasDesdeNoAceptacion",h)] } .permite "repetirProcedimientoTrabajo385"
  let ns := ["recomendacionesAceptadas","procedimiento385YaRepetido"]
  comprobar (laboral 48 ns == [Trabajo.art387.cita] && (laboral 49 ns).isEmpty &&
    (laboral 48 ["recomendacionesAceptadas"]).isEmpty &&
    (laboral 48 ["procedimiento385YaRepetido"]).isEmpty) "Trabajo, art. 387, única repetición"
  let cierre ← exigir (Motor.preguntar reglas .documental
    { hechos := ["tribunalConciliacion","procedimiento385YaRepetido"], negativos := ["exitoRepeticion385"] }
    .obliga .exime "concluirDefinitivamenteIntervencionConciliatoria")
  comprobar (cierre.evidencia.favor == [Trabajo.art387.cita]) "Trabajo, art. 387, cierre"
  comprobar ((reglasDe Trabajo.art381.cita).length == 3 &&
    (reglasDe ProcesalCivilMercantil.art499.cita).isEmpty &&
    (reglasDe TransitoCompilado.art48.cita).isEmpty) "Reservas documentales"
  let principios := reglasDe AccesoInformacion.art3.cita
  comprobar (principios.length > 1 && principios.all (fun r => r.modo == .afirma &&
    r.aplica { hechos := ["principiosLeyAccesoInformacion"] }))
    "Acceso a la Información, art. 3, lista de principios"
  IO.println s!"{reglasRevisadas.length} reglas revisadas en {ids.size} artículos del motor documental."

def main : IO Unit := do
  verificarRevision
  verificarFormalizaciones
  verificarDesarrollo
  verificarLotes
  verificarAmpliacionDeReglas
  verificarControles
  verificarMotor
  verificarVigencia
  verificarAuditoria
  verificarFuentes
  verificarConsultas
  verificarAmpliacion
  verificarIncorporaciones
