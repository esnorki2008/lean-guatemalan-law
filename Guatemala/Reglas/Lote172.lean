import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 172: Código de Comercio, transporte, edición, participaciones, hospedaje, seguros y fianzas
   (arts. 818–1055 seleccionados). -/
def reglasLote172 : List Regla := [
  ⟨Comercio.art818, [.hecho "porteadorQueLimitaSuResponsabilidadPorRetardoOPerdida"], .requiere, "tarifaConFleteMasBajo"⟩,
  ⟨Comercio.art850, [.hecho "contratoDeEdicionAPlazoVencidoConEjemplaresSinVender", .minimo "porcentajeDeBonificacionSobreCosto" 10], .derecho, "titularComprarlosAPrecioDeCostoMasBonificacion"⟩,
  ⟨Comercio.art850, [.hecho "titularNoUsaSuDerechoDeCompra"], .permite, "editorContinuarLaVentaEnLasCondicionesDelContrato"⟩,
  ⟨Comercio.art864, [.hecho "perdidasDeParticipantes", .negativo "pactoEnContrario"], .afirma, "noSuperioresAlValorDeSuAportacion"⟩,
  ⟨Comercio.art872, [.hecho "contratoDeHospedajeTerminado"], .permite, "hoteleroExtraerElEquipajeConInventarioYDosTestigos"⟩,
  ⟨Comercio.art872, [.hecho "huespedNoLiquidaSuCuenta", .minimo "diasDespuesDeLaExtraccion" 30], .permite, "hoteleroVenderLosBienesPorNotario"⟩,
  ⟨Comercio.art886, [.hecho "seguroSinLimitacionExpresaDeRiesgos"], .afirma, "aseguradorRespondeDeTodosLosRiesgosSalvoExcepcionesLegales"⟩,
  ⟨Comercio.art895, [.hecho "incumplimientoDeLaPrecaucionPorElAsegurado", .negativo "influyoEnElSiniestroOAgravoSusConsecuencias"], .prohibe, "extinguirLasObligacionesDelAsegurador"⟩,
  ⟨Comercio.art910, [.hecho "omisionOInexactaDeclaracionProvocadaPorElAsegurador"], .prohibe, "aseguradorTerminarElContrato"⟩,
  ⟨Comercio.art910, [.hecho "aseguradorConociaOTeniaQueConocerElHecho"], .prohibe, "aseguradorTerminarElContrato"⟩,
  ⟨Comercio.art910, [.hecho "aseguradorRenuncioAImpugnarElContrato"], .prohibe, "aseguradorTerminarElContrato"⟩,
  ⟨Comercio.art911, [.hecho "omisionSoloRespectoDeAlgunasCosasPersonasORiesgos"], .afirma, "elSeguroEsValidoRespectoDeLosDemas"⟩,
  ⟨Comercio.art924, [.hecho "variosSegurosDeBuenaFeQueExcedenElInteresAsegurado"], .afirma, "cadaAseguradorRespondeHastaCompletarElDano"⟩,
  ⟨Comercio.art933, [.hecho "indemnizacionDelAsegurador"], .afirma, "valorDelInteresAseguradoEnElMomentoDelSiniestro"⟩,
  ⟨Comercio.art945, [.hecho "disminucionSubstancialDelValorDelObjetoAsegurado"], .derecho, "reducirLaSumaAseguradaYLaPrimaProporcionalmente"⟩,
  ⟨Comercio.art956, [.hecho "accidenteDelMedioDeTransporteAsegurado", .negativo "pactoEnContrario"], .afirma, "aseguradorResponsablePorTodosLosDanos"⟩,
  ⟨Comercio.art969, [.hecho "seguroContratadoConElViajeIniciado", .negativo "horaDeVigenciaEstipulada"], .afirma, "surteEfectosDesdeLaHoraVeinticuatro"⟩,
  ⟨Comercio.art970, [.hecho "danoAlMedioDeTransporte"], .afirma, "indemnizacionPorDiferenciaDeValorEntreNuevoYUsadoSegunExpertos"⟩,
  ⟨Comercio.art977, [.hecho "abandonoDelMedioDeTransporte"], .derecho, "cobroDelSeguroSobreFletes"⟩,
  ⟨Comercio.art978, [.hecho "seguroDePersonasPorUnSoloViaje", .negativo "beneficiarioConyugeParienteOPersonaDependiente"], .afirma, "invalido"⟩,
  ⟨Comercio.art985, [.hecho "seguroContraMuerteDeGanado"], .afirma, "valorDelInteresEsElDeVentaAnteriorAlSiniestro"⟩,
  ⟨Comercio.art998, [.hecho "seguroDeVida"], .afirma, "noAplicaLaRehabilitacionDelArticulo906"⟩,
  ⟨Comercio.art1010, [.hecho "omisionOInexactaDeclaracionDiversaALaEdad", .maximo "anosDePolizaEnVigor" 1], .permite, "aseguradorTerminarElContrato"⟩,
  ⟨Comercio.art1010, [.hecho "polizaEnVigorEnVidaDelAsegurado", .minimo "anosDePolizaEnVigor" 2], .afirma, "caducaElDerechoDelAseguradorATerminar"⟩,
  ⟨Comercio.art1021, [.hecho "reaseguroConPactoInsuficiente"], .afirma, "normasInternacionalesYSupletoriamenteElCodigo"⟩,
  ⟨Comercio.art1029, [.hecho "datosFalsosSobreSolvenciaDelFiado"], .permite, "afianzadoraExigirAseguramientoDelPago"⟩,
  ⟨Comercio.art1029, [.hecho "deudaExigibleODemandadaJudicialmente"], .permite, "afianzadoraExigirAseguramientoDelPago"⟩,
  ⟨Comercio.art1029, [.hecho "obligacionSinPlazoDeVencimiento", .minimo "anosTranscurridos" 5], .permite, "afianzadoraExigirAseguramientoDelPago"⟩,
  ⟨Comercio.art1055, [.hecho "sociedadDeEmprendimientoConUnSoloAccionista"], .afirma, "disposicionesDeAccionistasAplicablesAlAccionistaUnico"⟩
]

end Guatemala
