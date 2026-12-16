import Guatemala.Textos.ActualizacionTributaria

namespace Guatemala

/- Lote 228: Ley de Actualización Tributaria (Decreto 10-2012), artículos restantes con
   cifras y plazos expresos: aduanas, impuesto sobre circulación de vehículos (reformas a
   los arts. 10 a 20 del Decreto 70-94), timbres y disposiciones transitorias. Las
   tarifas se codifican con el hecho que las determina y la cifra en quetzales. -/
def reglasLote228 : List Regla := [
  ⟨ActualizacionTributaria.art140, [.hecho "enajenacionDeVehiculoImportadoConExencion"], .requiere, "autorizacionDeLaSuperintendenciaDeAdministracionTributaria"⟩,
  ⟨ActualizacionTributaria.art140, [.hecho "enajenacionAutorizadaDeVehiculoImportadoConExencion"], .obliga, "adquirentePagarDerechosArancelariosEImpuestosDeImportacion"⟩,
  ⟨ActualizacionTributaria.art144, [.hecho "transportistaConDosSancionesFirmesPorManifiestoDeCarga", .minimo "infraccionesFirmesDelManifiesto" 2], .afirma, "multaDeDosMilPesosCentroamericanosDesdeLaTerceraInfraccion"⟩,
  ⟨ActualizacionTributaria.art159, [.hecho "vehiculoSerieParticularDelAnoEnCursoODelSiguiente"], .afirma, "tipoImpositivoDeDosPorCientoSobreElValor"⟩,
  ⟨ActualizacionTributaria.art159, [.hecho "vehiculoSerieParticularDeCincoAnosUnDiaASeisAnos"], .afirma, "tipoImpositivoDeUnoPorCientoSobreElValor"⟩,
  ⟨ActualizacionTributaria.art159, [.hecho "vehiculoSerieParticularDeNueveAnosUnDiaYMas"], .afirma, "tipoImpositivoDeCeroPuntoDosPorCientoSobreElValor"⟩,
  ⟨ActualizacionTributaria.art160, [.hecho "impuestoSobreCirculacionDeVehiculoParticular", .minimo "quetzalesDeImpuestoAnual" 220], .afirma, "montoDelImpuestoConforme"⟩,
  ⟨ActualizacionTributaria.art160, [.hecho "propietarioQueDejoDePagarElImpuestoTresAnosConsecutivos", .minimo "anosConsecutivosSinPago" 3], .afirma, "registroFiscalCancelaDeOficioLaInscripcion"⟩,
  ⟨ActualizacionTributaria.art165, [.hecho "semirremolqueS1UnEjeTraseroSimpleDeRuedaDoble"], .afirma, "impuestoDeCuatrocientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art165, [.hecho "semirremolqueS2EjeTraseroDobleOTandem"], .afirma, "impuestoDeQuinientosOchentaQuetzales"⟩,
  ⟨ActualizacionTributaria.art165, [.hecho "semirremolqueS3TresEjesTraseros"], .afirma, "impuestoDeSetecientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art165, [.hecho "remolqueR2"], .afirma, "impuestoDeOchocientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art165, [.hecho "remolqueR3"], .afirma, "impuestoDeUnMilDoscientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art166, [.hecho "tractorAgricola"], .afirma, "impuestoDeQuinientosSesentaQuetzales"⟩,
  ⟨ActualizacionTributaria.art166, [.hecho "gruaOMontaCargasOVehiculoDeConstruccionComoPatrolOCompactadora"], .afirma, "impuestoDeOchocientosVeinteQuetzales"⟩,
  ⟨ActualizacionTributaria.art166, [.hecho "tractorDeConstruccion"], .afirma, "impuestoDeUnMilDoscientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art166, [.hecho "vehiculoSinLlantasNeumaticasEnCarreteraOCalleAsfaltada"], .prohibe, "circular"⟩,
  ⟨ActualizacionTributaria.art167, [.hecho "motocicleta", .minimo "quetzalesDeImpuestoAnual" 150], .afirma, "impuestoMinimoConforme"⟩,
  ⟨ActualizacionTributaria.art168, [.hecho "lanchaRecreativaConMotorHastaVeintiseisPies"], .afirma, "impuestoDeUnMilDoscientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art168, [.hecho "lanchaRecreativaConMotorMayorDeVeintiseisPies"], .afirma, "impuestoDeUnMilCuatrocientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art168, [.hecho "lanchaOBoteSinMotorImpulsadoPorRemos"], .exime, "impuestoYPlacaDeIdentificacion"⟩,
  ⟨ActualizacionTributaria.art168, [.hecho "veleroDeMasDeCuarentaYCincoPies"], .afirma, "impuestoDeUnMilOchocientosQuetzales"⟩,
  ⟨ActualizacionTributaria.art169, [.hecho "avionOAvionetaMonomotorPrivada"], .afirma, "impuestoDeCuatroQuetzalesPorKilogramoDePesoBruto"⟩,
  ⟨ActualizacionTributaria.art169, [.hecho "avionOAvionetaMultimotorOHelicopteroPrivado"], .afirma, "impuestoDeOchoQuetzalesPorKilogramoDePesoBruto"⟩,
  ⟨ActualizacionTributaria.art169, [.hecho "aeronavePrivada", .minimo "quetzalesDeImpuestoAnual" 4000], .afirma, "impuestoMinimoConforme"⟩,
  ⟨ActualizacionTributaria.art169, [.hecho "avionJetComercialDeSeisACuarentaPasajeros"], .afirma, "impuestoDeVeinteMilQuetzales"⟩,
  ⟨ActualizacionTributaria.art169, [.hecho "avionJetComercialDeCuarentaYUnoACienPasajeros"], .afirma, "impuestoDeCuarentaMilQuetzales"⟩,
  ⟨ActualizacionTributaria.art171, [.hecho "segundaOSubsiguienteVentaOPermutaDeInmuebleEnEscrituraPublica"], .afirma, "baseImponibleElMayorValorEntreElDeclaradoElDelValuadorYElDeLaMatricula"⟩
]

end Guatemala
