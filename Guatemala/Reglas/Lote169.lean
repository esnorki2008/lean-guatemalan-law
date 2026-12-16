import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 169: Código Civil, prenda, sucesiones, albaceazgo, Registro de la Propiedad y negocio jurídico
   (arts. 897–1415 seleccionados con reglas explícitas). -/
def reglasLote169 : List Regla := [
  ⟨Civil.art897, [.hecho "perdidaDeLaPrendaPorCasoFortuitoDespuesDelPago", .negativo "justaCausaParaRetenerla"], .obliga, "depositarioPagarElValorDeLaPrenda"⟩,
  ⟨Civil.art952, [.hecho "bienesAdjudicadosPorTestamentoVacantesPorMuerteDelAdjudicatario"], .afirma, "pasanPorDerechoDeRepresentacionSalvoDisposicionDelTestador"⟩,
  ⟨Civil.art962, [.hecho "testamentoCerradoAutorizado"], .obliga, "notarioEntregarloAlTestadorYTranscribirElActaEnElProtocolo"⟩,
  ⟨Civil.art976, [.hecho "guatemaltecoEnPaisExtranjero"], .permite, "testarAnteAgenteDiplomaticoOConsular"⟩,
  ⟨Civil.art984, [.hecho "testamentoQueDaPorCausaLaMuerteDelHeredero", .hecho "noticiaDeLaMuerteFalsa"], .afirma, "valeElTestamentoAnterior"⟩,
  ⟨Civil.art1000, [.hecho "herenciaOLegadoHastaCiertoDia", .hecho "pasaElDiaSenalado"], .prohibe, "retenerLosBienesNiHacerseDeLosFrutos"⟩,
  ⟨Civil.art1007, [.hecho "legadoDeCreditoOPerdonDeDeuda"], .afirma, "surteEfectoSoloEnLaParteSubsistenteAlMorirElTestador"⟩,
  ⟨Civil.art1014, [.hecho "cosaLegada"], .obliga, "entregarseConSusAccesoriosYEnElEstadoDelDiaDeLaMuerte"⟩,
  ⟨Civil.art1017, [.hecho "cosaLegadaEmpenadaPorObligacionDeLaHerencia"], .obliga, "herederoPagarLaObligacion"⟩,
  ⟨Civil.art1020, [.hecho "legadosPorPagar"], .obliga, "cumplirLaDisposicionDelTestadorEnModoOrdenYTiempo"⟩,
  ⟨Civil.art1024, [.hecho "herederoLegatarioDeUnaCosa", .hecho "valorMasHerenciaMenorQueLaCuartaParteDeLaHerencia", .negativo "disposicionContrariaDelTestador"], .derecho, "completarLaCuartaPartePrevioProrrataDeLosDemasLegados"⟩,
  ⟨Civil.art1047, [.hecho "albaceazgo"], .permite, "conferirseAUnaOMasPersonasMancomunadamenteOSucesivamente"⟩,
  ⟨Civil.art1052, [.hecho "herenciaSinDineroSuficienteParaDeudasYLegados"], .obliga, "albaceasPromoverLaVentaDeMueblesYLuegoInmuebles"⟩,
  ⟨Civil.art1059, [.hecho "testadorAmpliaElPlazoDelAlbaceazgoSinSenalarlo"], .afirma, "seEntiendeProrrogadoPorUnAno"⟩,
  ⟨Civil.art1060, [.hecho "prorrogaDelAlbaceazgoPorMayoria", .maximo "anosDeProrroga" 1], .permite, "herederosYLegatariosProrrogarElPlazo"⟩,
  ⟨Civil.art1074, [.hecho "sucesionIntestada", .negativo "existenParientes"], .afirma, "llamadosElEstadoYLasUniversidadesPorPartesIguales"⟩,
  ⟨Civil.art1074, [.hecho "sucesionIntestada"], .afirma, "elParienteMasProximoExcluyeAlMasRemotoSalvoRepresentacion"⟩,
  ⟨Civil.art1081, [.hecho "reglasDeSucesionIntestada"], .afirma, "sinPerjuicioDeLosDerechosDeRepresentacionYAlimentos"⟩,
  ⟨Civil.art1096, [.hecho "muereUnHeredero", .hecho "dejaDosOMasHerederos"], .afirma, "procedenDeConsunoBajoUnaMismaRepresentacion"⟩,
  ⟨Civil.art1121, [.hecho "particionSinDoloOMalaFe", .hecho "titularPreteridoPorTituloPosterior"], .afirma, "noSeRescindeLaParticion"⟩,
  ⟨Civil.art1134, [.hecho "inscripcionRelativaABienAnteriormenteInscrito"], .afirma, "seOmitenCircunstanciasYSeCitaElNumeroDeInscripcionPrevia"⟩,
  ⟨Civil.art1147, [.hecho "accionRescisoriaOResolutoria", .hecho "terceroInscribioSuDerecho"], .afirma, "noPerjudicaAlTercero"⟩,
  ⟨Civil.art1149, [.hecho "demandanteDeLaPropiedadODerechosRealesSobreInmuebles"], .derecho, "obtenerAnotacionDeDemanda"⟩,
  ⟨Civil.art1217, [.hecho "inspeccionDelRegistro"], .afirma, "aCargoDelJuezDePrimeraInstanciaDeLoCivilDesignadoAnualmentePorLaCorte"⟩,
  ⟨Civil.art1255, [.hecho "incapacidadRelativaDeUnaParteConocidaPorLaOtra"], .prohibe, "invocarlaLaOtraParteEnSuBeneficio"⟩,
  ⟨Civil.art1261, [.hecho "sugestionOArtificioParaInducirAError"], .afirma, "dolo"⟩,
  ⟨Civil.art1268, [.hecho "ratificaLaVoluntadOReclamaFueraDelTerminoDePrescripcion"], .afirma, "negocioAdquiereTodaValidez"⟩,
  ⟨Civil.art1274, [.hecho "negocioSujetoACondicionDentroDeUnTermino", .hecho "pasaElTerminoSinCumplirseLaCondicion"], .afirma, "caducaElNegocio"⟩,
  ⟨Civil.art1275, [.hecho "condicionDeQueNoSeVerifiqueCiertoAcontecimiento", .hecho "pasaElTermino"], .afirma, "seEntiendeCumplidaLaCondicion"⟩,
  ⟨Civil.art1280, [.hecho "pagoAntesDelVencimientoDelPlazo", .hecho "ignorabaElPlazo"], .derecho, "reclamarIntereses"⟩,
  ⟨Civil.art1298, [.hecho "pagoEnEstadoDeInsolvenciaPorObligacionNoExigible"], .afirma, "revocable"⟩,
  ⟨Civil.art1299, [.hecho "pagoAnticipadoDeConcursadoOQuebrado", .maximo "diasAntesDeLaCesacionDePagos" 10], .afirma, "sePresumeFraudulento"⟩,
  ⟨Civil.art1310, [.hecho "nulidadPorVicioDelConsentimiento"], .afirma, "soloLaIntentaLaParteViciadaOQuienResulteDirectamentePerjudicado"⟩,
  ⟨Civil.art1311, [.hecho "menorIncapazOAusenteSinFormalidadesLegales"], .afirma, "laAccionDeNulidadCorrespondeASuRepresentanteLegalOAlMinisterioPublico"⟩,
  ⟨Civil.art1315, [.hecho "ambasPartesPercibieronFrutosOIntereses"], .afirma, "compensablesHastaLaNotificacionDeLaDemandaDeNulidad"⟩,
  ⟨Civil.art1360, [.hecho "deudorSolidarioQueNoOponePrescripcionNiExcepcionesComunes"], .afirma, "pierdeElDerechoDeRepetirContraLosDemas"⟩,
  ⟨Civil.art1415, [.hecho "acreedorSeOponeARecibirInmueble", .hecho "deudorRequirioAlAcreedor"], .permite, "deudorObtenerNombramientoDeInterventor"⟩
]

end Guatemala
