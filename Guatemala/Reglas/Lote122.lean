import Guatemala.Textos.ActualizacionTributaria

namespace Guatemala

/- Lote 122: Ley de Actualización Tributaria (Decreto 10-2012), Libro I (ISR), arts. 1–103: objeto,
   rentas de actividades lucrativas, precios de transferencia, rentas del trabajo y del capital, y
   no residentes. Porcentajes en puntos; montos en quetzales; plazos en años o meses. -/
def reglasLote122 : List Regla := [
  ⟨ActualizacionTributaria.art1, [.hecho "rentaObtenidaPorPersonasIndividualesJuridicasEntesOPatrimonios"], .afirma, "impuestoSobreLaRentaGravado"⟩,
  ⟨ActualizacionTributaria.art2, [.hecho "rentasDeActividadesLucrativasDelTrabajoODelCapital"], .afirma, "rentasGravadasSegunSuProcedencia"⟩,
  ⟨ActualizacionTributaria.art3, [.hecho "rentaObtenidaEnElTerritorioNacional"], .afirma, "afectaAlImpuesto"⟩,
  ⟨ActualizacionTributaria.art5, [.hecho "cesionEnajenacionOPrestacionDeServiciosEnActividadMercantil", .negativo "pruebaEnContrario"], .afirma, "sePresumeRetribuidaAlValorDeMercado"⟩,
  ⟨ActualizacionTributaria.art9, [.hecho "reglaDeValoracionDelLibro"], .afirma, "admitePruebaEnContrario"⟩,
  ⟨ActualizacionTributaria.art12, [.hecho "personaIndividualJuridicaEnteOPatrimonioResidenteQueObtieneRentasAfectas"], .afirma, "contribuyenteDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art13, [.hecho "quienPagaOAcreditaRentasAContribuyentes"], .afirma, "agenteDeRetencionSolidariamenteResponsableDelPago"⟩,
  ⟨ActualizacionTributaria.art14, [.hecho "rentasDeActividadesLucrativas"], .afirma, "regimenSobreLasUtilidadesORegimenOpcionalSimplificadoSobreIngresos"⟩,
  ⟨ActualizacionTributaria.art15, [.hecho "rentasYGananciasDeCapital"], .afirma, "seGravanSeparadamenteSegunElTituloCuatro"⟩,
  ⟨ActualizacionTributaria.art17, [.hecho "profesionalUniversitarioNoInscritoOSinDeclaraciones", .hecho "rentaPercibida"], .afirma, "rentaImponiblePresuntaDeTreintaMilQuetzalesMensuales"⟩,
  ⟨ActualizacionTributaria.art17, [.hecho "profesionalConMenosDeTresAniosDeGraduado", .maximo "aniosDeGraduado" 2], .afirma, "rentaPresuntaReducidaEnCincuentaPorCiento"⟩,
  ⟨ActualizacionTributaria.art17, [.hecho "profesionalMayorDeSesentaAniosDeEdad", .minimo "edadEnAnios" 61], .afirma, "rentaPresuntaReducidaEnCincuentaPorCiento"⟩,
  ⟨ActualizacionTributaria.art18, [.hecho "costosGastosIngresosActivosYPasivos"], .afirma, "seValoranSegunPrecioDeAdquisicionOCostoDeProduccion"⟩,
  ⟨ActualizacionTributaria.art21, [.hecho "costoOGastoUtilNecesarioPertinenteOIndispensableParaProducirRentaGravada"], .afirma, "deducible"⟩,
  ⟨ActualizacionTributaria.art24, [.hecho "deduccionDeIntereses"], .afirma, "limitadaAlValorDeTresVecesElActivoNetoTotalPromedioPorLaTasa"⟩,
  ⟨ActualizacionTributaria.art27, [.hecho "depreciacion"], .afirma, "metodoDeLineaRecta"⟩,
  ⟨ActualizacionTributaria.art35, [.hecho "ventaDeTerrenosLotificados"], .afirma, "rentaDeActividadesLucrativasYNoGananciaDeCapital"⟩,
  ⟨ActualizacionTributaria.art41, [.hecho "valuacionDeInventariosAlCierreAnual"], .requiere, "metodoConsistenteCostoDeProduccionPepsPromedioPonderadoOPrecioHistorico"⟩,
  ⟨ActualizacionTributaria.art42, [.hecho "contribuyenteQueEmiteFacturasPorActividadesGravadas"], .obliga, "consignarLaFraseSujetoAPagosTrimestrales"⟩,
  ⟨ActualizacionTributaria.art43, [.hecho "contribuyenteDelRegimenOpcionalSimplificado"], .afirma, "rentaImponibleIgualARentaBrutaMenosRentasExentas"⟩,
  ⟨ActualizacionTributaria.art46, [.hecho "contribuyenteDelRegimenOpcionalSimplificado"], .afirma, "liquidaYPagaElImpuestoPorRetenciones"⟩,
  ⟨ActualizacionTributaria.art50, [.hecho "contribuyenteSinIndicarRegimen"], .afirma, "inscritoEnElRegimenSobreLasUtilidadesDeActividadesLucrativas"⟩,
  ⟨ActualizacionTributaria.art52, [.hecho "contribuyenteObligadoALlevarContabilidadCompleta"], .obliga, "atribuirResultadosPorElSistemaDeLoDevengado"⟩,
  ⟨ActualizacionTributaria.art53, [.hecho "contribuyenteObligadoALlevarContabilidad"], .obliga, "cumplirLasObligacionesDeLibrosRegistrosYEstadosFinancierosDelCodigoDeComercio"⟩,
  ⟨ActualizacionTributaria.art54, [.hecho "precioQuePartesIndependientesHabrianAcordado"], .afirma, "principioDeLibreCompetencia"⟩,
  ⟨ActualizacionTributaria.art55, [.hecho "operacionEntrePartesRelacionadasConMenorTributacion"], .permite, "administracionTributariaEfectuarAjustes"⟩,
  ⟨ActualizacionTributaria.art56, [.hecho "personaQueDirigeOControlaOtraOPoseeAlMenosVeinticincoPorCientoDelCapital", .minimo "porcentajeDeParticipacion" 25], .afirma, "partesRelacionadas"⟩,
  ⟨ActualizacionTributaria.art57, [.hecho "operacionEntreResidenteYNoResidenteConEfectoEnLaBaseImponible"], .afirma, "alcanzadaPorLasNormasDeValoracionDePartesRelacionadas"⟩,
  ⟨ActualizacionTributaria.art63, [.hecho "contribuyente"], .permite, "solicitarAcuerdosDePreciosPorAnticipadoALaAdministracionTributaria"⟩,
  ⟨ActualizacionTributaria.art65, [.hecho "declaracionJuradaDeRentaConPartesRelacionadas"], .requiere, "informacionYAnalisisSuficientesParaJustificarLaCorrectaDeterminacion"⟩,
  ⟨ActualizacionTributaria.art68, [.hecho "retribucionEnDineroPorTrabajoPersonalEnRelacionDeDependenciaDePersonaResidente"], .afirma, "hechoGeneradorDelISRRentasDelTrabajo"⟩,
  ⟨ActualizacionTributaria.art69, [.hecho "rentasDelTrabajo"], .afirma, "seImputanAlPeriodoEnQueSeanPercibidasOPuestasADisposicion"⟩,
  ⟨ActualizacionTributaria.art71, [.hecho "personaIndividualResidenteConIngresosEnDineroPorServiciosPersonalesEnDependencia"], .afirma, "contribuyenteDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art77, [.hecho "trabajadorConMasDeUnPatrono"], .obliga, "informarloAlPatronoQueLePagueLaMayorRemuneracionAnual"⟩,
  ⟨ActualizacionTributaria.art79, [.hecho "patronoQueRetuvoDeMasATrabajadores"], .obliga, "devolverLoRetenidoEnExceso"⟩,
  ⟨ActualizacionTributaria.art80, [.hecho "patronoOPagador"], .obliga, "presentarDeclaracionJuradaDeRetencionesYPagarElImpuestoRetenido"⟩,
  ⟨ActualizacionTributaria.art81, [.hecho "agenteNoEfectuoRetenciones"], .obliga, "trabajadorPresentarDeclaracionJuradaAnualYPagarElImpuesto"⟩,
  ⟨ActualizacionTributaria.art81, [.hecho "agenteEfectuoRetencionesMenoresALasCorrespondientes"], .obliga, "trabajadorPresentarDeclaracionJuradaAnualYPagarElImpuesto"⟩,
  ⟨ActualizacionTributaria.art83, [.hecho "obtencionDeRentasDeCapitalOGananciasYPerdidasDeCapital"], .afirma, "hechoGeneradorDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art89, [.hecho "gananciaOPerdidaDeCapital"], .afirma, "baseImponibleIgualAlPrecioDeEnajenacionMenosElCostoDelBien"⟩,
  ⟨ActualizacionTributaria.art91, [.hecho "perdidaDeCapital", .maximo "aniosDesdeLaPerdida" 2], .permite, "compensarlaConGananciasFuturasDeLaMismaNaturaleza"⟩,
  ⟨ActualizacionTributaria.art91, [.hecho "perdidaDeCapitalNoCompensadaTrasElPlazo"], .niega, "deduccionOCreditoAlguno"⟩,
  ⟨ActualizacionTributaria.art97, [.hecho "rentaGravadaObtenidaPorContribuyenteNoResidente"], .afirma, "hechoGeneradorDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art98, [.hecho "personaIndividualJuridicaEnteOPatrimonioNoResidenteConIngresosGravados"], .afirma, "contribuyenteDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art99, [.hecho "quienPagaRentasAContribuyentesSinEstablecimientoPermanente"], .afirma, "respondeSolidariamenteDelPagoDelImpuesto"⟩,
  ⟨ActualizacionTributaria.art100, [.hecho "rentasQueElEstadoPagaAEntidadesNoResidentesPorInteresesOObligaciones"], .afirma, "exentas"⟩,
  ⟨ActualizacionTributaria.art103, [.hecho "rentaSinEstablecimientoPermanente"], .afirma, "baseImponibleIgualAlMontoEfectivamentePagadoOAcreditado"⟩
]

end Guatemala
