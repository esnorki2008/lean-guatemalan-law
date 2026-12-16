import Guatemala.Textos.IVA

namespace Guatemala

/- Lote 88: Ley del Impuesto al Valor Agregado (Decreto 27-92, copia del TSE): hecho generador,
   sujetos, tarifa, crédito fiscal, documentos, declaración y Régimen de Pequeño Contribuyente.
   Montos en quetzales; porcentajes en puntos enteros; plazos en la unidad de la clave. -/
def reglasLote88 : List Regla := [
  ⟨IVA.art1, [.hecho "actoOContratoGravadoPorLaLeyDelIva"], .afirma, "administradaPorLaDireccionGeneralDeRentasInternas"⟩,
  ⟨IVA.art3, [.hecho "ventaOPermutaDeBienesMuebles"], .afirma, "generaElImpuestoAlValorAgregado"⟩,
  ⟨IVA.art3, [.hecho "prestacionDeServiciosEnElTerritorioNacional"], .afirma, "generaElImpuestoAlValorAgregado"⟩,
  ⟨IVA.art3, [.hecho "importacion"], .afirma, "generaElImpuestoAlValorAgregado"⟩,
  ⟨IVA.art3, [.hecho "arrendamientoDeBienesMueblesOInmuebles"], .afirma, "generaElImpuestoAlValorAgregado"⟩,
  ⟨IVA.art3, [.hecho "adjudicacionEnPagoDeBienes", .negativo "particionDeLaMasaHereditariaOFinalizacionDelProindiviso"], .afirma, "generaElImpuestoAlValorAgregado"⟩,
  ⟨IVA.art4, [.hecho "ventaOPermutaDeBienesMuebles"], .afirma, "impuestoSePagaEnLaFechaDeEmisionDeLaFactura"⟩,
  ⟨IVA.art4, [.hecho "entregaDeLosBienesAnteriorALaFactura"], .afirma, "impuestoSePagaEnLaFechaDeLaEntregaReal"⟩,
  ⟨IVA.art4, [.hecho "ventaEnEscrituraPublicaExclusivamente", .maximo "diasParaExtenderElTestimonio" 15], .obliga, "testimonioConPagoDelImpuestoDentroDeQuinceDias"⟩,
  ⟨IVA.art4, [.hecho "importacion"], .afirma, "impuestoSePagaEnLaFechaDelPagoDeLosDerechos"⟩,
  ⟨IVA.art5, [.hecho "contribuyenteQueCelebraActoOContratoGravado"], .afirma, "esSujetoPasivoDelImpuesto"⟩,
  ⟨IVA.art6, [.hecho "importadorHabitualONo"], .afirma, "esSujetoPasivoDelImpuesto"⟩,
  ⟨IVA.art6, [.hecho "vendedorNoDomiciliadoEnGuatemala"], .afirma, "elContribuyenteCompradorEsSujetoPasivo"⟩,
  ⟨IVA.art9, [.hecho "personaExentaDeSoportarElImpuesto"], .derecho, "recibirLaFacturaSinPagarElMontoDelImpuestoConsignado"⟩,
  ⟨IVA.art10, [.hecho "contribuyenteAfectoALaLeyDelIva", .minimo "tarifaPorCientoDelImpuesto" 12], .afirma, "tarifaUnicaDelDocePorCientoSobreLaBaseImponible"⟩,
  ⟨IVA.art15, [.hecho "impuestoCargadoAlContribuyenteEnOperacionesAfectasDelPeriodo"], .afirma, "creditoFiscal"⟩,
  ⟨IVA.art16, [.hecho "adquisicionOImportacionVinculadaConLaActividadEconomica"], .afirma, "procedeElCreditoFiscal"⟩,
  ⟨IVA.art18, [.hecho "documentoSinNitDelContribuyente"], .afirma, "noSeReconoceCreditoFiscal"⟩,
  ⟨IVA.art18, [.hecho "documentoNoRegistradoEnElLibroDeCompras"], .afirma, "noSeReconoceCreditoFiscal"⟩,
  ⟨IVA.art19, [.hecho "periodoImpositivo"], .afirma, "impuestoAPagarEsLaDiferenciaEntreDebitosYCreditosFiscales"⟩,
  ⟨IVA.art20, [.hecho "creditoFiscalNoReportadoEnSuMes", .maximo "mesesPosterioresParaReportarlo" 2], .permite, "reportarloComoMaximoEnLosDosMesesInmediatosSiguientes"⟩,
  ⟨IVA.art21, [.hecho "remanenteDeCreditoFiscalEnUnPeriodo"], .afirma, "seAcumulaAlPeriodoImpositivoSiguiente"⟩,
  ⟨IVA.art22, [.hecho "saldoDeCreditoFiscalAFavorDelContribuyente", .negativo "casoDelArticulo23"], .prohibe, "devolverElCreditoFiscal"⟩,
  ⟨IVA.art26, [.hecho "registroDeContribuyentesIva"], .afirma, "llevadoPorLaDireccionConBaseEnElNit"⟩,
  ⟨IVA.art27, [.hecho "registroMercantil", .maximo "diasHabilesDeCadaMes" 10], .obliga, "proporcionarNominaDeComerciantesInscritosEnElMesAnterior"⟩,
  ⟨IVA.art29, [.hecho "contribuyenteAfectoAlImpuesto"], .obliga, "emitirLosDocumentosObligatoriosYEntregarlosAlAdquirente"⟩,
  ⟨IVA.art29, [.hecho "adquirente"], .obliga, "exigirYRetirarLosDocumentosObligatorios"⟩,
  ⟨IVA.art32, [.hecho "facturaNotaDeDebitoOCredito", .negativo "exencionObjetivaDeVentaOServicio"], .requiere, "impuestoIncluidoEnElPrecio"⟩,
  ⟨IVA.art34, [.hecho "ventaDeBienesMuebles"], .obliga, "emitirFacturaEnElMomentoDeLaEntregaReal"⟩,
  ⟨IVA.art36, [.hecho "contribuyenteQueDocumentaVentasOServicios"], .obliga, "obtenerAutorizacionPreviaDeLaAdministracionTributaria"⟩,
  ⟨IVA.art37, [.hecho "contribuyente"], .obliga, "llevarLibroDeComprasYServiciosRecibidosYLibroDeVentasYServiciosPrestados"⟩,
  ⟨IVA.art40, [.hecho "periodoImpositivoVencido"], .obliga, "presentarDeclaracionDentroDelMesCalendarioSiguiente"⟩,
  ⟨IVA.art40, [.hecho "ventasMenoresQueComprasTresPeriodosConsecutivos", .minimo "periodosConsecutivos" 3], .obliga, "acompanarJustificacionDocumentadaALaDeclaracion"⟩,
  ⟨IVA.art42, [.hecho "faltaDeFormulariosDeDeclaracion"], .afirma, "noEximeDeDeclararYPagarOportunamente"⟩,
  ⟨IVA.art43, [.hecho "suspensionOTerminacionDeActividadesComunicadaPorEscrito"], .exime, "presentarDeclaracionEnPeriodosSinOperaciones"⟩,
  ⟨IVA.art44, [.hecho "contribuyenteConMasDeUnEstablecimiento"], .obliga, "declararYPagarEnUnSoloFormularioConsolidado"⟩,
  ⟨IVA.art45, [.hecho "ventasOServiciosEnUnAnio", .maximo "montoAnualEnQuetzales" 150000], .permite, "solicitarInscripcionAlRegimenDePequenoContribuyente"⟩,
  ⟨IVA.art47, [.hecho "contribuyenteDelRegimenDePequenoContribuyente", .minimo "tarifaPorCientoSobreIngresosBrutos" 5], .afirma, "tarifaDelCincoPorCientoSobreIngresosBrutosMensuales"⟩,
  ⟨IVA.art49, [.hecho "contribuyenteDelRegimenDePequenoContribuyente"], .obliga, "llevarUnicamenteElLibroDeComprasYVentasHabilitado"⟩,
  ⟨IVA.art50, [.hecho "contribuyenteDelRegimenDePequenoContribuyente", .maximo "ingresosAnualesEnQuetzales" 150000], .permite, "permanecerEnElRegimen"⟩,
  ⟨IVA.art50, [.hecho "contribuyenteDelRegimenDePequenoContribuyente", .minimo "ingresosAnualesEnQuetzales" 150001], .obliga, "solicitarInscripcionAlRegimenGeneral"⟩,
  ⟨IVA.art53, [.hecho "facturaEspecial"], .requiere, "autorizacionDeLaDireccion"⟩,
  ⟨IVA.art56, [.hecho "ventaDeInmuebleConPrecioEnFacturaEscrituraOMatriculaFiscal"], .afirma, "baseImponibleEsElMayorDeLosTresValores"⟩,
  ⟨IVA.art56, [.hecho "ventaOPermutaDeInmueble"], .requiere, "consignarElNitDeLasPartesYElMedioDePago"⟩,
  ⟨IVA.art58, [.hecho "epigrafeDeUnArticulo"], .afirma, "sinValidezInterpretativa"⟩
]

end Guatemala
