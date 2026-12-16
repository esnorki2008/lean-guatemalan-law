import Guatemala.Textos.ActualizacionTributaria

namespace Guatemala

/- Lote 123: Ley de Actualización Tributaria (Decreto 10-2012), arts. 104–177: ISR de no residentes,
   impuesto a la primera matrícula de vehículos, disposiciones aduaneras (infracciones y plazos),
   reformas al IVA y transitorias. Plazos en días; multas en Pesos Centroamericanos. -/
def reglasLote123 : List Regla := [
  ⟨ActualizacionTributaria.art104, [.hecho "primasDeSegurosYFianzasObtenidasPorNoResidentes"], .afirma, "tipoImpositivoDeCincoPorCiento"⟩,
  ⟨ActualizacionTributaria.art104, [.hecho "transporteInternacionalDeCargaYPasajeros"], .afirma, "tipoImpositivoDeCincoPorCiento"⟩,
  ⟨ActualizacionTributaria.art105, [.hecho "personaObligadaALlevarContabilidadCompletaQuePagaRentasANoResidentes"], .obliga, "retenerElImpuesto"⟩,
  ⟨ActualizacionTributaria.art108, [.hecho "vehiculoAutomotorTerrestreNacionalizadoEnsambladoOProducidoEnElPais"], .afirma, "afectoAlImpuestoEspecificoDePrimeraMatricula"⟩,
  ⟨ActualizacionTributaria.art108, [.hecho "vehiculoDelModeloDelAnioEnCursoODelSiguiente"], .afirma, "vehiculoNuevo"⟩,
  ⟨ActualizacionTributaria.art108, [.hecho "vehiculoDeModeloAnteriorAlAnioEnCurso"], .afirma, "vehiculoUsado"⟩,
  ⟨ActualizacionTributaria.art110, [.hecho "personaQueSolicitaLaInscripcionDeUnVehiculoEnElRegistroFiscalDeVehiculos"], .afirma, "sujetoPasivoDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art111, [.hecho "sujetoPasivoDelImpuestoDePrimeraMatricula"], .obliga, "pagarElImpuestoPorLosMediosDeLaAdministracionTributaria"⟩,
  ⟨ActualizacionTributaria.art112, [.hecho "entidadExentaDelImpuestoDePrimeraMatricula"], .obliga, "inscribirElVehiculoEnElRegistroFiscal"⟩,
  ⟨ActualizacionTributaria.art113, [.hecho "vehiculoUsadoConFacturaOriginalVerificableYTituloDePropiedad"], .afirma, "baseImponibleElValorDeLaFacturaOriginal"⟩,
  ⟨ActualizacionTributaria.art113, [.hecho "vehiculoUsado", .negativo "facturaOriginalVerificableConTituloYPago"], .afirma, "baseImponibleElValorDeLaTablaDeValoresImponibles"⟩,
  ⟨ActualizacionTributaria.art116, [.hecho "nacionalizacionDelVehiculoCompletada", .maximo "diasParaPresentarLaDocumentacion" 3], .obliga, "sujetoPasivoPresentarDocumentacionAnteElRegistroFiscalDeVehiculos"⟩,
  ⟨ActualizacionTributaria.art116, [.hecho "documentacionPresentadaParaInscripcionDeVehiculo", .maximo "diasDeVerificacionDeAutenticidad" 10], .obliga, "administracionTributariaVerificarYDeterminarElImpuesto"⟩,
  ⟨ActualizacionTributaria.art116, [.hecho "impuestoDeterminadoParaPrimeraMatricula", .maximo "diasParaPagarElImpuesto" 10], .obliga, "sujetoPasivoPagarElImpuesto"⟩,
  ⟨ActualizacionTributaria.art116, [.hecho "impuestoPagadoConformeALaDeterminacion"], .obliga, "administracionTributariaInscribirElVehiculoYEntregarLosDistintivos"⟩,
  ⟨ActualizacionTributaria.art117, [.hecho "enajenacionDeVehiculoMatriculadoConExencion"], .requiere, "autorizacionPrevia"⟩,
  ⟨ActualizacionTributaria.art119, [.hecho "normasAduanerasDeLaLey"], .afirma, "establecenProcedimientosInfraccionesAdministrativasYSanciones"⟩,
  ⟨ActualizacionTributaria.art123, [.hecho "accionUOmisionQueIncumpleNormasAdministrativasEnMateriaAduanera"], .afirma, "infraccionAduaneraAdministrativa"⟩,
  ⟨ActualizacionTributaria.art130, [.hecho "importadorQueSuministraInformacionInexactaOOmiteDatosEnElRegistro"], .afirma, "multaDeMilPesosCentroamericanos"⟩,
  ⟨ActualizacionTributaria.art130, [.hecho "importadorQueNoComunicaCambiosDentroDeTreintaDias", .minimo "diasSinComunicarElCambio" 31], .afirma, "multaDeMilPesosCentroamericanos"⟩,
  ⟨ActualizacionTributaria.art130, [.hecho "errorInexactitudOOmisionDetectadosEnElRegistroDeImportadores"], .prohibe, "importarHastaCorregirLosDatos"⟩,
  ⟨ActualizacionTributaria.art131, [.hecho "beneficiarioDeImportacionTemporalOAdmisionTemporal", .maximo "diasDespuesDelVencimientoDelPlazo" 10], .permite, "reexportarOPagarTributosDeImportacionDefinitivaConMultaDeMilPesosCentroamericanosPorDia"⟩,
  ⟨ActualizacionTributaria.art131, [.hecho "beneficiarioDeImportacionTemporalOAdmisionTemporal", .minimo "diasDespuesDelVencimientoDelPlazo" 11], .prohibe, "autorizarLaReexportacion"⟩,
  ⟨ActualizacionTributaria.art135, [.hecho "excedenteDeMercanciaNoDeclaradaConValorMenorOIgualACincoPorCiento", .maximo "porcentajeDelValorDelEmbarque" 5], .permite, "retirarLaMercanciaDemostrandoPropiedadEnVeinteDias"⟩,
  ⟨ActualizacionTributaria.art135, [.hecho "excedenteNoRetiradoTrasElPlazoDeVeinteDias"], .permite, "servicioAduaneroDisponerDeLaMercancia"⟩,
  ⟨ActualizacionTributaria.art139, [.hecho "institucionEstatalOBeneficenciaConDonacionAutorizada", .maximo "diasHabilesParaRetirar" 10], .obliga, "retirarLasMercanciasDeLosRecintosAduaneros"⟩,
  ⟨ActualizacionTributaria.art139, [.hecho "donacionNoRetiradaEnElPlazo"], .afirma, "seTieneRenunciadaYSeDonaAOtraInstitucion"⟩,
  ⟨ActualizacionTributaria.art142, [.hecho "declaracionDeMercanciasAceptada", .maximo "diasParaContinuarElDespacho" 5], .obliga, "declaranteContinuarConElProcesoDeDespacho"⟩,
  ⟨ActualizacionTributaria.art143, [.hecho "verificacionAsignada", .maximo "diasParaPresentarMercanciasYDocumentos" 5], .obliga, "declaranteOAgenteAduaneroPresentarlasAnteElFuncionario"⟩,
  ⟨ActualizacionTributaria.art149, [.hecho "mercanciasEnTransitoAduaneroInternoSinGarantiaEnEfectivo"], .requiere, "seguroDeTransporteTerrestreObligatorio"⟩,
  ⟨ActualizacionTributaria.art149, [.hecho "seguroDeTransporteTerrestreAduanero"], .afirma, "beneficiarioElServicioAduanero"⟩,
  ⟨ActualizacionTributaria.art150, [.hecho "primeraVentaOPermutaDeBienesInmuebles"], .afirma, "afectaAlIva"⟩,
  ⟨ActualizacionTributaria.art170, [.hecho "segundaYSubsiguientesVentasOPermutasDeBienesInmuebles"], .afirma, "afectasAlImpuestoDeTimbresFiscales"⟩
]

end Guatemala
