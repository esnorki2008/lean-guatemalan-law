import Guatemala.Textos.ProcesalCivilMercantil

namespace Guatemala

/- Lote 102: Código Procesal Civil y Mercantil (Decreto Ley 107), arts. 348–635: concurso y quiebra,
   jurisdicción voluntaria, proceso sucesorio, medidas cautelares, tercerías, costas y casación.
   Plazos en días; porcentajes en puntos. -/
def reglasLote102 : List Regla := [
  ⟨ProcesalCivilMercantil.art348, [.hecho "convenioDeConcursoVoluntario"], .afirma, "puedeVersarSobreCesionDeBienesAdministracionOEsperasYQuitas"⟩,
  ⟨ProcesalCivilMercantil.art364, [.hecho "convenioAprobadoEnJunta", .maximo "diasParaOponerseAlConvenio" 15], .permite, "acreedoresYComisionRevisoraOponerse"⟩,
  ⟨ProcesalCivilMercantil.art375, [.hecho "concursoPendienteDeResolucionDefinitiva", .hecho "comisionRevisoraLoCreeConveniente"], .permite, "continuarLasOperacionesCorrientesDelConcursado"⟩,
  ⟨ProcesalCivilMercantil.art382, [.hecho "ocupacionDeBienesDelQuebrado"], .requiere, "intervencionDelSindicoNotarioYDosExpertosValuadores"⟩,
  ⟨ProcesalCivilMercantil.art385, [.hecho "inventarioYAvaluoAprobados"], .permite, "sindicoPedirAutorizacionParaRealizarLosBienesEnSubasta"⟩,
  ⟨ProcesalCivilMercantil.art388, [.hecho "bajaDelAvaluoParaApresurarLaLiquidacion", .maximo "porcentajeDeBajaSemanal" 10], .permite, "juezAutorizarLaBaja"⟩,
  ⟨ProcesalCivilMercantil.art388, [.hecho "ventaEnQuiebra", .negativo "autorizacionJudicialDeOtraFormaDePago"], .requiere, "ventaAlContado"⟩,
  ⟨ProcesalCivilMercantil.art396, [.hecho "honorariosConjuntosDeSindicosDepositariosYProfesionales", .maximo "porcentajeDelActivoDeLaQuiebra" 12], .requiere, "totalNoExcedeDelDocePorCientoDelActivo"⟩,
  ⟨ProcesalCivilMercantil.art402, [.hecho "informacionExigidaPorLaLeySinReglamentacionEspecial"], .afirma, "seSujetaALasReglasGeneralesDeLaJurisdiccionVoluntaria"⟩,
  ⟨ProcesalCivilMercantil.art411, [.hecho "solicitudDeDeclaratoriaDeAusencia"], .requiere, "informacionConIntervencionDelMinisterioPublicoQueComprueneLaAusencia"⟩,
  ⟨ProcesalCivilMercantil.art415, [.hecho "guardadorDelAusente"], .afirma, "facultadesGeneralesYEspecialesParaLaDefensaEnJuicio"⟩,
  ⟨ProcesalCivilMercantil.art423, [.hecho "pruebaRecabadaYOidoElMinisterioPublico"], .obliga, "juezDictarAutoSobreOposicionesYUtilidadYNecesidad"⟩,
  ⟨ProcesalCivilMercantil.art425, [.hecho "menorQueSolicitaDispensaJudicialParaContraerMatrimonio"], .afirma, "seTramitaEnFormaDeIncidente"⟩,
  ⟨ProcesalCivilMercantil.art436, [.hecho "interesadoEnComprobarElPartoOLaFiliacion"], .permite, "juezDictarMedidasDeOficioOAInstancia"⟩,
  ⟨ProcesalCivilMercantil.art440, [.hecho "personaConocidaConNombreDistintoAlDeSuPartida"], .permite, "solicitarLaRectificacionOIdentificacion"⟩,
  ⟨ProcesalCivilMercantil.art446, [.hecho "publicacionesSinOposicion", .hecho "audienciaAlMinisterioPublico"], .obliga, "juezDeclararQueHaLugarAConstituirElPatrimonioDeFamilia"⟩,
  ⟨ProcesalCivilMercantil.art448, [.hecho "subastaVoluntaria"], .permite, "vendedorEstablecerLasCondicionesQueLeConvengan"⟩,
  ⟨ProcesalCivilMercantil.art452, [.hecho "profesionalQueCausaPerjuicioAlErarioEnProcesoSucesorio"], .afirma, "responsablePorElPerjuicioSufrido"⟩,
  ⟨ProcesalCivilMercantil.art455, [.hecho "conyugeSuperstiteHerederoLegatarioAcreedorAlbaceaOMinisterioPublico"], .permite, "promoverElProcesoSucesorio"⟩,
  ⟨ProcesalCivilMercantil.art458, [.hecho "sucesionRadicadaEnElExtranjeroConBienesEnGuatemala"], .requiere, "edictosPublicadosPorElTribunalGuatemaltecoASolicitudDeParte"⟩,
  ⟨ProcesalCivilMercantil.art463, [.hecho "reglasDelTestadorParaInventarioAvaluoYDivision"], .obliga, "serRespetadasPorLosHerederos"⟩,
  ⟨ProcesalCivilMercantil.art470, [.hecho "aperturaSinNotarioNiTestigosInstrumentales"], .afirma, "juezSuspendeLaDiligencia"⟩,
  ⟨ProcesalCivilMercantil.art476, [.hecho "testamentoMaritimoPresentadoAAutoridadDiplomaticaOConsular"], .obliga, "cuidarLasSolemnidadesExternas"⟩,
  ⟨ProcesalCivilMercantil.art483, [.hecho "denunciaDeSucesionVacante"], .obliga, "juezDisponerMedidasDeSeguridadDeLosBienes"⟩,
  ⟨ProcesalCivilMercantil.art491, [.hecho "juntaDeHerederosNotarial"], .obliga, "notarioLeerElTestamentoYHerederosExpresarAceptacion"⟩,
  ⟨ProcesalCivilMercantil.art498, [.hecho "diligenciasNotarialesDeSucesionCumplidas"], .obliga, "notarioRemitirElExpedienteAlArchivoGeneralDeProtocolos"⟩,
  ⟨ProcesalCivilMercantil.art504, [.hecho "herenciaYacenteConCausanteFallecido"], .permite, "juezAsegurarLosBienesConIntervencionDelMinisterioPublico"⟩,
  ⟨ProcesalCivilMercantil.art509, [.hecho "herederosSinReconocer"], .permite, "juezAutorizarAlAdministradorParaGestionarLosIntereseshereditarios"⟩,
  ⟨ProcesalCivilMercantil.art513, [.hecho "particionDePersonaCasada"], .requiere, "tenerPresentesLasCapitulacionesMatrimoniales"⟩,
  ⟨ProcesalCivilMercantil.art521, [.hecho "menorOIncapacitadoQueAbandonoElHogar"], .permite, "padresOTutoresPedirSuRestitucion"⟩,
  ⟨ProcesalCivilMercantil.art522, [.hecho "menorOIncapacitadoRestituido"], .obliga, "juezHacerloCompareceryLevantarActa"⟩,
  ⟨ProcesalCivilMercantil.art530, [.hecho "temorFundadoDePerjuicioDuranteElTiempoParaHacerValerSuDerecho"], .permite, "pedirProvidenciasDeUrgencia"⟩,
  ⟨ProcesalCivilMercantil.art536, [.hecho "providenciaPrecautoriaDictadaPorJuezNoCompetenteDelPrincipal"], .obliga, "remitirLasActuacionesAlJuezDelNegocioPrincipal"⟩,
  ⟨ProcesalCivilMercantil.art547, [.hecho "terceroQueIntervieneConForme56"], .obliga, "hacerloAnteElMismoJuezDelAsuntoPrincipal"⟩,
  ⟨ProcesalCivilMercantil.art551, [.hecho "terceriaEnProcesoQueNoEsDeEjecucion"], .afirma, "seResuelveJuntamenteConElAsuntoPrincipal"⟩,
  ⟨ProcesalCivilMercantil.art554, [.hecho "emplazadoQueNoContesto", .negativo "sentenciaEjecutoriada"], .permite, "intervenirEnElProcesoEnCualquierEstado"⟩,
  ⟨ProcesalCivilMercantil.art557, [.hecho "conyugeSuperstiteOHerederoLegalOTestamentario"], .permite, "solicitarSuscribirYOponerseAlInventario"⟩,
  ⟨ProcesalCivilMercantil.art563, [.hecho "actaNotarialDeInventario"], .requiere, "copiaFirmadaEnLosComprobantesDelProtocolo"⟩,
  ⟨ProcesalCivilMercantil.art578, [.hecho "papelSelladoTimbresHonorariosYGastosDeEmbargosYEdictos"], .afirma, "costasReembolsables"⟩,
  ⟨ProcesalCivilMercantil.art594, [.hecho "defensorDeMenoresIncapacesAusentesOIntereseDelEstado", .hecho "caducidadDeLaInstanciaPorSuCulpa"], .afirma, "responsablePersonalmenteDeDanosYPerjuicios"⟩,
  ⟨ProcesalCivilMercantil.art608, [.hecho "excepcionNacidaDespuesDeContestadaLaDemanda"], .permite, "alegarlaYPedirQueSeAbraAPrueba"⟩,
  ⟨ProcesalCivilMercantil.art617, [.hecho "nulidadDeResolucionPorViolacionDeLey"], .obliga, "tribunalDictarLaResolucionQueCorresponda"⟩,
  ⟨ProcesalCivilMercantil.art635, [.hecho "fallosDeCasacion"], .obliga, "darseAConocerEnLaPublicacionOficialDeLosTribunales"⟩
]

end Guatemala
