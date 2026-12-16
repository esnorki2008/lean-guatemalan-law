import Guatemala.Textos.ActualizacionTributaria

namespace Guatemala

/- Lote 180: Ley de Actualización Tributaria (Decreto 10-2012), artículos restantes con reglas
   explícitas: ISR de actividades lucrativas, deducciones, depreciación, agentes de retención,
   rentas de capital, infracciones aduaneras y reformas al impuesto de circulación de vehículos. -/
def reglasLote180 : List Regla := [
  ⟨ActualizacionTributaria.art10, [.hecho "rentaDeActividadLucrativaHabitualOOcasional", .hecho "contribuyenteResidenteEnGuatemala"], .afirma, "hechoGeneradorDelIsrSobreActividadesLucrativas"⟩,
  ⟨ActualizacionTributaria.art19, [.hecho "contribuyenteDelRegimenSobreUtilidades"], .obliga, "deducirDeLaRentaBrutaLasRentasExentasYLosCostosYGastosDeducibles"⟩,
  ⟨ActualizacionTributaria.art22, [.hecho "costoOGasto", .hecho "utilNecesarioParaProducirRentaGravada", .hecho "retencionCumplida", .hecho "documentoDeRespaldo"], .afirma, "deducible"⟩,
  ⟨ActualizacionTributaria.art22, [.hecho "costoOGasto", .hecho "obligadoAContabilidadCompleta"], .requiere, "debidamenteContabilizado"⟩,
  ⟨ActualizacionTributaria.art25, [.hecho "depreciacionOAmortizacionNoDeducidaEnElPeriodo"], .prohibe, "deducirlaEnPeriodosPosteriores"⟩,
  ⟨ActualizacionTributaria.art25, [.hecho "bienDeActivoFijoOIntangibleUsadoEnActividadLucrativaGravada"], .permite, "deducirDepreciacionOAmortizacion"⟩,
  ⟨ActualizacionTributaria.art47, [.hecho "personaConContabilidadCompleta"], .afirma, "agenteDeRetencion"⟩,
  ⟨ActualizacionTributaria.art47, [.hecho "organismoDelEstadoOMunicipalidad"], .afirma, "agenteDeRetencion"⟩,
  ⟨ActualizacionTributaria.art47, [.hecho "asociacionFundacionSindicatoIglesiaOCooperativa"], .afirma, "agenteDeRetencion"⟩,
  ⟨ActualizacionTributaria.art70, [.hecho "indemnizacionPorTiempoServido"], .afirma, "rentaExenta"⟩,
  ⟨ActualizacionTributaria.art70, [.hecho "indemnizacionOPensionPorMuerteOIncapacidadPorAccidenteOEnfermedad"], .afirma, "rentaExenta"⟩,
  ⟨ActualizacionTributaria.art70, [.hecho "remuneracionDeDiplomaticosEnReciprocidad"], .afirma, "rentaExenta"⟩,
  ⟨ActualizacionTributaria.art85, [.hecho "personaOEnteResidenteQueObtieneRentasGravadasDeCapital"], .afirma, "contribuyente"⟩,
  ⟨ActualizacionTributaria.art90, [.hecho "rentaDeCapital"], .afirma, "retencionDefinitivaDesdeElMomentoDelPago"⟩,
  ⟨ActualizacionTributaria.art90, [.hecho "gananciaDeCapital"], .afirma, "obligacionTributariaNaceCuandoVariaElPatrimonio"⟩,
  ⟨ActualizacionTributaria.art126, [.hecho "auxiliarAduaneroQueNoComunicaCambioEnElRegistro", .minimo "diasDespuesDelCambio" 4], .afirma, "infraccionAduaneraAdministrativa"⟩,
  ⟨ActualizacionTributaria.art126, [.hecho "auxiliarAduaneroQueComunicaCambioEnElRegistro", .maximo "diasDespuesDelCambio" 3], .exime, "infraccionAduaneraAdministrativa"⟩,
  ⟨ActualizacionTributaria.art156, [.hecho "enajenacionDeVehiculoDelModeloDelAnoEnCursoOAdyacentes"], .afirma, "ivaSegunLaTablaDeValoresImponiblesDeLaAdministracionTributaria"⟩,
  ⟨ActualizacionTributaria.art157, [.hecho "ventaDeInmuebleConPrecioEnFacturaEscrituraOMatricula"], .afirma, "baseImponibleElMayorDeLosValores"⟩,
  ⟨ActualizacionTributaria.art162, [.hecho "vehiculoDeTransporteDeValoresOFurgonetaPanelDeMasDeUnaTonelada", .intervalo "quetzalesDeImpuesto" 560 560], .afirma, "impuestoEspecificoDeCirculacion"⟩,
  ⟨ActualizacionTributaria.art163, [.hecho "busOMicrobusUrbanoOEscolarDeDiezATreintaPasajeros", .intervalo "quetzalesDeImpuesto" 400 400], .afirma, "impuestoEspecificoDeCirculacion"⟩,
  ⟨ActualizacionTributaria.art163, [.hecho "busUrbanoOEscolarDeMasDeTreintaPasajeros", .intervalo "quetzalesDeImpuesto" 560 560], .afirma, "impuestoEspecificoDeCirculacion"⟩,
  ⟨ActualizacionTributaria.art164, [.hecho "camionOAutobusC2", .intervalo "quetzalesDeImpuesto" 560 560], .afirma, "impuestoEspecificoDeCirculacionC2"⟩,
  ⟨ActualizacionTributaria.art164, [.hecho "camionOAutobusC3", .intervalo "quetzalesDeImpuesto" 820 820], .afirma, "impuestoEspecificoDeCirculacionC3"⟩,
  ⟨ActualizacionTributaria.art164, [.hecho "tractorOCabezalT2", .intervalo "quetzalesDeImpuesto" 560 560], .afirma, "impuestoEspecificoDeCirculacionT2"⟩
]

end Guatemala
