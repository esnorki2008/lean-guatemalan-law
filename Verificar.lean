import Guatemala
import Std.Data.HashSet

open Guatemala

def comprobar (ok : Bool) (detalle : String) : IO Unit := do
  unless ok do throw (IO.userError detalle)

def verificarFuentes : IO Unit := do
  comprobar (catalogo.length == 89 && (catalogo.map Entrada.ley).eraseDups.length == 89)
    "Catálogo incompleto o duplicado"
  comprobar (documentos.length == 208 &&
    (documentos.map (·.fuente.archivo)).eraseDups.length == 208) "Documentos faltantes o repetidos"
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
  comprobar (ids.length == 12960 && (Std.HashSet.ofList ids).size == ids.length)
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

def main : IO Unit := do
  verificarFuentes
  verificarConsultas
  verificarAmpliacion
  verificarIncorporaciones
