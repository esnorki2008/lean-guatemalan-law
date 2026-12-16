import Guatemala.Textos.Penal

namespace Guatemala

/- Lote 35: Código Penal, arts. 161–215: delitos contra el honor, la libertad e indemnidad sexual
   y la libertad y seguridad de la persona. No se modelan los artículos derogados (175–187, 194, 196, 200). -/
def reglasLote35 : List Regla := [
  ⟨Penal.art161, [.hecho "expresionOAccionEnDeshonraDescreditoOMenosprecio"], .afirma, "prisionDeDosMesesAUnAnio"⟩,
  ⟨Penal.art162, [.hecho "acusadoDeInjuria"], .niega, "admitirPruebaDeLaVerdadDeLaImputacion"⟩,
  ⟨Penal.art163, [.hecho "injuriasProvocadasOReciprocas"], .permite, "eximirDeResponsabilidadPenalAAmbasPartes"⟩,
  ⟨Penal.art164, [.hecho "imputacionPorMediosDeDivulgacionQueMenoscabanElHonor"], .afirma, "prisionDeDosACincoAniosPorDifamacion"⟩,
  ⟨Penal.art165, [.hecho "reproduceASabiendasInjuriasOCalumniasDeOtro"], .afirma, "sancionComoAutorDeDosACincoAnios"⟩,
  ⟨Penal.art166, [.hecho "opinionTecnicaSobreProduccionLiterariaArtisticaOCientifica", .negativo "animoDePerjudicar"], .exime, "responsabilidadPorCalumniaInjuriaODifamacion"⟩,
  ⟨Penal.art166, [.hecho "juicioPorRazonDeCometidoSobreCapacidadOConducta", .negativo "animoDePerjudicar"], .exime, "responsabilidadPorCalumniaInjuriaODifamacion"⟩,
  ⟨Penal.art168, [.hecho "retractacionPublicaAntesDeContestarLaQuerella", .hecho "ofendidoAceptaLaRetractacion"], .afirma, "cesaElProcesoPorCalumniaInjuriaODifamacion"⟩,
  ⟨Penal.art169, [.hecho "calumniaInjuriaODifamacion", .negativo "ofensaContraFuncionarioAutoridadOInstitucionDelEstado"], .requiere, "acusacionDeLaParteAgraviada"⟩,
  ⟨Penal.art170, [.hecho "accionDeCalumniaOInjuriaCausadaEnJuicio"], .requiere, "autorizacionDelJuezOTribunal"⟩,
  ⟨Penal.art171, [.hecho "ofensaALaMemoriaDeUnDifunto"], .afirma, "accionCorrespondeAlConyugeAscendientesDescendientesHermanosOHeredero"⟩,
  ⟨Penal.art172, [.hecho "perdonDeLaParteOfendidaEnCalumniaInjuriaODifamacionContraParticulares"], .afirma, "extingueLaResponsabilidadPenalOLaPena"⟩,
  ⟨Penal.art173, [.hecho "accesoCarnalConViolenciaFisicaOPsicologica"], .afirma, "prisionDeOchoADoceAnios"⟩,
  ⟨Penal.art173, [.hecho "accesoCarnalConVictimaMenorDeCatorceAnios"], .afirma, "violacionSiempre"⟩,
  ⟨Penal.art173Bis, [.hecho "actosConFinesSexualesConViolencia", .negativo "constituyeViolacion"], .afirma, "prisionDeCincoAOchoAnios"⟩,
  ⟨Penal.art174, [.hecho "delitoSexualConAccionConjuntaDeDosOMasPersonas"], .afirma, "penaAumentadaEnDosTerceras"⟩,
  ⟨Penal.art188, [.hecho "actosSexualesFrenteAMenoresOPersonasConIncapacidad"], .afirma, "prisionDeTresACincoAnios"⟩,
  ⟨Penal.art190, [.hecho "captaComunicacionesOImagenesIntimasSinConsentimiento"], .afirma, "prisionDeUnoATresAnios"⟩,
  ⟨Penal.art191, [.hecho "explotacionDePersonaMayorMedianteLaProstitucion"], .afirma, "prisionDeCincoADiezAniosYMultaDeCincuentaMilACienMilQuetzales"⟩,
  ⟨Penal.art192, [.hecho "explotacionDeProstitucionAgravada"], .afirma, "penaAumentadaEnUnaTercera"⟩,
  ⟨Penal.art193, [.hecho "remuneraActoSexualConMenorDeEdad"], .afirma, "prisionDeCincoAOchoAnios"⟩,
  ⟨Penal.art193Bis, [.hecho "remuneraActoSexualConMayorDeEdadATercero"], .afirma, "prisionDeTresACincoAnios"⟩,
  ⟨Penal.art193Ter, [.hecho "produccionDePornografiaDeMenores"], .afirma, "prisionDeSeisADiezAnios"⟩,
  ⟨Penal.art195, [.hecho "actosObscenosEnSitioPublico"], .afirma, "multaDeDoscientosADosMilQuetzales"⟩,
  ⟨Penal.art195Ter, [.hecho "poseeMaterialPornograficoDeMenoresASabiendas"], .afirma, "prisionDeDosACuatroAnios"⟩,
  ⟨Penal.art195Quater, [.hecho "explotacionSexualDeMenoresMedianteActividadesTuristicas"], .afirma, "prisionDeSeisADiezAniosYMultaDeCienMilAQuinientosMilQuetzales"⟩,
  ⟨Penal.art197, [.hecho "delitoContraLaLibertadEIndemnidadSexual"], .afirma, "accionPublicaPerseguibleDeOficio"⟩,
  ⟨Penal.art197, [.hecho "delitoContraLaLibertadEIndemnidadSexual", .hecho "perdonDeLaPersonaOfendida"], .niega, "extincionDeLaAccionPenal"⟩,
  ⟨Penal.art198, [.hecho "autorExtranjeroDeDelitoSexual"], .afirma, "expulsionDelTerritorioNacionalAlCumplirLaPenaPrincipal"⟩,
  ⟨Penal.art199, [.hecho "compliceConAbusoDeAutoridadOConfianzaEnDelitoSexual"], .afirma, "penaDeLosAutores"⟩,
  ⟨Penal.art201, [.hecho "plagioOSecuestroConPropositoDeRescate"], .afirma, "penaDeMuerteOPrisionMaxima"⟩,
  ⟨Penal.art202, [.hecho "reduceAUnaPersonaAServidumbre"], .afirma, "prisionDeDosADiezAnios"⟩,
  ⟨Penal.art203, [.hecho "encierraODetieneAOtroPrivandoloDeLibertad"], .afirma, "prisionDeUnoATresAnios"⟩,
  ⟨Penal.art203, [.hecho "proporcionaLugarParaLaDetencionIlegal"], .afirma, "prisionDeUnoATresAnios"⟩,
  ⟨Penal.art204, [.hecho "secuestroOEncierroConMasDeTresDias"], .afirma, "penaAumentadaEnUnaTercera"⟩,
  ⟨Penal.art205, [.hecho "particularAprehendeFueraDeLosCasosPermitidos"], .afirma, "multaDeCincuentaADoscientosQuetzales"⟩,
  ⟨Penal.art206, [.hecho "entraEnMoradaAjenaSinAutorizacionClandestinaOEngano"], .afirma, "prisionDeTresMesesADosAnios"⟩,
  ⟨Penal.art207, [.hecho "allanamientoConSimulacionDeAutoridadArmasOViolencia"], .afirma, "prisionDeDosACuatroAnios"⟩,
  ⟨Penal.art208, [.hecho "entraEnMoradaAjenaParaEvitarUnMalGrave"], .exime, "responsabilidadPorAllanamiento"⟩,
  ⟨Penal.art208, [.hecho "entraEnEstablecimientoAbiertoAlPublico"], .exime, "responsabilidadPorAllanamiento"⟩,
  ⟨Penal.art209, [.hecho "sustraeAMenorDeDoceAnios"], .afirma, "prisionDeUnoATresAnios"⟩,
  ⟨Penal.art210, [.hecho "encargadoDeMenorQueNoLoPresentaNiDaRazonSatisfactoria"], .afirma, "prisionDeUnoATresAnios"⟩,
  ⟨Penal.art211, [.hecho "sustraidoDesaparecidoSinProbarElParadero"], .afirma, "prisionDeSeisADoceAnios"⟩,
  ⟨Penal.art212, [.hecho "induceAMenorMayorDeDiezAniosAAbandonarElHogar"], .afirma, "prisionDeSeisMesesADosAnios"⟩,
  ⟨Penal.art213, [.hecho "entregaMenorACargoSinAnuencia"], .afirma, "multaDeCienAQuinientosQuetzales"⟩,
  ⟨Penal.art214, [.hecho "coaccionConViolenciaOIntimidacion"], .afirma, "prisionDeSeisMesesADosAnios"⟩,
  ⟨Penal.art215, [.hecho "amenazaDeMalContraLaPersonaHonraOPropiedad"], .afirma, "prisionDeSeisMesesATresAnios"⟩
]

end Guatemala
