import Guatemala.Textos.Ninez

namespace Guatemala

/- Lote 99: Ley PINA (Decreto 27-2003), arts. 201–263: proceso, juicio, recursos, sanciones a
   adolescentes y su ejecución. Duraciones máximas en meses; plazos en días u horas. -/
def reglasLote99 : List Regla := [
  ⟨Ninez.art201, [.hecho "juezConoceActoViolatorioDeLaLeyPenalPorUnAdolescente"], .obliga, "solicitarAlMinisterioPublicoElInicioDeLaAveriguacion"⟩,
  ⟨Ninez.art202, [.hecho "inicioDeLaAveriguacionDeAdolescente"], .obliga, "ministerioPublicoComprobarLaEdadEInformarAlJuez"⟩,
  ⟨Ninez.art204, [.hecho "acusacionOSolicitudDeSobreseimiento", .maximo "diasParaNotificarATodasLasPartes" 1], .obliga, "juezOrdenarLaNotificacion"⟩,
  ⟨Ninez.art206, [.hecho "ministerioPublicoRequiereClausuraArchivoOProrroga", .maximo "horasParaQueElJuezResuelva" 48], .obliga, "juezResolver"⟩,
  ⟨Ninez.art208, [.hecho "aperturaDelProcesoDeAdolescentes", .maximo "diasHabilesParaComparecerAJuicio" 5], .obliga, "partesComparecerAJuicioYOfrecerPrueba"⟩,
  ⟨Ninez.art210, [.hecho "vencidoElPlazoParaOfrecerPruebas"], .obliga, "juezPronunciarseMedianteResolucionRazonadaSobreAdmisionORechazo"⟩,
  ⟨Ninez.art211, [.hecho "admisionDePruebaEnProcesoDeAdolescentes", .maximo "diasParaCelebrarElDebate" 10], .obliga, "juezSenalarYCelebrarElDebate"⟩,
  ⟨Ninez.art212, [.hecho "audienciaDeAdolescentes"], .requiere, "oralidadYPrivacidadBajoPenaDeNulidad"⟩,
  ⟨Ninez.art214, [.hecho "debateDeAdolescentes"], .requiere, "dividirseEnResponsabilidadEIdoneidadDeLaSancion"⟩,
  ⟨Ninez.art215, [.hecho "adolescenteQueSeAbstieneDeDeclarar"], .niega, "presuncionDeCulpabilidadPorSuSilencio"⟩,
  ⟨Ninez.art217, [.hecho "nuevaPruebaIndispensableEnElDebate", .maximo "diasDeSuspensionDeLaAudiencia" 5], .permite, "recibirNuevosMediosDePrueba"⟩,
  ⟨Ninez.art221, [.hecho "audienciaConcluida"], .obliga, "juezDictarResolucionFinalInmediatamente"⟩,
  ⟨Ninez.art224, [.hecho "resolucionFinalDeAdolescentes"], .obliga, "notificarlaPersonalmenteEnLaAudienciaConConstanciaEscrita"⟩,
  ⟨Ninez.art225, [.hecho "delitoContraLaVidaSexualOIntegridadFisicaDeAdolescente"], .afirma, "accionPrescribeACincoAnios"⟩,
  ⟨Ninez.art225, [.hecho "otroDelitoDeAccionPublicaDeAdolescente"], .afirma, "accionPrescribeATresAnios"⟩,
  ⟨Ninez.art226, [.hecho "sancionDefinitivaImpuestaAAdolescente"], .afirma, "prescribeEnUnPlazoIgualAlOrdenadoParaCumplirla"⟩,
  ⟨Ninez.art227, [.hecho "resolucionDelJuzgadoDeAdolescentes"], .permite, "recurrirSoloPorRevocatoriaApelacionCasacionORevision"⟩,
  ⟨Ninez.art228, [.hecho "interposicionDeRevocatoria", .maximo "horasParaInterponerla" 48], .permite, "revocatoriaVerbalOEscrita"⟩,
  ⟨Ninez.art230, [.hecho "resolucionQueTerminaElProcesoOModificaSancion"], .permite, "apelarla"⟩,
  ⟨Ninez.art231, [.hecho "resolucionRecurridaSoloAFavorDelAdolescente"], .prohibe, "modificarlaEnSuPerjuicio"⟩,
  ⟨Ninez.art232, [.hecho "apelacionDeAdolescentes", .maximo "diasParaInterponerla" 3], .requiere, "interponerlaPorEscritoAnteElJuezConMotivos"⟩,
  ⟨Ninez.art233, [.hecho "casoComplejoEnApelacion", .maximo "diasParaResolverLaApelacion" 3], .permite, "salaResolverDespuesDeLaAudienciaOral"⟩,
  ⟨Ninez.art234, [.hecho "resolucionQueTerminaElProcesoOFijaLaSancion", .negativo "hechoConstituyeFalta"], .permite, "casacion"⟩,
  ⟨Ninez.art237, [.hecho "defensorOAscendienteOConyugeOHermanoMayorOMinisterioPublico"], .permite, "promoverLaRevision"⟩,
  ⟨Ninez.art240, [.hecho "sancionAAdolescente"], .requiere, "finalidadPrimordialmenteEducativaYNoSuperarElPlazoLegal"⟩,
  ⟨Ninez.art242, [.hecho "libertadAsistida", .maximo "mesesDeDuracionDeLaLibertadAsistida" 24, .hecho "iniciaEnDiasDeOrdenada"], .afirma, "duracionMaximaDeDosAnios"⟩,
  ⟨Ninez.art243, [.hecho "prestacionDeServiciosALaComunidad", .maximo "mesesDeDuracionDelServicio" 6], .afirma, "duracionMaximaDeSeisMesesConOchoHorasSemanales"⟩,
  ⟨Ninez.art244, [.hecho "adolescenteMayorDeQuinceAnios", .minimo "edadEnAnios" 16, .hecho "actoQueAfectaElPatrimonioDeLaVictima"], .permite, "reparacionDelDano"⟩,
  ⟨Ninez.art244, [.hecho "reparacionDelDano", .negativo "consentimientoDeLaVictimaYDelAdolescente"], .prohibe, "imponerLaSancion"⟩,
  ⟨Ninez.art245, [.hecho "ordenesDeOrientacionYSupervision", .maximo "mesesDeDuracionDeLasOrdenes" 24], .afirma, "duracionMaximaDeDosAnios"⟩,
  ⟨Ninez.art246, [.hecho "delitoOFaltaCometidoConVehiculoAutomotor", .maximo "mesesDePrivacionDelPermisoDeConducir" 24], .permite, "privarTemporalmenteDelPermisoDeConducir"⟩,
  ⟨Ninez.art248, [.hecho "imposibilidadDeAplicarOtraSancion"], .requiere, "sancionPrivativaDeLibertadSoloComoUltimoRecurso"⟩,
  ⟨Ninez.art249, [.hecho "privacionDeLibertadDomiciliaria", .maximo "mesesDeDuracionDomiciliaria" 12], .afirma, "duracionNoMayorDeUnAnio"⟩,
  ⟨Ninez.art250, [.hecho "privacionDeLibertadDuranteElTiempoLibre", .maximo "mesesDeDuracionEnTiempoLibre" 8], .afirma, "duracionNoMayorDeOchoMeses"⟩,
  ⟨Ninez.art251, [.hecho "privacionDeLibertadEnFinDeSemana", .maximo "mesesDeDuracionEnFinDeSemana" 8], .afirma, "duracionMaximaDeOchoMeses"⟩,
  ⟨Ninez.art252, [.hecho "adolescenteDeQuinceADieciochoAnios", .intervalo "edadEnAnios" 15 17, .maximo "aniosDePrivacionEnCentro" 6], .afirma, "privacionEnCentroEspecializadoHastaSeisAnios"⟩,
  ⟨Ninez.art252, [.hecho "adolescenteDeTreceAQuinceAnios", .intervalo "edadEnAnios" 13 14, .maximo "aniosDePrivacionEnCentro" 2], .afirma, "privacionEnCentroEspecializadoHastaDosAnios"⟩,
  ⟨Ninez.art252, [.hecho "privacionEnCentroEspecializado", .negativo "sancionProcedenteParaUnAdultoSegunElCodigoPenal"], .prohibe, "aplicarla"⟩,
  ⟨Ninez.art254, [.hecho "suspensionCondicionalDeLaPrivacionDeLibertad"], .afirma, "porUnPeriodoIgualAlDobleDeLaSancionImpuesta"⟩,
  ⟨Ninez.art254, [.hecho "adolescenteCometeNuevaViolacionDeLaLeyPenalDuranteLaSuspension"], .afirma, "seRevocaLaSuspensionYCumpleLaSancion"⟩,
  ⟨Ninez.art257, [.hecho "juzgadoDeControlDeEjecucionDeSanciones"], .obliga, "controlarLaEjecucionDeLasSancionesYResolverIncidentes"⟩,
  ⟨Ninez.art261, [.hecho "adolescentePrivadoDeLibertadQueCumpleDieciochoAnios"], .prohibe, "trasladarloACentroPenalDeAdultos"⟩,
  ⟨Ninez.art262, [.hecho "directorDelCentroEspecializadoDeInternamiento", .maximo "mesesEntreInformesAlJuez" 2], .obliga, "enviarInformeBimensualAlJuezDeControlDeEjecucion"⟩
]

end Guatemala
