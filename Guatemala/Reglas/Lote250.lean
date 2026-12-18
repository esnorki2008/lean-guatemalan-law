import Guatemala.Textos.ParcelamientosUrbanos

namespace Guatemala

/- Lote 250. Parcelamientos urbanos. La tasa se indica en puntos básicos.
   Las hipótesis transitorias se refieren a la fecha de inicio del Decreto 1427. -/
def reglasLote250 : List Regla := [
  ⟨ParcelamientosUrbanos.art3, [.hecho "contratoRestringeDisposicionesDecreto1427"], .afirma, "nulidadDePlenoDerecho"⟩,
  ⟨ParcelamientosUrbanos.art4, [.hecho "personaDelArticulo2Decreto1427"], .obliga, "solicitarAutorizacionMunicipalDondeSeUbicaInmueble"⟩,
  ⟨ParcelamientosUrbanos.art5, [.hecho "ventaFraccionDeTerrenoParcelado"], .requiere, "autorizacionMunicipalPrevia"⟩,
  ⟨ParcelamientosUrbanos.art6, [.hecho "areasTraspasadasAMunicipalidadParaUsoComunYServiciosPublicos"], .obliga, "municipalidadSolicitarInscripcionDeOficio"⟩,
  ⟨ParcelamientosUrbanos.art7, [.hecho "contratoDeOperacionesDecreto1427"], .obliga, "otorgarEscrituraPublicaEInscribirEnRegistroPropiedad"⟩,
  ⟨ParcelamientosUrbanos.art7, [.hecho "contratoDeOperacionesDecreto1427", .hecho "otorgadoEnFormaDistinta"], .permite, "acreditarExistenciaParaExigirCumplimientoPorConfesionJudicial"⟩,
  ⟨ParcelamientosUrbanos.art8, [.hecho "escrituraParaRegistroDeNegociacionDeFraccion"], .requiere, "identificarParcelaExtensionPrecioTotalYPorMetroCuadrado"⟩,
  ⟨ParcelamientosUrbanos.art9, [.hecho "compraventaDeParcelaAPlazos", .minimo "tasaAnualEnPuntosBasicos" 801], .prohibe, "pactarInteresSobreSaldo"⟩,
  ⟨ParcelamientosUrbanos.art10, [.hecho "parceladorNoPropietarioQueHipotecaParaUrbanizar"], .requiere, "autorizacionDelPropietario"⟩,
  ⟨ParcelamientosUrbanos.art11, [.hecho "adjudicatarioPorEjecucionHipotecariaSobreParcelamiento"], .afirma, "adquiereDerechosYObligacionesDelParcelador"⟩,
  ⟨ParcelamientosUrbanos.art12, [.hecho "areaDeUsoComunYServiciosPublicosSegunPlanosAutorizados"], .prohibe, "hipotecarArea"⟩,
  ⟨ParcelamientosUrbanos.art13, [.hecho "adquirenteDeDerechosYObligacionesDelParcelador"], .obliga, "cumplirRequisitosDelDecreto1427"⟩,
  ⟨ParcelamientosUrbanos.art14, [.hecho "compradorNotificadoDeRescisionConformeArticulo14Decreto1427"], .derecho, "minimoTresMesesParaEnajenarDesdeNotificacion"⟩,
  ⟨ParcelamientosUrbanos.art15, [.hecho "transcurridoPlazoDeEnajenacionArticulo14", .negativo "compradorEnajenoParcela"], .afirma, "indemnizacionAlParceladorDe25PorCientoDeAbonosHastaDesocupacion"⟩,
  ⟨ParcelamientosUrbanos.art16, [.hecho "compradorEnSupuestoDeRescisionDeArticulosAnteriores"], .permite, "retirarMejorasRemoviblesHechasPorSuCuenta"⟩,
  ⟨ParcelamientosUrbanos.art17, [.hecho "parcelamientoQueIncumpleRequisitosLegales"], .obliga, "municipalidadIntervenirInicialmenteTresMesesDesdeResolucion"⟩,
  ⟨ParcelamientosUrbanos.art18, [.hecho "resolucionMunicipalEnAplicacionDecreto1427"], .permite, "interponerRecursosInclusoAmparo"⟩,
  ⟨ParcelamientosUrbanos.art19, [.hecho "infraccionDeParcelamientos", .intervalo "multaQuetzales" 25 5000], .afirma, "multaEnEscalaDeParcelamientos"⟩,
  ⟨ParcelamientosUrbanos.art19, [.hecho "infraccionDeParcelamientos", .hecho "reincidencia"], .afirma, "suspensionDeVentaPorUnoATresAnios"⟩,
  ⟨ParcelamientosUrbanos.art20, [.hecho "beneficioDeParcelamientoEstatalEnTerrenoNacional"], .requiere, "ausenciaDeInmueblesRegistradosDelSolicitanteConyugeEHijos"⟩,
  ⟨ParcelamientosUrbanos.art21, [.hecho "parcelaEstatalDelArticulo20", .negativo "excepcionDelArticulo22", .negativo "expropiacion", .negativo "incumplimientoCompradorAPlazos", .maximo "aniosCompletosDesdeAdquisicionParcela" 24], .prohibe, "enajenarODividirParcela"⟩,
  ⟨ParcelamientosUrbanos.art22, [.hecho "transmisionHereditariaDeParcelaEstatal"], .exime, "limitacionesArticulo21Decreto1427"⟩,
  ⟨ParcelamientosUrbanos.art23, [.hecho "particionODesmembracionDeInmuebleUrbano"], .requiere, "revisionYAutorizacionMunicipalDeJurisdiccion"⟩,
  ⟨ParcelamientosUrbanos.art24, [.hecho "parcelamientoIniciadoAntesDeVigenciaDecreto1427"], .obliga, "municipalidadVerificarCompromisosDeUrbanizacion"⟩,
  ⟨ParcelamientosUrbanos.art25, [.hecho "parceladorEnActividad"], .obliga, "municipalidadRegistrarDeOficio"⟩,
  ⟨ParcelamientosUrbanos.art26, [.hecho "personaDelArticulo2AlIniciarVigenciaDecreto1427"], .obliga, "reajustarDeclaracionFiscalYCatastroEnTresMesesDesdeVigencia"⟩,
  ⟨ParcelamientosUrbanos.art27, [.hecho "parcelamientoPorContratoSinTerminarAlInicioDelDecreto1427"], .afirma, "sujetoAlDecreto1427"⟩,
  ⟨ParcelamientosUrbanos.art28, [.hecho "operacionCompradorParceladorConReciboDeAbonosAlInicioDecreto1427"], .afirma, "ventaAPlazosDeParcela"⟩,
  ⟨ParcelamientosUrbanos.art29, [.hecho "operacionDelArticulo28Decreto1427"], .obliga, "sustituirPorContratoDeCompraventaAPlazosEnTresMesesDesdeVigencia"⟩,
  ⟨ParcelamientosUrbanos.art30, [.hecho "obligacionColateralDelCompradorAnteParcelador", .negativo "sustitucionEnPlazoArticulo29", .negativo "pruebaDeQueNoEsMedioIndirectoOIlicitoDePago"], .afirma, "nulidadObligacionColateralDeCompra"⟩,
  ⟨ParcelamientosUrbanos.art31, [.hecho "precioVoluntariamentePactadoEntreParceladorYComprador", .negativo "excepcionDecreto1427"], .afirma, "subsistePrecioTotalOriginal"⟩,
  ⟨ParcelamientosUrbanos.art32, [.hecho "compradorImposibilitadoDeCumplirContratoDeParcela", .hecho "dentroDeDosMesesSiguientesAVigenciaDecreto1427"], .permite, "optarPorSolucionesArticulo32"⟩,
  ⟨ParcelamientosUrbanos.art33, [.hecho "solicitudDeCompradorDeParcelaPorSituacionAlInicioDecreto1427"], .obliga, "institutoDeFomentoYCreditoHipotecarioAsumirAcreeduriasConformeASusLeyes"⟩,
  ⟨ParcelamientosUrbanos.art34, [.hecho "optoPorIncisoBoDArticulo32Decreto1427"], .derecho, "prioridadEnProgramasEstatalesDeVivienda"⟩,
  ⟨ParcelamientosUrbanos.art35, [.hecho "parcelamientoUrbanoExistenteSinAguaPotable", .hecho "obrasIndispensablesPendientes", .negativo "parceladorObligadoAIntroducirServicio"], .obliga, "municipalidadInstalarProvisionalmenteUnChorroPublicoPorCadaDiezParcelasComoMinimo"⟩,
  ⟨ParcelamientosUrbanos.art35, [.hecho "parcelamientoUrbanoExistenteSinAguaPotable", .hecho "obrasIndispensablesPendientes", .hecho "parceladorObligadoAIntroducirServicio"], .obliga, "municipalidadExigirCumplimientoAlParcelador"⟩
]

end Guatemala
