import Guatemala.Textos.DelincuenciaOrganizada

namespace Guatemala

/- Lote 137: Ley contra la Delincuencia Organizada (Decreto 21-2006), arts. 1–112 seleccionados:
   delitos, operaciones encubiertas, entregas vigiladas, interceptaciones, medidas precautorias,
   colaboración eficaz y recursos. Penas en años de prisión; plazos en días y años. -/
def reglasLote137 : List Regla := [
  ⟨DelincuenciaOrganizada.art6, [.hecho "entrenamientoParaActividadesIlicitas", .intervalo "anosDePrision" 6 8], .afirma, "delitoDeEntrenamientoParaActividadesIlicitas"⟩,
  ⟨DelincuenciaOrganizada.art7, [.hecho "usoDeUniformesOInsigniasDeFuerzasDeSeguridadConAnimoDeDelinquir", .intervalo "anosDePrision" 3 5], .afirma, "delitoDeUsoIlegalDeUniformesOInsignias"⟩,
  ⟨DelincuenciaOrganizada.art10, [.hecho "exigenciaIntimidatoriaDeDineroEnViaPublicaOTransporteComoOrganizacionCriminal", .intervalo "anosDePrision" 6 8], .afirma, "delitoDeExaccionesIntimidatorias"⟩,
  ⟨DelincuenciaOrganizada.art11, [.hecho "cobroIntimidatorioAConductoresPorPermitirCircular", .intervalo "anosDePrision" 6 8], .afirma, "delitoDeObstruccionExtorsivaDeTransito"⟩,
  ⟨DelincuenciaOrganizada.art16, [.hecho "indiciosDePertenenciaAGrupoDelictivoOrganizado", .hecho "resolucionFavorableDelJuez"], .permite, "realizarAuditoriasALaPersona"⟩,
  ⟨DelincuenciaOrganizada.art17, [.hecho "procesoPorDelitosDeLaLey"], .obliga, "extenderLaInvestigacionALasEstructurasYFormasDeOperacion"⟩,
  ⟨DelincuenciaOrganizada.art19, [.hecho "riesgoParaLaIntegridadDeTestigoOPerito"], .obliga, "fiscalesGestionarProteccionYRecibirPruebaAnticipada"⟩,
  ⟨DelincuenciaOrganizada.art22, [.hecho "agenteEncubierto"], .afirma, "funcionarioPolicialEspecialDesignadoVoluntariamenteAPeticionDelMinisterioPublico"⟩,
  ⟨DelincuenciaOrganizada.art25, [.hecho "agenteEncubiertoConocedorDeDelitosFuturosContraLaVida"], .obliga, "ponerloEnConocimientoInmediatoDeLasAutoridades"⟩,
  ⟨DelincuenciaOrganizada.art28, [.hecho "solicitudDeOperacionEncubierta"], .obliga, "fiscalGeneralResolverEnFormaInmediataYFundada"⟩,
  ⟨DelincuenciaOrganizada.art28, [.hecho "operacionEncubiertaAutorizada", .maximo "diasEntreInformesVerbales" 30], .obliga, "fiscalInformarVerbalmenteAlFiscalGeneralSobreElDesarrollo"⟩,
  ⟨DelincuenciaOrganizada.art32, [.hecho "imputadoOSuDefensorDesdeLaPrimeraDeclaracion"], .derecho, "revisarElExpedienteDeLaOperacionEncubierta"⟩,
  ⟨DelincuenciaOrganizada.art33, [.hecho "desviacionOAbusoEnLaOperacionEncubierta"], .obliga, "fiscalSuspenderlaInmediatamenteEInformarAlFiscalGeneral"⟩,
  ⟨DelincuenciaOrganizada.art34, [.hecho "controlAdministrativoDeAgentesEncubiertos"], .afirma, "correspondeAlMinistroDeGobernacion"⟩,
  ⟨DelincuenciaOrganizada.art37, [.hecho "entregaVigilada"], .requiere, "equipoEspecialDeLaPoliciaNacionalCivilBajoDireccionDelMinisterioPublico"⟩,
  ⟨DelincuenciaOrganizada.art38, [.hecho "solicitudDeEntregaVigilada"], .obliga, "fiscalGeneralResolverInmediatamente"⟩,
  ⟨DelincuenciaOrganizada.art46, [.hecho "entregaVigiladaConcluidaConIncautacion"], .obliga, "asegurarLaCadenaDeCustodia"⟩,
  ⟨DelincuenciaOrganizada.art47, [.hecho "operacionQuePoneEnPeligroLaVidaDeUnAgenteOTerceros"], .permite, "fiscalGeneralResolverLaCesacionDeLaOperacion"⟩,
  ⟨DelincuenciaOrganizada.art50, [.hecho "solicitudDeInterceptacionDeComunicaciones"], .requiere, "formaEscritaAnteElJuezCompetente"⟩,
  ⟨DelincuenciaOrganizada.art55, [.hecho "interceptacionGrabacionYReproduccionDeComunicaciones"], .afirma, "realizadaPorPersonalEspecializadoDeLaPoliciaNacionalCivil"⟩,
  ⟨DelincuenciaOrganizada.art57, [.hecho "interceptacionAutorizada"], .obliga, "juezDePrimeraInstanciaVerificarQueSeDesarrolleConformeALaLey"⟩,
  ⟨DelincuenciaOrganizada.art58, [.hecho "plazoAutorizadoCumplido", .negativo "prorrogaSolicitadaPorElFiscal"], .afirma, "expiraLaAutorizacionDeInterceptacion"⟩,
  ⟨DelincuenciaOrganizada.art67, [.hecho "interceptacionConcluida"], .obliga, "fiscalInformarAlJuezSobreSuDesarrolloYResultados"⟩,
  ⟨DelincuenciaOrganizada.art72, [.hecho "funcionarioQueRevelaInformacionDeMetodosEspeciales", .intervalo "anosDePrision" 6 8], .afirma, "prisionDestitucionEInhabilitacion"⟩,
  ⟨DelincuenciaOrganizada.art76, [.hecho "victimaDespojadaDeBienesPorElDelito"], .derecho, "restitucionDeSusBienesSecuestradosOEmbargados"⟩,
  ⟨DelincuenciaOrganizada.art78, [.hecho "cuentasBancariasDelSindicadoOBeneficiados"], .permite, "inmovilizarInvestigarOAccederAEllas"⟩,
  ⟨DelincuenciaOrganizada.art81, [.hecho "librosYRegistrosContablesIndispensablesParaLaInvestigacion", .hecho "resolucionFirmeDelJuez"], .permite, "secuestrarlos"⟩,
  ⟨DelincuenciaOrganizada.art84, [.hecho "medidaPrecautoriaSolicitada", .maximo "anosDeDuracion" 1], .afirma, "duracionMaximaDeLaMedida"⟩,
  ⟨DelincuenciaOrganizada.art85, [.hecho "juezQueNoConvalidaLaActuacionDelFiscal"], .afirma, "quedaSinEfectoLoActuadoYSeProhibeUsarLaInformacion"⟩,
  ⟨DelincuenciaOrganizada.art87, [.hecho "institucionPublicaOPrivadaRequerida"], .obliga, "remitirLaInformacionSolicitadaPorLaAutoridadCompetente"⟩,
  ⟨DelincuenciaOrganizada.art90, [.hecho "participanteQueColaboraEficazmenteEnLaInvestigacion"], .permite, "recibirLosBeneficiosDeLaLey"⟩,
  ⟨DelincuenciaOrganizada.art100, [.hecho "indiciosRazonablesDeParticipacionDeLosSenaladosPorElColaborador"], .obliga, "fiscalIniciarLaPersecucionPenalConformeAPlanPrevio"⟩,
  ⟨DelincuenciaOrganizada.art106, [.hecho "impugnacionesDeLaLey"], .afirma, "seAplicanLosRecursosDelLibroTerceroDelCodigoProcesalPenal"⟩,
  ⟨DelincuenciaOrganizada.art107, [.hecho "autoQueAutorizaODeniegaInterceptacionMedidaPrecautoriaOAcuerdoDeColaboracion"], .afirma, "esApelable"⟩,
  ⟨DelincuenciaOrganizada.art109, [.hecho "casoNoPrevistoEnLaLey"], .afirma, "seAplicanSupletoriamenteElCodigoPenalElProcesalPenalYLaLeyDelOrganismoJudicial"⟩,
  ⟨DelincuenciaOrganizada.art112, [.hecho "reglamentosDeLaLey", .maximo "diasParaEmitirlos" 90], .obliga, "organismoEjecutivoEmitirlos"⟩
]

end Guatemala
