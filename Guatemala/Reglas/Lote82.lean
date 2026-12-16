import Guatemala.Textos.Corrupcion

namespace Guatemala

/- Lote 82: Ley contra la Corrupción (Decreto 31-2012): reformas al Código Penal (agravante del abuso de
   cargo, inhabilitación, prescripción) y tipos penales contra la administración pública y de justicia.
   Multas en quetzales; penas en años; aumentos en fracciones expresados en el objeto. -/
def reglasLote82 : List Regla := [
  ⟨Corrupcion.art1, [.hecho "funcionarioOEmpleadoPublicoQueAbusandoDelCargoCometeCualquierDelito"], .afirma, "penaDelDelitoAumentadaEnUnaCuartaParte"⟩,
  ⟨Corrupcion.art6, [.hecho "delitoContraLaAdministracionPublicaOLaAdministracionDeJusticia"], .afirma, "seImponeInhabilitacionAbsolutaOEspecialConLaPenaPrincipal"⟩,
  ⟨Corrupcion.art6, [.hecho "delitoContraLaAdministracionPublicaOLaAdministracionDeJusticia", .minimo "anosDeInhabilitacion" 4], .afirma, "inhabilitacionNoInferiorACuatroAnios"⟩,
  ⟨Corrupcion.art7, [.hecho "delitoContraLaAdministracionPublicaCometidoPorFuncionario", .hecho "transcurridoElDobleDelTiempoDeLaPrescripcionDeLaPena"], .afirma, "seExtingueLaPenaPorPrescripcion"⟩,
  ⟨Corrupcion.art8, [.hecho "delitoContraLaAdministracionPublicaOLaAdministracionDeJusticia"], .afirma, "prescripcionDeLaAccionPenalCuentaDesdeElCeseDelFuncionarioEnElCargo"⟩,
  ⟨Corrupcion.art8, [.hecho "delitoContraLaAdministracionPublicaOLaAdministracionDeJusticia"], .afirma, "seAplicaATodosLosParticipesSinExcepcion"⟩,
  ⟨Corrupcion.art14, [.hecho "funcionarioOEmpleadoPublicoQueAbusaDelCargoYOrdenaORealizaActoArbitrarioOIlegal"], .afirma, "abusoDeAutoridadPrisionDeTresASeisAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art14, [.hecho "funcionarioOEmpleadoPublicoQueUsaApremiosIlegitimosOInnecesarios"], .afirma, "igualSancionQueElAbusoDeAutoridad"⟩,
  ⟨Corrupcion.art15, [.hecho "funcionarioOEmpleadoPublicoQueOmiteRehusaORetardaActoPropioDeSuFuncion"], .afirma, "incumplimientoDeDeberesPrisionDeTresASeisAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art16, [.hecho "obligadoAPresentarDeclaracionJuradaPatrimonial", .hecho "omiteHacerloTranscurridosSesentaDiasDeLaTomaDePosesion"], .afirma, "multaIgualAlSueldoMensualPorLosMesesDeAtraso"⟩,
  ⟨Corrupcion.art16, [.hecho "obligadoAPresentarDeclaracionJuradaPatrimonial", .minimo "diasDespuesDeLaTomaDePosesion" 61], .afirma, "incumplimientoDelDeberDeDeclaracionJurada"⟩,
  ⟨Corrupcion.art17, [.hecho "funcionarioQueIncurreEnFalsedadEnDeclaracionJuradaDeBienesAnteLaContraloria"], .afirma, "prisionDeDosASeisAnosMultaDeVeinticincoMilADoscientosMilQuetzalesEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art17, [.hecho "falsedadEnDeclaracionJuradaPatrimonial"], .afirma, "accionPenalIndependienteDeLosProcesosPorCuentas"⟩,
  ⟨Corrupcion.art22, [.hecho "funcionarioQueSolicitaOAceptaBeneficioParaRealizarOmitirORetardarUnActoDeSuCargo"], .afirma, "cohechoPasivoPrisionDeCincoADiezAnosMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art22, [.hecho "funcionarioQueObligaAlFavorDadivaOPromesa"], .afirma, "penaDelCohechoPasivoAumentadaEnUnaTerceraParte"⟩,
  ⟨Corrupcion.art23, [.hecho "personaQueOfreceOEntregaBeneficioAFuncionarioParaQueRealiceOmitaORetardeUnActo"], .afirma, "cohechoActivoPrisionDeCincoADiezAnosMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art24, [.hecho "personaQueOfreceBeneficioAFuncionarioDeOtroEstadoOOrganizacionInternacional"], .afirma, "cohechoActivoTransnacionalPrisionDeCincoADiezAnosYMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art25, [.hecho "funcionarioDeOtroEstadoQueSolicitaOAceptaBeneficioParaRealizarOOmitirUnActo"], .afirma, "cohechoPasivoTransnacionalPrisionDeCincoADiezAnosYMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art26, [.hecho "cohechoQueVulneraElRegimenTributario", .hecho "denunciaOCoadyuvanciaParaObtenerPruebas"], .exime, "responsabilidadPenalDeLaPersonaQueDenuncia"⟩,
  ⟨Corrupcion.art27, [.hecho "funcionarioQueSustraeOConsienteQueOtroSustraigaBienesQueCustodia"], .afirma, "peculadoPorSustraccionPrisionDeCincoADiezAnosMultaDeDiezMilACincuentaMilQuetzales"⟩,
  ⟨Corrupcion.art27, [.hecho "bienesDestinadosAFinesAsistencialesOProgramasDeApoyoSocial"], .afirma, "penaDelPeculadoAumentadaEnDosTercerasPartes"⟩,
  ⟨Corrupcion.art28, [.hecho "funcionarioQueUsaVehiculosMaquinariaOEquipoPublicoEnProvechoPropioODeTerceros"], .afirma, "peculadoPorUsoPrisionDeTresACincoAnosMultaDeDiezMilACincuentaMilQuetzales"⟩,
  ⟨Corrupcion.art29, [.hecho "funcionarioQuePorNegligenciaDaOcasionASustraccionDeBienesPublicos"], .afirma, "peculadoCulposoPrisionDeUnoATresAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art29, [.hecho "bienesDestinadosAFinesAsistencialesOProgramasDeApoyoSocial"], .afirma, "penaDelPeculadoCulposoAumentadaEnUnaTerceraParte"⟩,
  ⟨Corrupcion.art30, [.hecho "funcionarioQueDaALosBienesQueAdministraUnaAplicacionDiferenteALaDestinada"], .afirma, "malversacionPrisionDeDosASeisAnosMultaDeVeinteMilACincuentaMilQuetzales"⟩,
  ⟨Corrupcion.art30, [.hecho "malversacionQueOcasionaDanoOEntorpecimientoDelServicio"], .afirma, "penaDeLaMalversacionAumentadaEnUnaTerceraParte"⟩,
  ⟨Corrupcion.art30, [.hecho "bienesDestinadosAFinesAsistencialesOProgramasDeApoyoSocial"], .afirma, "penaDeLaMalversacionAumentadaEnDosTercerasPartes"⟩,
  ⟨Corrupcion.art31, [.hecho "funcionarioOHastaCincoAniosDespuesDelCeseQueObtieneBeneficioPatrimonialInjustificado"], .afirma, "enriquecimientoIlicitoPrisionDeCincoADiezAnosMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art32, [.hecho "particularQueManejaRecursosPublicosYObtieneBeneficioPatrimonialInjustificado"], .afirma, "enriquecimientoIlicitoDeParticularesPrisionDeCuatroAOchoAnosMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art33, [.hecho "personaQuePrestaSuNombreOSuRazonSocialParaColaborarEnDelitosContraLaAdministracionPublica"], .afirma, "testaferratoPrisionDeCincoADiezAnosMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art35, [.hecho "personaQueInfluyeEnFuncionarioPrevaliendoseDeSuJerarquiaOAmistadParaObtenerBeneficioIndebido"], .afirma, "traficoDeInfluenciasPrisionDeDosASeisAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art36, [.hecho "funcionarioOParticularQueInterviniendoEnContratosConElEstadoUsaArtificioParaDefraudarlo"], .afirma, "fraudeEnLaAdministracionPublicaPrisionDeCincoADiezAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art36, [.hecho "operacionDestinadaAFinesAsistencialesOProgramasDeApoyoSocial"], .afirma, "penaDelFraudeAumentadaEnDosTercerasPartes"⟩,
  ⟨Corrupcion.art37, [.hecho "funcionarioQueSolicitaOCobraComisionParaAdjudicarContratoUObraPublica"], .afirma, "cobroIlegalDeComisionesPrisionDeCincoADiezAnosMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art38, [.hecho "funcionarioQueExigeImpuestoContribucionTasaOArbitrioIlegalesOMayoresALosQueCorresponden"], .afirma, "exaccionesIlegalesPrisionDeUnoATresAnosMultaDeCincoMilAVeinticincoMilQuetzales"⟩,
  ⟨Corrupcion.art38, [.hecho "funcionarioQueConvierteEnProvechoPropioElProductoDeLasExacciones"], .afirma, "penaAumentadaEnUnaTerceraParte"⟩,
  ⟨Corrupcion.art40, [.hecho "personaQueInfluyeEnOtraParaEvitarQueProporcioneInformacionOMediosDePrueba"], .afirma, "obstaculizacionALaAccionPenal"⟩,
  ⟨Corrupcion.art41, [.hecho "funcionarioDelMinisterioPublicoODelOrganismoJudicialQueRepresentaAUnaParteEnAsuntoEnQueIntervino"], .afirma, "representacionIlegalPrisionDeDosACincoAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art42, [.hecho "juezQueNoDaCursoASolicitudLegalOQueRetardaLaAdministracionDeJusticia"], .afirma, "retardoDeJusticiaPrisionDeDosACuatroAnosMultaDeCienMilAQuinientosMilQuetzales"⟩,
  ⟨Corrupcion.art43, [.hecho "funcionarioQueMaliciosamenteDesviaLaInvestigacionOOcultaEvidencia"], .afirma, "denegacionDeJusticiaPrisionDeTresAOchoAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art43, [.hecho "juezQueSeNiegaAJuzgarBajoPretextoDeOscuridadInsuficienciaOSilencioDeLaLey"], .afirma, "denegacionDeJusticiaPrisionDeTresAOchoAnosEInhabilitacionEspecial"⟩,
  ⟨Corrupcion.art47, [.hecho "decretoPublicadoEnElDiarioOficial"], .afirma, "vigenteOchoDiasDespuesDeSuPublicacion"⟩
]

end Guatemala
