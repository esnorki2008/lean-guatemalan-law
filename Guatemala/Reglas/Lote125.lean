import Guatemala.Textos.ProcesalPenal

namespace Guatemala

/- Lote 125: Código Procesal Penal (Decreto 51-92), arts. 345–545: juicio, sentencia, recursos, revisión,
   ejecución penal, costas, indemnización y Servicio Público de Defensa Penal.
   Montos en quetzales; plazos en días y porcentajes en puntos. -/
def reglasLote125 : List Regla := [
  ⟨ProcesalPenal.art345, [.hecho "notificacionesPracticadas"], .obliga, "remitirActuacionesYObjetosSecuestradosAlTribunalDeSentencia"⟩,
  ⟨ProcesalPenal.art349, [.hecho "variasAcusacionesPorElMismoHechoPunible", .negativo "graveRetardoDelProcedimiento"], .permite, "tribunalOrdenarLaAcumulacion"⟩,
  ⟨ProcesalPenal.art352, [.hecho "causaExtintivaInimputabilidadOCausaDeJustificacionEvidente"], .permite, "tribunalDictarSobreseimientoDeOficio"⟩,
  ⟨ProcesalPenal.art376, [.hecho "peritoCitadoAlDebate"], .obliga, "responderDirectamenteLasPreguntasDeLasPartesYDelTribunal"⟩,
  ⟨ProcesalPenal.art382, [.hecho "recepcionDePruebasTerminada"], .obliga, "presidenteConcederLaPalabraParaLasConclusionesEnElOrdenLegal"⟩,
  ⟨ProcesalPenal.art386, [.hecho "deliberacionDeLaSentencia"], .requiere, "ordenLogicoCuestionesPreviasExistenciaDelDelitoResponsabilidadCalificacionPenaYCostas"⟩,
  ⟨ProcesalPenal.art397, [.hecho "actaDelDebate"], .afirma, "demuestraElModoEnQueSeDesarrolloElDebate"⟩,
  ⟨ProcesalPenal.art399, [.hecho "recursoConDefectoOOmisionDeForma", .maximo "diasParaCorregirElDefecto" 3], .obliga, "tribunalHacerloSaberAlInterponente"⟩,
  ⟨ProcesalPenal.art430, [.hecho "sentenciaDeApelacionEspecial"], .prohibe, "hacerMeritoDeLaPruebaOHechosProbadosPorLaSanaCritica"⟩,
  ⟨ProcesalPenal.art437, [.hecho "sentenciaOAutoDefinitivoDeSalaDeApelaciones"], .afirma, "procedeRecursoDeCasacion"⟩,
  ⟨ProcesalPenal.art461, [.hecho "nuevoJuicioPorRevision"], .afirma, "seTramitaConformeALasReglasRespectivas"⟩,
  ⟨ProcesalPenal.art486, [.hecho "posibleAplicacionDePenaTrasLaAperturaDelJuicio"], .obliga, "tribunalHacerLasAdvertenciasAlImputado"⟩,
  ⟨ProcesalPenal.art494, [.hecho "juezDeEjecucion"], .obliga, "revisarElComputoYDeterminarLaFechaDeFinalizacionDeLaCondena"⟩,
  ⟨ProcesalPenal.art499, [.hecho "condenadoQueNoPagaLaMulta"], .afirma, "seTrabaEmbargoSobreBienesSuficientes"⟩,
  ⟨ProcesalPenal.art499, [.hecho "condenadoQueNoPagaLaMulta", .negativo "embargoPosible"], .afirma, "laMultaSeTransformaEnPrision"⟩,
  ⟨ProcesalPenal.art501, [.hecho "inhabilitado"], .permite, "solicitarSuRehabilitacionPorEscritoOfreciendoPrueba"⟩,
  ⟨ProcesalPenal.art502, [.hecho "conmutacionDeLaPenaPrivativaDeLibertad", .intervalo "quetzalesPorDiaDePrision" 5 100], .afirma, "montoDeConmutacionPorCadaDiaDePrision"⟩,
  ⟨ProcesalPenal.art503, [.hecho "perdonDelOfendidoConEfectoExtintivoYAnuenciaDelCondenado"], .obliga, "juezDeEjecucionOrdenarLaInmediataLibertad"⟩,
  ⟨ProcesalPenal.art504, [.hecho "leyMasBenignaQueModificaLaPenaImpuesta"], .obliga, "juezDeEjecucionPromoverRevisionAnteLaCorteSuprema"⟩,
  ⟨ProcesalPenal.art506, [.hecho "sentenciaCivil"], .afirma, "seEjecutaAnteLosTribunalesCivilesSegunElCodigoProcesalCivil"⟩,
  ⟨ProcesalPenal.art507, [.hecho "decisionQuePoneTerminoAlProcesoOAUnIncidente"], .obliga, "pronunciarseSobreElPagoDeCostasEImponerlasALaParteVencida"⟩,
  ⟨ProcesalPenal.art508, [.hecho "representanteDelMinisterioPublicoODefensor"], .niega, "serCondenadoEnCostasSalvoDisposicionExpresa"⟩,
  ⟨ProcesalPenal.art509, [.hecho "costasProcesales"], .afirma, "gastosDelProcesoYHonorariosConformeAArancel"⟩,
  ⟨ProcesalPenal.art510, [.hecho "acusadoCondenadoOConMedidaDeSeguridad"], .afirma, "costasImpuestasAlAcusado"⟩,
  ⟨ProcesalPenal.art511, [.hecho "acusadoAbsueltoOSinMedidaDeSeguridad"], .afirma, "costasSoportadasPorElEstado"⟩,
  ⟨ProcesalPenal.art513, [.hecho "archivoOClausuraProvisional"], .afirma, "cadaParteYElEstadoSoportanSusPropiasCostas"⟩,
  ⟨ProcesalPenal.art514, [.hecho "querellanteQueProvocoElProcedimientoConAcusacionFalsaOTemeraria"], .permite, "tribunalImponerleLasCostasTotalOParcialmente"⟩,
  ⟨ProcesalPenal.art516, [.hecho "delitoDeAccionPrivada", .hecho "absolucionSobreseimientoDesestimacionOArchivo"], .afirma, "costasSoportadasPorElQuerellante"⟩,
  ⟨ProcesalPenal.art516, [.hecho "delitoDeAccionPrivada", .hecho "condena"], .afirma, "costasSoportadasPorElAcusado"⟩,
  ⟨ProcesalPenal.art517, [.hecho "liquidacionDeCostas"], .afirma, "competenteElJuezDePrimeraInstanciaDelProcedimientoIntermedio"⟩,
  ⟨ProcesalPenal.art518, [.hecho "proyectoDeLiquidacionDeCostas", .maximo "diasParaElProyecto" 3], .obliga, "secretarioDelTribunalPracticarlo"⟩,
  ⟨ProcesalPenal.art520, [.hecho "pretensionCivilAdmitidaEnLaSentencia"], .afirma, "acusadoYTerceroCivilmenteDemandadoSoportanSolidariamenteLasCostas"⟩,
  ⟨ProcesalPenal.art520, [.hecho "pretensionCivilRechazada"], .afirma, "actorCivilSoportaLasCostas"⟩,
  ⟨ProcesalPenal.art521, [.hecho "condenadoAbsueltoOConPenaMenorPorRevision", .negativo "haberProvocadoSuPropiaPersecucionMismoPorDenunciaOConfesion"], .derecho, "indemnizacionPorElTiempoDePrivacionDeLibertadOInhabilitacion"⟩,
  ⟨ProcesalPenal.art522, [.hecho "indemnizacionPorRevision"], .afirma, "laCorteSupremaLaFijaPorMedioDePeritacion"⟩,
  ⟨ProcesalPenal.art523, [.hecho "indemnizacionPorRevision"], .afirma, "elEstadoEstaSiempreObligadoAlPagoSinPerjuicioDeRepetir"⟩,
  ⟨ProcesalPenal.art524, [.hecho "leyPosteriorMasBenignaQueTornaInjustaLaCondena"], .niega, "habilitarLaIndemnizacion"⟩,
  ⟨ProcesalPenal.art525, [.hecho "muerteDelTitularDelDerechoAReparacion"], .permite, "sucesoresCobrarOGestionarLaIndemnizacion"⟩,
  ⟨ProcesalPenal.art526, [.hecho "organizacionYFuncionamientoDelMinisterioPublico"], .afirma, "seRigePorSuLeyEspecifica"⟩,
  ⟨ProcesalPenal.art527, [.hecho "abogadoColegiado"], .obliga, "prestarServiciosAlServicioPublicoDeDefensaPenalSalvoImpedimentoLegal"⟩,
  ⟨ProcesalPenal.art528, [.hecho "serviciosDeDefensaPenalPrestadosPorAbogados"], .afirma, "remuneradosConElCincuentaPorCientoDelArancelPagadosPorLaCorteSuprema"⟩,
  ⟨ProcesalPenal.art529, [.hecho "serviciosPublicoDeDefensaPenal"], .afirma, "corteSupremaGarantizaSuEficienciaConDireccionGeneralYSecciones"⟩,
  ⟨ProcesalPenal.art532, [.hecho "defensorNombradoSinLugarParaNotificaciones"], .afirma, "tribunalesYMinisterioPublicoNotificanALaOficinaDelServicio"⟩,
  ⟨ProcesalPenal.art535, [.hecho "defensorDeOficioApartadoOQueAbandonaLaDefensa"], .obliga, "tribunalSustituirloInmediatamente"⟩,
  ⟨ProcesalPenal.art536, [.hecho "personaAsistidaConDefensorDeOficio", .hecho "faltaManifiestaDeIdoneidadONegligenciaGraveOInteresContrapuesto"], .permite, "solicitarSustitucionDelDefensor"⟩,
  ⟨ProcesalPenal.art538, [.hecho "titularDeLaAccionCivilMenorOIncapazSinRepresentacion"], .afirma, "ministerioPublicoSeguiraLaAccionCivil"⟩,
  ⟨ProcesalPenal.art539, [.hecho "querellanteSinMediosEconomicos"], .permite, "solicitarPatrocinioDelMinisterioPublico"⟩,
  ⟨ProcesalPenal.art544, [.hecho "estudiantesDeBufeteNoAbogados"], .prohibe, "asumirDeFormaAutonomaLaTareaDelDefensor"⟩
]

end Guatemala
