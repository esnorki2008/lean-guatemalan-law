import Guatemala.Textos.Microfinanzas

namespace Guatemala

/- Lote 139: Ley de Entidades de Microfinanzas y Entes de Microfinanzas sin Fines de Lucro
   (Decreto 25-2016), arts. 5–84 seleccionados: constitución, capital, operaciones, suspensión,
   Fondo de Garantía y sanciones (unidades de multa). Plazos en días, meses y años. -/
def reglasLote139 : List Regla := [
  ⟨Microfinanzas.art5, [.hecho "entidadDeMicrofinanzas"], .requiere, "constituirseComoSociedadAnonimaConAccionesNominativas"⟩,
  ⟨Microfinanzas.art6, [.hecho "solicitudDeConstitucionDeEntidadDeMicrofinanzas"], .afirma, "laJuntaMonetariaOtorgaODeniegaAutorizacionConDictamenDeLaSuperintendencia"⟩,
  ⟨Microfinanzas.art7, [.hecho "autorizacionDeConstitucionNotificada", .maximo "mesesParaIniciarOperaciones" 6], .obliga, "iniciarOperaciones"⟩,
  ⟨Microfinanzas.art7, [.hecho "faltaDeInicioDeOperacionesEnElPlazo"], .afirma, "caducaLaAutorizacionOtorgada"⟩,
  ⟨Microfinanzas.art8, [.hecho "modificacionDeLaEscrituraConstitutiva", .negativo "soloAumentoDeCapitalAutorizado"], .requiere, "autorizacionDeLaJuntaMonetaria"⟩,
  ⟨Microfinanzas.art9, [.hecho "fusionOAdquisicionDeAccionesDeEntidadDeMicrofinanzas"], .requiere, "autorizacionDeLaJuntaMonetariaConDictamenDeLaSuperintendencia"⟩,
  ⟨Microfinanzas.art10, [.hecho "cesionDeCarteraDeCreditos"], .requiere, "autorizacionDeLaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art13, [.hecho "transformacionDeMicrofinancieraDeInversionEnDeAhorro"], .requiere, "autorizacionDeLaJuntaMonetariaYDictamenPrevioDeLaSuperintendencia"⟩,
  ⟨Microfinanzas.art14, [.hecho "microfinancieraDeAhorroYCreditoDeNuevaConstitucion", .minimo "dolaresDeCapitalPagadoInicial" 5000000], .requiere, "capitalPagadoMinimoInicialDeCincoMillonesDeDolares"⟩,
  ⟨Microfinanzas.art14, [.hecho "microfinancieraDeInversionYCreditoDeNuevaConstitucion", .minimo "dolaresDeCapitalPagadoInicial" 1800000], .requiere, "capitalPagadoMinimoInicialDeUnMillonOchocientosMilDolares"⟩,
  ⟨Microfinanzas.art15, [.hecho "aumentoDeCapitalAutorizado", .maximo "diasParaInformarALaSuperintendencia" 5], .obliga, "informarloALaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art15, [.hecho "pagoDeAumentoDeCapital"], .requiere, "realizarseTotalmenteEnEfectivo"⟩,
  ⟨Microfinanzas.art16, [.hecho "adquisicionDeParticipacionEnElCapitalPagado", .minimo "porcentajeDeParticipacion" 5], .requiere, "autorizacionDeLaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art17, [.hecho "consejoDeAdministracionDeEntidadDeMicrofinanzas", .minimo "administradores" 3], .requiere, "tresOMasAdministradores"⟩,
  ⟨Microfinanzas.art19, [.hecho "miembroDelConsejoOGerenteGeneral"], .afirma, "responsableCivilAdministrativaYPenalmentePorSusAccionesYOmisiones"⟩,
  ⟨Microfinanzas.art21, [.hecho "entidadDeMicrofinanzas"], .permite, "formarParteDeUnGrupoFinanciero"⟩,
  ⟨Microfinanzas.art23, [.hecho "tasasDeInteresComisionesYCargos"], .afirma, "pactadosLibrementeConLosUsuarios"⟩,
  ⟨Microfinanzas.art24, [.hecho "cambioDeHorarioDeAtencion", .minimo "diasDeAnticipacionAlaSuperintendencia" 5], .obliga, "comunicarloALaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art26, [.hecho "entidadDeMicrofinanzas"], .prohibe, "recibirDepositosMonetarios"⟩,
  ⟨Microfinanzas.art26, [.hecho "entidadDeMicrofinanzas"], .prohibe, "comprarYVenderTitulosValoresPorCuentaAjena"⟩,
  ⟨Microfinanzas.art29, [.hecho "gastosDeOrganizacion", .maximo "porcentajeDelCapitalPagadoInicial" 5], .permite, "computarlosComoGastosDeOrganizacion"⟩,
  ⟨Microfinanzas.art29, [.hecho "gastosDeOrganizacion", .maximo "anosDeAmortizacion" 5], .obliga, "amortizarlos"⟩,
  ⟨Microfinanzas.art31, [.hecho "concesionDeFinanciamiento"], .requiere, "cerciorarseDeLaCapacidadDeGenerarFlujosDelSolicitante"⟩,
  ⟨Microfinanzas.art32, [.hecho "creditoConcedidoPorEntidadDeMicrofinanzas"], .requiere, "garantiaFiduciariaHipotecariaPrendariaOMobiliaria"⟩,
  ⟨Microfinanzas.art33, [.hecho "activosConExposicionARiesgos"], .obliga, "valuarlosYConstituirReservasOProvisiones"⟩,
  ⟨Microfinanzas.art37, [.hecho "captacionesDeLaEntidad"], .obliga, "mantenerReservaDeLiquidezEnElBancoDeGuatemala"⟩,
  ⟨Microfinanzas.art41, [.hecho "entidadDeMicrofinanzas"], .obliga, "obtenerCalificacionDeRiesgosAnualmente"⟩,
  ⟨Microfinanzas.art44, [.hecho "capitalComplementario"], .afirma, "aceptableComoPatrimonioComputableHastaLaSumaDelCapitalPrimario"⟩,
  ⟨Microfinanzas.art46, [.hecho "patrimonioComputableMenorAlRequerido"], .afirma, "deficienciaPatrimonial"⟩,
  ⟨Microfinanzas.art47, [.hecho "deficienciaPatrimonial"], .obliga, "informarInmediatamenteALaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art51, [.hecho "entidadQueHaSuspendidoElPagoDeSusObligaciones"], .obliga, "juntaMonetariaSuspenderDeInmediatoSusOperaciones"⟩,
  ⟨Microfinanzas.art51, [.hecho "deficienciaPatrimonial", .minimo "porcentajeDelPatrimonioRequerido" 51], .obliga, "juntaMonetariaSuspenderDeInmediatoSusOperaciones"⟩,
  ⟨Microfinanzas.art52, [.hecho "liquidacionVoluntariaAnteJuez"], .requiere, "autorizacionPreviaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art53, [.hecho "regimenDeSuspension"], .prohibe, "entidadContraerNuevasObligaciones"⟩,
  ⟨Microfinanzas.art60, [.hecho "transferenciaDeActivosYPasivosConcluida", .maximo "diasParaInformeDeLaJuntaDeExclusion" 5], .obliga, "rendirInformeEscritoALaJuntaMonetaria"⟩,
  ⟨Microfinanzas.art61, [.hecho "informeDeLaJuntaDeExclusionRecibido", .maximo "diasParaInstruirALaSuperintendencia" 15], .obliga, "juntaMonetariaInstruirParaSolicitarLaQuiebra"⟩,
  ⟨Microfinanzas.art66, [.hecho "depositanteOInversionistaEnEntidadDeMicrofinanzas", .maximo "quetzalesDeCobertura" 20000], .afirma, "elFondoCubreHastaVeinteMilQuetzalesPorPersona"⟩,
  ⟨Microfinanzas.art68, [.hecho "aporteDeLaEntidadAlFondoAlcanzaElCincoPorCiento"], .afirma, "cesaLaObligacionDeAportarCuotas"⟩,
  ⟨Microfinanzas.art69, [.hecho "recursosDelFondoDeGarantiaDeDepositantes"], .afirma, "administradosPorElBancoDeGuatemala"⟩,
  ⟨Microfinanzas.art72, [.hecho "fondoDeGarantiaDeDepositantes"], .afirma, "sujetoALaVigilanciaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art76, [.hecho "primeraInfraccionDeLaEntidad", .intervalo "unidadesDeMulta" 500 40000], .afirma, "sancionPecuniariaSegunLaGravedad"⟩,
  ⟨Microfinanzas.art76, [.hecho "segundaInfraccionDeLaMismaNaturaleza"], .afirma, "sancionIgualAlDobleDeLaPrimera"⟩,
  ⟨Microfinanzas.art76, [.hecho "terceraOSiguienteInfraccionDeLaMismaNaturaleza"], .afirma, "sancionIgualAlDobleDeLaUltimaImpuesta"⟩,
  ⟨Microfinanzas.art78, [.hecho "vigilanciaEInspeccionDeEntidadesDeMicrofinanzas"], .afirma, "correspondeALaSuperintendenciaDeBancos"⟩,
  ⟨Microfinanzas.art83, [.hecho "enteDeMicrofinanzasSinFinesDeLucro"], .obliga, "establecerMecanismosDeAdministracionDeRiesgos"⟩
]

end Guatemala
