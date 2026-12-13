import Guatemala.Textos.Pensamiento

namespace Guatemala.Pensamiento

/- Lecturas parciales. Cada fila enlaza una consecuencia con su artículo fuente.
   Las condiciones de una fila se evalúan en conjunción para el mismo caso. -/

private def grupo1 : List Regla := [
  ⟨art1, [.hecho "emisionPensamiento"], .prohibe, "exigirFianza"⟩,
  ⟨art1, [.hecho "emisionPensamiento"], .prohibe, "censuraPrevia"⟩,
  ⟨art2, [.hecho "reproduccionMecanicaDeIdeas"], .afirma, "impreso"⟩,
  ⟨art2, [.hecho "representacionIdeasParaPublico"], .afirma, "equiparadoAImpreso"⟩,
  ⟨art3, [.hecho "impreso", .hecho "contenidoLibro", .minimo "paginas" 100], .afirma, "libro"⟩,
  ⟨art3, [.hecho "impreso", .hecho "contenidoLibro", .intervalo "paginas" 5 99], .afirma, "folleto"⟩,
  ⟨art3, [.hecho "impreso", .hecho "edicionYCirculacionOcasionales", .intervalo "paginas" 1 4], .afirma, "hojaSuelta"⟩,
  ⟨art3, [.hecho "impreso", .hecho "paraFijarEnLugarPublico"], .afirma, "cartel"⟩,
  ⟨art3, [.hecho "impreso", .hecho "serieRegular", .hecho "nombreConstante", .hecho "difusionPublicaInformativa"], .afirma, "periodico"⟩,
  ⟨art4, [.hecho "impreso", .minimo "ejemplaresFuera" 6], .afirma, "publicado"⟩,
  ⟨art4, [.hecho "cartel", .hecho "fijadoEnSitioPublico"], .afirma, "publicado"⟩,
  ⟨art5, [.hecho "periodista"], .derecho, "accesoFuentes"⟩,
  ⟨art6, [.hecho "establecimientoTipografico", .hecho "obraNoPeriodicaPublicada"], .obliga, "remitirEjemplaresEnTresDias"⟩,
  ⟨art7, [.hecho "impreso"], .obliga, "incluirPieResponsableLugarYFecha"⟩,
  ⟨art7, [.hecho "publicacion", .negativo "pieImprenta"], .afirma, "clandestina"⟩,
  ⟨art7, [.hecho "publicacion", .hecho "pieSuplantado"], .afirma, "clandestina"⟩,
  ⟨art8, [.hecho "publicacionClandestina"], .afirma, "responsabilidadSolidariaAutorEditor"⟩,
  ⟨art9, [.hecho "medioTrataPoliticaNacional"], .requiere, "empresarioDirectorYJefeGuatemaltecos"⟩,
  ⟨art10, [.hecho "escrito"], .requiere, "firmaAutor"⟩,
  ⟨art11, [.hecho "actoLeyPensamiento"], .permite, "directorRepresentaMedio"⟩,
  ⟨art12, [.hecho "originalPeriodisticoPublicado"], .obliga, "conservarSeisMeses"⟩,
  ⟨art12, [.hecho "originalPeriodisticoPublicado", .negativo "consentimientoAutor", .negativo "requerimientoJuicioImprenta", .negativo "defensaDirectorOEditor"], .prohibe, "exhibirOExtraer"⟩]

private def grupo2 : List Regla := [
  ⟨art13, [], .prohibe, "congelarPapelPrensa"⟩,
  ⟨art14, [.hecho "editorialRadiodifusion", .hecho "cumpleFomentoIndustrial"], .derecho, "beneficiosFomento"⟩,
  ⟨art15, [.hecho "expresionPorRadio"], .afirma, "radiodifusion"⟩,
  ⟨art16, [.hecho "radioperiodico"], .afirma, "radiodifusion"⟩,
  ⟨art17, [.hecho "transmisionRadialDeIdeasDelOrador"], .afirma, "discurso"⟩,
  ⟨art18, [.hecho "disertacionDoctrinalOCultural"], .afirma, "conferencia"⟩,
  ⟨art19, [.hecho "radiodifusion", .minimo "testigosIdoneos" 2, .hecho "receptoresDistintos"], .afirma, "publicado"⟩,
  ⟨art20, [.hecho "estacionRadio", .hecho "textoTransmitido", .negativo "comentarioBreveOIntervencionRegularLocutor"], .obliga, "exigirLecturaFielSalvoDiccion"⟩,
  ⟨art21, [.hecho "textoRadioConPosibleResponsabilidad"], .requiere, "firmaOIdentificacionAutor"⟩,
  ⟨art22, [.hecho "respuestaRadialArt22"], .obliga, "transmitirRespuesta"⟩,
  ⟨art23, [.hecho "autorIdentificadoCapaz", .hecho "radiodifusionPropia"], .afirma, "responsabilidadPersonalAutor"⟩,
  ⟨art24, [.hecho "seConsideraOfendidoRadio"], .obliga, "facilitarAccesoArchivoRadial"⟩,
  ⟨art25, [.hecho "television", .negativo "diferenciableRacionalmente"], .afirma, "aplicaLeyPensamiento"⟩,
  ⟨art26, [.hecho "incumplimientoArt24"], .afirma, "arrestoMenorConmutableHastaDosMeses"⟩,
  ⟨art27, [], .prohibe, "perseguirPorOpiniones"⟩,
  ⟨art28, [.hecho "abusoEnumeradoArt28"], .permite, "juicioJurado"⟩,
  ⟨art29, [.hecho "impreso", .hecho "delitoArt122Inciso8"], .afirma, "traicionSegunArt29"⟩,
  ⟨art30, [.hecho "escritoIncitaFuerzaParaImpedirLey"], .afirma, "sedicioso"⟩,
  ⟨art31, [.hecho "impresoOfendePudorPublico"], .afirma, "faltaMoral"⟩,
  ⟨art32, [.hecho "impresoInvadeIntimidadParaExhibir"], .afirma, "faltaRespetoVidaPrivada"⟩,
  ⟨art33, [.hecho "publicacionImputacionFalsaDelitoDeOficio"], .afirma, "publicacionCalumniosa"⟩,
  ⟨art34, [.hecho "publicacionAtacaHonra"], .afirma, "publicacionInjuriosa"⟩]

private def grupo3 : List Regla := [
  ⟨art35, [.hecho "ataqueFuncionarioPorActosPuramenteOficiales"], .niega, "delitoCalumniaOInjuria"⟩,
  ⟨art36, [.hecho "formulaSeDice"], .afirma, "afirmacionDeHechos"⟩,
  ⟨art37, [.hecho "periodico", .hecho "respuestaAludidoDirectoYPersonal"], .obliga, "publicarRespuesta"⟩,
  ⟨art38, [.hecho "respuestaPrensa"], .requiere, "ceñirseAHechosODesvanecerCargos"⟩,
  ⟨art39, [.hecho "respuestaProcedente"], .obliga, "insertarGratisMismaPaginaColumnaYTipo"⟩,
  ⟨art40, [.hecho "respuestaProcedente"], .prohibe, "intercalarComentarios"⟩,
  ⟨art41, [.hecho "respuestaPrensa"], .requiere, "extensionHastaDoble"⟩,
  ⟨art42, [.hecho "respuestaPrensa", .minimo "columnas" 2], .permite, "publicarPorPartesDeUnaColumnaOMas"⟩,
  ⟨art43, [.hecho "ofendidoImpedido", .hecho "conyuge"], .permite, "ejercerRectificacion"⟩,
  ⟨art44, [.hecho "periodicoIncurrioEnInjuria", .hecho "rectificacionSolicitada"], .obliga, "publicarRectificacion"⟩,
  ⟨art45, [.hecho "prescripcionLeyPensamiento"], .afirma, "rigeCodigoPenal"⟩,
  ⟨art46, [.hecho "rectificacionGobiernoExtranjero"], .afirma, "rigenTratadosSuscritosYRatif"⟩,
  ⟨art47, [.hecho "incumplimientoArt37"], .permite, "ofendidoAcudeJuezPaz"⟩,
  ⟨art48, [.hecho "delitoEmisionPorMedioDifusion"], .afirma, "competenciaPrivativaJurado"⟩,
  ⟨art49, [.hecho "departamentoGuatemala"], .requiere, "eleccion21Jurados"⟩,
  ⟨art50, [.hecho "nominaJurados"], .obliga, "enviarCorteSupremaEnMarzo"⟩,
  ⟨art51, [.hecho "jurado"], .afirma, "periodoUnAño"⟩,
  ⟨art52, [.hecho "cargoJurado"], .afirma, "honorificoYObligatorio"⟩,
  ⟨art53, [.hecho "acusacionImpreso"], .requiere, "escritoJuezPrimeraInstancia"⟩,
  ⟨art54, [.hecho "escritoAcusacion"], .requiere, "designarJuez"⟩,
  ⟨art54, [.hecho "escritoAcusacion"], .requiere, "nombrarAcusadorYAcusado"⟩,
  ⟨art55, [.hecho "juicioImprenta"], .obliga, "citarEn48HorasParaSorteoDeCinco"⟩]

private def grupo4 : List Regla := [
  ⟨art56, [.hecho "jurado", .hecho "impedimentoJustificado"], .obliga, "informarJuezPorEscrito"⟩,
  ⟨art57, [.hecho "recusacionJurado"], .requiere, "escritoConCausa"⟩,
  ⟨art58, [.hecho "sustitucionJuradoPorRecusacion"], .obliga, "sortearReemplazo"⟩,
  ⟨art59, [.hecho "autorCompareceAntesVeredicto"], .obliga, "continuarContraAutorConDefensa"⟩,
  ⟨art60, [.hecho "autorNiegaFirma"], .obliga, "darSeisDiasPrueba"⟩,
  ⟨art61, [.hecho "juradoSorteado"], .obliga, "citarParaJuramentoYOrganizacion"⟩,
  ⟨art62, [.hecho "tribunalOrganizado"], .obliga, "señalarVistaEnTresDias"⟩,
  ⟨art63, [.hecho "vistaImprenta"], .afirma, "publica"⟩,
  ⟨art64, [.hecho "finVistaImprenta"], .obliga, "deliberarEnSecreto"⟩,
  ⟨art64, [.hecho "finVistaImprenta"], .requiere, "mayoriaAbsoluta"⟩,
  ⟨art65, [.hecho "juradoImprenta"], .obliga, "limitarDeclaracionADelitoOFalta"⟩,
  ⟨art66, [.hecho "veredictoJurado"], .requiere, "actaFirmadaPorTodos"⟩,
  ⟨art67, [.hecho "veredictoAbsolutorio"], .obliga, "sobreseerEnElActo"⟩,
  ⟨art68, [.hecho "falloJuezImprenta", .maximo "horasDesdeEmision" 48], .permite, "apelar"⟩,
  ⟨art69, [.hecho "apelacionImprenta"], .obliga, "remitirAutosSala"⟩,
  ⟨art70, [.hecho "falloSalaImprenta"], .niega, "admiteRecurso"⟩,
  ⟨art71, [.hecho "denunciaFuncionarioPorActosPuramenteOficiales", .hecho "solicitudInteresado"], .afirma, "competenciaTribunalHonor"⟩,
  ⟨art72, [.hecho "miembroTribunalHonor"], .requiere, "calidadesJuradoArt51"⟩,
  ⟨art73, [.hecho "tribunalHonor"], .afirma, "aplicaArt55"⟩,
  ⟨art74, [.hecho "denunciaHonorArt74", .hecho "informeSolicitado", .negativo "secretoMilitar", .negativo "secretoDiplomatico"], .obliga, "oficinaRindeInforme"⟩,
  ⟨art75, [.hecho "tribunalHonor"], .requiere, "declaracionLimitadaArt75"⟩,
  ⟨art76, [.hecho "resolucionHonor"], .obliga, "juezLevantaActaAlConcluirVista"⟩]

private def grupo5 : List Regla := [
  ⟨art77, [.hecho "falloHonor"], .prohibe, "añadirComentariosAlFallo"⟩,
  ⟨art78, [.hecho "reformaPensamiento"], .requiere, "dosTerciosTotalDiputados"⟩,
  ⟨art78, [.hecho "reformaPensamiento"], .requiere, "dictamenFavorablePrevioConsejoEstado"⟩,
  ⟨art79, [], .afirma, "inicioPensamiento19660505"⟩,
  ⟨trans80, [.hecho "tipografiasYRadio", .negativo "juradosElectos"], .afirma, "juradoCabeceraMasCercana"⟩,
  ⟨trans81, [.hecho "medioNuevo", .hecho "materiaPertinente"], .afirma, "aplicaLeyPensamiento"⟩,
  ⟨trans82, [.negativo "colegioPeriodistas", .hecho "asociacionConPersonalidad"], .obliga, "asociacionNominaJurados"⟩,
  ⟨trans82, [.negativo "colegioPeriodistas", .negativo "designacionAsociacion"], .obliga, "colegioHumanidadesDesigna"⟩]

def reglas : List Regla :=
  grupo1 ++ grupo2 ++ grupo3 ++ grupo4 ++ grupo5

end Guatemala.Pensamiento
