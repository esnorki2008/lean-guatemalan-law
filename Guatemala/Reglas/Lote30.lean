import Guatemala.Textos.Narcoactividad
import Guatemala.Textos.Lavado

namespace Guatemala

/- Lote 30: Ley contra la Narcoactividad (Decreto 48-92) y Ley contra el Lavado de Dinero (Decreto 67-2001).
   Penas como objetos `.afirma`; montos en quetzales. -/
def reglasLote30 : List Regla := [
  ⟨Narcoactividad.art14, [.hecho "multaNoPagada"], .afirma, "conversionEnPrisionEntreCincoYCienQuetzalesPorDia"⟩,
  ⟨Narcoactividad.art14, [.hecho "multaNoPagada", .hecho "penaDePrisionImpuesta"], .afirma, "conversionComienzaAlCumplirseLaPrision"⟩,
  ⟨Narcoactividad.art15, [.hecho "prisionPorDelitoDeNarcoactividad", .maximo "aniosDePrision" 5], .permite, "conmutacion"⟩,
  ⟨Narcoactividad.art15, [.hecho "prisionPorDelitoDeNarcoactividad", .minimo "aniosDePrision" 6], .niega, "conmutacion"⟩,
  ⟨Narcoactividad.art16, [.hecho "condenaDePrisionPorNarcoactividad", .maximo "aniosDePrision" 3], .permite, "suspensionCondicionalDeLaPena"⟩,
  ⟨Narcoactividad.art16, [.hecho "condenaDePrisionPorNarcoactividad", .minimo "aniosDePrision" 4], .niega, "suspensionCondicionalDeLaPena"⟩,
  ⟨Narcoactividad.art20, [.hecho "complice"], .afirma, "penaDelAutorDisminuidaEnUnaTercera"⟩,
  ⟨Narcoactividad.art22, [.hecho "colaboracionEspontaneaConInformacionAnteJuez"], .permite, "rebajarLaPenaHastaUnCuartoDelMinimo"⟩,
  ⟨Narcoactividad.art24, [.hecho "medidaDeSeguridadYCorreccion"], .requiere, "revisionCadaAnio"⟩,
  ⟨Narcoactividad.art35, [.hecho "transitoInternacionalDeDrogasSinAutorizacion"], .afirma, "prisionDeDoceAVeinteAniosYMultaDeCincuentaMilAUnMillonDeQuetzales"⟩,
  ⟨Narcoactividad.art36, [.hecho "siembraOCultivoDeDrogasSinAutorizacion"], .afirma, "prisionDeCincoAVeinteAniosYMultaDeDiezMilACienMilQuetzales"⟩,
  ⟨Narcoactividad.art37, [.hecho "fabricacionOTransformacionDeDrogasSinAutorizacion"], .afirma, "prisionDeOchoAVeinteAniosYMultaDeCincuentaMilAUnMillonDeQuetzales"⟩,
  ⟨Narcoactividad.art38, [.hecho "comercioTraficoOAlmacenamientoIlicitoDeDrogas"], .afirma, "prisionDeDoceAVeinteAniosYMultaDeCincuentaMilAUnMillonDeQuetzales"⟩,
  ⟨Narcoactividad.art39, [.hecho "posesionParaElPropioConsumo"], .afirma, "prisionDeCuatroMesesADosAniosYMultaDeDoscientosADiezMilQuetzales"⟩,
  ⟨Narcoactividad.art40, [.hecho "promocionOFomentoDelTraficoOUsoIndebidoDeDrogas"], .afirma, "prisionDeSeisADiezAniosYMultaDeDiezMilACienMilQuetzales"⟩,
  ⟨Narcoactividad.art41, [.hecho "facilitacionDeMediosParaElTraficoDeDrogas"], .afirma, "prisionDeCincoADiezAniosYMultaDeDiezMilACienMilQuetzales"⟩,
  ⟨Narcoactividad.art42, [.hecho "alteracionOFalsificacionDeRecetasMedicasParaObtenerDrogas"], .afirma, "prisionDeCuatroMesesADosAniosYMultaDeDoscientosADiezMilQuetzales"⟩,
  ⟨Narcoactividad.art43, [.hecho "expendioIlicitoDeMedicinasConDrogas"], .afirma, "prisionDeTresACincoAniosYMultaDeDosMilADiezMilQuetzales"⟩,
  ⟨Narcoactividad.art44, [.hecho "facultativoQueRecetaOSuministraDrogasSinIndicacionTerapeutica"], .afirma, "prisionDeTresACincoAniosMultaEInhabilitacionProfesional"⟩,
  ⟨Narcoactividad.art45, [.hecho "transaccionesConProductosDeActividadesIlicitasDeNarcoactividad"], .afirma, "prisionDeSeisAVeinteAnios"⟩,
  ⟨Narcoactividad.art46, [.hecho "bienesAdquiridosEnLosSieteAniosAnterioresAlProcesamiento"], .afirma, "presuncionDeProcedenciaDeDelitosDeNarcoactividad"⟩,
  ⟨Narcoactividad.art47, [.hecho "asociacionDeDosOMasPersonasParaElTraficoDeDrogas"], .afirma, "penaPorElSoloHechoDeAsociarse"⟩,
  ⟨Narcoactividad.art48, [.hecho "funcionarioQueContribuyeALaImpunidadOEvasion"], .afirma, "prisionDeSeisAQuinceAniosEInhabilitacionDefinitiva"⟩,
  ⟨Narcoactividad.art49, [.hecho "promocionOEstimuloALaDrogadiccion"], .afirma, "prisionDeDosACincoAniosYMultaDeCincoMilACienMilQuetzales"⟩,
  ⟨Narcoactividad.art50, [.hecho "encubrimientoRealDeDelitoDeNarcoactividad"], .afirma, "prisionDeTresACincoAniosYMultaDeMilACienMilQuetzales"⟩,
  ⟨Narcoactividad.art51, [.hecho "encubrimientoPersonalDeDelitoDeNarcoactividad"], .afirma, "prisionDeDosACincoAniosYMultaDeMilACienMilQuetzales"⟩,
  ⟨Narcoactividad.art52, [.hecho "delitoDeNarcoactividadConResultadoDeMuerte"], .afirma, "penaDeMuerteOTreintaAniosDePrision"⟩,
  ⟨Narcoactividad.art52, [.hecho "delitoDeNarcoactividadConResultadoDeLesionesGraves"], .afirma, "prisionDeDoceAVeinteAnios"⟩,
  ⟨Lavado.art2Bis, [.hecho "delitoDeLavadoDeDinero"], .afirma, "autonomoSinRequerirCondenaPorElDelitoOrigen"⟩,
  ⟨Lavado.art4, [.hecho "lavadoDeDineroPersonaIndividual"], .afirma, "prisionInconmutableDeSeisAVeinteAniosYMultaIgualAlValorDeLosBienes"⟩,
  ⟨Lavado.art4, [.hecho "lavadoDeDineroPersonaIndividual"], .afirma, "publicacionDeLaSentenciaEnDosMediosEscritos"⟩,
  ⟨Lavado.art6, [.hecho "conspiracionProposicionOTentativaDeLavado"], .afirma, "penaDelDelitoConsumadoRebajadaEnUnaTercera"⟩,
  ⟨Lavado.art7, [.hecho "lavadoPorFuncionarioOEmpleadoPublicoOCargoDeEleccion"], .afirma, "penaAumentadaEnUnaTercera"⟩,
  ⟨Lavado.art7, [.hecho "lavadoPorFuncionarioOEmpleadoPublicoOCargoDeEleccion"], .afirma, "inhabilitacionEspecialPorElDobleDelTiempoDeLaPrision"⟩,
  ⟨Lavado.art9, [.hecho "persecucionDelLavadoDeDinero"], .afirma, "procedimientoDeAccionPublicaDelCodigoProcesalPenal"⟩,
  ⟨Lavado.art10, [.hecho "procedimientoPreparatorioPorLavado"], .afirma, "diligenciasReservadas"⟩,
  ⟨Lavado.art11, [.hecho "juezOTribunalDelCasoDeLavado"], .permite, "dictarProvidenciaCautelarSinNotificacionNiAudienciaPrevias"⟩,
  ⟨Lavado.art12, [.hecho "peligroPorLaDemora"], .permite, "ministerioPublicoIncautarEmbargarOInmovilizar"⟩,
  ⟨Lavado.art12, [.hecho "incautacionPorPeligroDeDemora"], .requiere, "convalidacionJudicialInmediata"⟩,
  ⟨Lavado.art14, [.hecho "providenciaCautelarDecretada"], .afirma, "revisableEnCualquierTiempoGarantizandoAudiencia"⟩,
  ⟨Lavado.art16, [.hecho "terceroDeBuenaFe"], .afirma, "quedanASalvoSusDerechos"⟩,
  ⟨Lavado.art19, [.hecho "personaObligada"], .obliga, "adoptarProgramasYControlesInternosContraElLavado"⟩,
  ⟨Lavado.art20, [.hecho "personaObligada"], .prohibe, "mantenerCuentasAnonimasONombresFicticios"⟩,
  ⟨Lavado.art23, [.hecho "registrosDePersonaObligada", .minimo "aniosDeConservacion" 5], .afirma, "conservacionConforme"⟩,
  ⟨Lavado.art23, [.hecho "registrosDePersonaObligada", .maximo "aniosDeConservacion" 4], .niega, "conservacionConforme"⟩,
  ⟨Lavado.art24, [.hecho "transaccionEnEfectivo", .minimo "dolaresDeLaTransaccion" 10001], .obliga, "registroDiarioEnFormulariosDeLaIVE"⟩,
  ⟨Lavado.art24, [.hecho "transaccionEnEfectivo", .maximo "dolaresDeLaTransaccion" 10000], .niega, "obligacionDeRegistroDiario"⟩,
  ⟨Lavado.art25, [.hecho "transporteDeEfectivoDesdeOHaciaElExterior", .minimo "dolaresTransportados" 10001], .obliga, "declararloEnElPuertoDeSalidaOEntrada"⟩,
  ⟨Lavado.art25, [.hecho "transporteDeEfectivoDesdeOHaciaElExterior", .maximo "dolaresTransportados" 10000], .niega, "obligacionDeDeclarar"⟩,
  ⟨Lavado.art26, [.hecho "transaccionSospechosaOInusual"], .obliga, "comunicarInmediatamenteALaIntendenciaDeVerificacionEspecial"⟩
]

end Guatemala
