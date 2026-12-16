import Guatemala.Textos.Catastro

namespace Guatemala

/- Lote 133: Ley del Registro de Información Catastral (Decreto 41-2005), arts. 1–90 seleccionados:
   RIC, Consejo Directivo, zonas en proceso catastral, declaración de predio catastrado, revisión,
   titulación especial y obligaciones de los titulares. Plazos en días. -/
def reglasLote133 : List Regla := [
  ⟨Catastro.art1, [.hecho "registroDeInformacionCatastral"], .afirma, "institucionAutonomaDeServicioConPersonalidadJuridicaYPatrimonioPropio"⟩,
  ⟨Catastro.art2, [.hecho "registroDeInformacionCatastral"], .afirma, "autoridadCompetenteEnMateriaCatastral"⟩,
  ⟨Catastro.art7, [.hecho "establecimientoYMantenimientoRegistroCatastral"], .obliga, "estadoAsignarAnualmenteElMontoJustificadoPorElConsejoDirectivo"⟩,
  ⟨Catastro.art8, [.hecho "estructuraDelRIC"], .afirma, "consejoDirectivoDireccionEjecutivaNacionalYDireccionesMunicipales"⟩,
  ⟨Catastro.art9, [.hecho "consejoDirectivoDelRIC"], .afirma, "organoRectorDeLaPoliticaCatastral"⟩,
  ⟨Catastro.art11, [.hecho "integranteDelConsejoDirectivo"], .requiere, "guatemaltecoMayorDeEdadYEnPlenoGoceDeDerechosCiviles"⟩,
  ⟨Catastro.art14, [.hecho "consejoDirectivoDelRIC"], .afirma, "sesionOrdinariaUnaVezAlMes"⟩,
  ⟨Catastro.art14, [.hecho "sesionDelConsejoDirectivo"], .requiere, "presenciaDeLaMitadMasUnoDeSusMiembros"⟩,
  ⟨Catastro.art14, [.hecho "empateEnElConsejoDirectivo"], .afirma, "quienPresideTieneDobleVoto"⟩,
  ⟨Catastro.art17, [.hecho "directorEjecutivoNacional"], .requiere, "guatemaltecoConTituloUniversitarioYColegiadoActivo"⟩,
  ⟨Catastro.art19, [.hecho "direccionMunicipalDelRIC"], .afirma, "dirigidaPorUnDirectorNombradoPorElConsejoDirectivoAPropuestaDelDirectorEjecutivo"⟩,
  ⟨Catastro.art24, [.hecho "catastroNacional"], .afirma, "registroBasicoGraficoYDescriptivoDeTipoPredial"⟩,
  ⟨Catastro.art27, [.hecho "personaConDerechosSobreElPredio"], .permite, "acompanarseDeAsesoresTecnicosOJuridicosASuCosta"⟩,
  ⟨Catastro.art30, [.hecho "declaratoriaDeZonaEnProcesoCatastral"], .afirma, "responsabilidadDelConsejoDirectivoYPublicadaEnElDiarioOficial"⟩,
  ⟨Catastro.art30, [.hecho "zonaEnProcesoCatastral"], .requiere, "extensionNoMenorAUnMunicipio"⟩,
  ⟨Catastro.art32, [.hecho "declaratoriaDeZonaEnProcesoCatastral", .maximo "diasCalendarioParaIniciar" 100], .obliga, "iniciarElEstablecimientoCatastral"⟩,
  ⟨Catastro.art34, [.hecho "analisisCatastralPorCerrar"], .requiere, "exposicionPublicaDeResultadosPreliminares"⟩,
  ⟨Catastro.art35, [.hecho "analisisCatastralYJuridicoConCoincidenciaEntreSujetoYObjeto"], .afirma, "declaracionDePredioCatastradoRegular"⟩,
  ⟨Catastro.art36, [.hecho "analisisCatastralYJuridicoSinCoincidenciaEntreSujetoYObjeto"], .afirma, "declaracionDePredioCatastradoIrregular"⟩,
  ⟨Catastro.art37, [.hecho "declaracionDePredioCatastrado", .minimo "diasSinSolicitudDeRevision" 31, .negativo "recursoPosteriorPendiente"], .afirma, "declaracionFirme"⟩,
  ⟨Catastro.art43, [.hecho "baseDeDatosDelRegistroDeInformacionCatastral"], .afirma, "naturalezaPublica"⟩,
  ⟨Catastro.art48, [.hecho "modificacionDeSuperficieMojonesOLinderosEnFincaConDeclaracionCatastral", .negativo "certificacionDelRICYPlanoCatastralAdjuntos"], .prohibe, "registroDeLaPropiedadOperarLaModificacion"⟩,
  ⟨Catastro.art53, [.hecho "institucionesDelEstado"], .obliga, "darApoyoAlRICEnElAmbitoDeSuCompetencia"⟩,
  ⟨Catastro.art54, [.hecho "titularCatastralInconformeConLosResultados"], .permite, "solicitarRevisionTecnicaDelProceso"⟩,
  ⟨Catastro.art56, [.hecho "revisionDeProcedimientosConElSolicitante", .maximo "diasParaResolver" 15], .obliga, "emitirDocumentoQueConfirmeOModifiqueLaDeclaracion"⟩,
  ⟨Catastro.art57, [.hecho "resolucionAdministrativaDelRIC"], .afirma, "impugnableConLosRecursosDeLaLeyDeLoContenciosoAdministrativo"⟩,
  ⟨Catastro.art60, [.hecho "adquirenteDePosesionOTenenciaEnPredioNoCatastrado", .maximo "diasDesdeElNegocio" 15], .obliga, "informarAlRIC"⟩,
  ⟨Catastro.art62, [.hecho "propietarioNoLocalizadoQueNoComparece", .minimo "diasDesdeLaPublicacionDelEdicto" 31], .afirma, "seTienenPorDefinidosLosMojonesYLinderosDeLosColindantes"⟩,
  ⟨Catastro.art64, [.hecho "terrenoBaldioUrbanoDetectado"], .afirma, "ricHaceLaDeclaratoriaDePredioCatastradoYCertificaALaProcuraduria"⟩,
  ⟨Catastro.art65, [.hecho "propiedadPosesionOTenenciaComunalDeTierras"], .afirma, "ricHaceLaDeclaratoriaAdministrativaDeTierraComunal"⟩,
  ⟨Catastro.art69, [.hecho "enajenacionOGravamenDePredioEnZonaCatastrada", .negativo "escrituraPublica"], .prohibe, "realizarla"⟩,
  ⟨Catastro.art71, [.hecho "edictoDeTitulacionEspecial", .maximo "diasParaManifestarse" 30], .afirma, "interesadosSeManifiestanSobreElAsunto"⟩,
  ⟨Catastro.art71, [.hecho "oposicionOInteresesContrariosALaInscripcion"], .afirma, "ricDeclaraContenciosaYRemiteAlTribunal"⟩,
  ⟨Catastro.art72, [.hecho "inscripcionDeLaPosesionEnElRegistro", .minimo "anosDesdeLaInscripcion" 5], .afirma, "seConvierteEnInscripcionDePropiedad"⟩,
  ⟨Catastro.art72, [.hecho "resolucionDeTitulacionEspecial", .maximo "diasParaNotificar" 15], .obliga, "ricNotificarAlTitular"⟩,
  ⟨Catastro.art78, [.hecho "personaInteresada"], .permite, "consultarYObtenerACostaPropiaCertificacionesYCopiasDeMapasCatastrales"⟩,
  ⟨Catastro.art80, [.hecho "titularesDePredios"], .obliga, "definirYDelimitarMojonesYLinderosAntesDelLevantamientoCatastral"⟩,
  ⟨Catastro.art81, [.hecho "propietarioQueNiegaElAccesoOLaInformacion"], .afirma, "seInstanApremiosJudicialmente"⟩,
  ⟨Catastro.art82, [.hecho "destruccionDeterioroORemocionDeMarcasGeodesicas"], .afirma, "sancionConformeAlCodigoPenal"⟩
]

end Guatemala
