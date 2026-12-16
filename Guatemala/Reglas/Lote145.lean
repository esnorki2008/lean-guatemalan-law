import Guatemala.Textos.ReglamentoContrataciones1992

namespace Guatemala

/- Lote 145: Reglamento de la Ley de Contrataciones del Estado (Acuerdo Gubernativo 1056-92),
   arts. 1–72 seleccionados: plazos, garantías, registros, sanciones y concesiones. -/
def reglasLote145 : List Regla := [
  ⟨ReglamentoContrataciones1992.art2, [.hecho "compraDeBienesImportados", .minimo "porcentajeMasBajoQueElMercadoNacional" 15], .permite, "autorizarLaImportacion"⟩,
  ⟨ReglamentoContrataciones1992.art4, [.hecho "indicesDePreciosDelIne", .maximo "diasSiguientesAlMes" 30], .obliga, "procesarYPublicarlosMensualmente"⟩,
  ⟨ReglamentoContrataciones1992.art5, [.hecho "discrepanciaEnLosDocumentosDeLicitacion"], .afirma, "prevalecenDisposicionesEspecialesYLuegoEspecificacionesTecnicas"⟩,
  ⟨ReglamentoContrataciones1992.art7, [.hecho "pagoPorEntregaDeBases"], .afirma, "reposicionDeLosGastosDeReproduccionDeDocumentos"⟩,
  ⟨ReglamentoContrataciones1992.art10, [.hecho "aperturaDePlicas"], .obliga, "leerElPrecioTotalDeCadaOferta"⟩,
  ⟨ReglamentoContrataciones1992.art11, [.hecho "colusionEntreOferentes"], .afirma, "ofertasRechazadas"⟩,
  ⟨ReglamentoContrataciones1992.art12, [.hecho "basesSinPlazoDeAdjudicacion", .maximo "diasHabilesParaAdjudicar" 5], .obliga, "juntaDeLicitacionAdjudicar"⟩,
  ⟨ReglamentoContrataciones1992.art12, [.hecho "prorrogaDelPlazoDeAdjudicacion", .maximo "diasHabilesTotales" 15], .permite, "prorrogarElPlazoDeAdjudicacion"⟩,
  ⟨ReglamentoContrataciones1992.art12Bis, [.hecho "aprobacionOImprobacionDeAdjudicacion"], .obliga, "publicarlaEnGuatecompras"⟩,
  ⟨ReglamentoContrataciones1992.art14, [.hecho "juntaDeCotizacion"], .afirma, "integrantesNombradosPorLaAutoridadAdministrativaSuperior"⟩,
  ⟨ReglamentoContrataciones1992.art15, [.hecho "solicitudDeCotizaciones"], .requiere, "pedidoSuscritoPorElJefeDeLaOficina"⟩,
  ⟨ReglamentoContrataciones1992.art20, [.hecho "compraConProveedorUnico"], .requiere, "publicacionEnDiarioOficialYEnDiarioDeMayorCirculacion"⟩,
  ⟨ReglamentoContrataciones1992.art23, [.hecho "adquisicionDeObrasArtisticasCientificasOLiterarias"], .requiere, "dictamenFavorableDeLaAutoridadCompetente"⟩,
  ⟨ReglamentoContrataciones1992.art26, [.hecho "aprobacionDelContrato"], .requiere, "constituirseLaGarantiaDeCumplimiento"⟩,
  ⟨ReglamentoContrataciones1992.art27, [.hecho "contratistaConCasoFortuitoOFuerzaMayor", .maximo "diasParaNotificar" 10], .obliga, "notificarALaSupervision"⟩,
  ⟨ReglamentoContrataciones1992.art31, [.hecho "saldoAFavorDelContratistaEnLiquidacion", .maximo "diasParaElPago" 30], .obliga, "pagarElSaldo"⟩,
  ⟨ReglamentoContrataciones1992.art32, [.hecho "pagoDeContrato", .negativo "contratoEstipulaOtraMoneda"], .afirma, "enQuetzales"⟩,
  ⟨ReglamentoContrataciones1992.art33, [.hecho "pagoDerivadoDeLaEjecucionDeContratos"], .requiere, "autorizacionDeLaAutoridadAdministrativaSuperior"⟩,
  ⟨ReglamentoContrataciones1992.art35, [.hecho "pagosParcialesPorEstimaciones"], .afirma, "puedenHacersePeriodicamenteSalvoOtroPlazoContractual"⟩,
  ⟨ReglamentoContrataciones1992.art36, [.hecho "adjudicatarioQueNoSostieneSuOferta"], .afirma, "seHaceEfectivaLaGarantiaDeSostenimiento"⟩,
  ⟨ReglamentoContrataciones1992.art36, [.hecho "adjudicatarioSinGarantiaDeCumplimiento", .minimo "diasDespuesDeLaFirma" 16], .afirma, "seHaceEfectivaLaGarantiaDeSostenimiento"⟩,
  ⟨ReglamentoContrataciones1992.art38, [.hecho "contratoDeBienesSuministrosOServicios", .intervalo "porcentajeDeLaGarantiaDeCumplimiento" 10 10], .requiere, "garantiaDeCumplimientoDelDiezPorCientoDelMonto"⟩,
  ⟨ReglamentoContrataciones1992.art38, [.hecho "contratoDeObras", .intervalo "porcentajeDeLaGarantiaDeCumplimiento" 10 20], .requiere, "garantiaDeCumplimientoDelDiezAlVeintePorCientoDelMonto"⟩,
  ⟨ReglamentoContrataciones1992.art40, [.hecho "anticipoAmortizado"], .permite, "reducirLaGarantiaDeAnticipoEnLaMismaMedida"⟩,
  ⟨ReglamentoContrataciones1992.art42, [.hecho "inscripcionEnLosRegistrosDePrecalificados"], .afirma, "vigenciaMaximaDeUnAnoConVencimientoAl31DeDiciembre"⟩,
  ⟨ReglamentoContrataciones1992.art44, [.hecho "entidadDelSectorPublico"], .obliga, "prestarAsistenciaTecnicaAlosRegistrosSinCosto"⟩,
  ⟨ReglamentoContrataciones1992.art50, [.hecho "personaInscritaConContratoAprobado", .maximo "diasParaAvisarAlRegistro" 5], .obliga, "darAvisoPorEscritoAlRegistroDePrecalificadosDeObras"⟩,
  ⟨ReglamentoContrataciones1992.art52, [.hecho "faltaDeAvisoAlRegistro", .intervalo "mesesDeSuspension" 6 6], .afirma, "suspensionDeLaInscripcionPorSeisMeses"⟩,
  ⟨ReglamentoContrataciones1992.art52, [.hecho "adjudicatarioSinCapacidadEconomica", .intervalo "mesesDeSuspension" 12 12], .afirma, "suspensionDeLaInscripcionPorUnAno"⟩,
  ⟨ReglamentoContrataciones1992.art53, [.hecho "resolucionDeAdjudicacionOAprobacionDeContrato", .maximo "diasParaEnviarCopia" 3], .obliga, "enviarCopiaAlRegistroDePrecalificados"⟩,
  ⟨ReglamentoContrataciones1992.art55, [.hecho "fraccionamientoDeliberadoParaEvadirLicitacionOCotizacion"], .afirma, "fraccionamientoSancionable"⟩,
  ⟨ReglamentoContrataciones1992.art56, [.hecho "infraccionConNegociacion", .maximo "quetzalesDeLaNegociacion" 500000], .afirma, "sancionDelUnoPorCiento"⟩,
  ⟨ReglamentoContrataciones1992.art56, [.hecho "infraccionConNegociacion", .minimo "quetzalesDeLaNegociacion" 3000001], .afirma, "sancionDelCincoPorCiento"⟩,
  ⟨ReglamentoContrataciones1992.art61, [.hecho "adjudicatarioDeRemate", .maximo "diasParaSuscribirElContrato" 15], .obliga, "comparecerASuscribirElContrato"⟩,
  ⟨ReglamentoContrataciones1992.art61, [.hecho "adjudicatarioNoComparece"], .afirma, "sinEfectoElRemateYDepositoAFavorDelEstado"⟩,
  ⟨ReglamentoContrataciones1992.art63, [.hecho "contratoDeConcesionDeServicioPublico"], .requiere, "aprobacionDelCongresoDeLaRepublica"⟩,
  ⟨ReglamentoContrataciones1992.art65, [.hecho "vencimientoDeLaConcesion"], .obliga, "revertirAlEstadoConstruccionesInstalacionesYEquipoLibresDeGravamen"⟩,
  ⟨ReglamentoContrataciones1992.art69, [.hecho "concesionario"], .prohibe, "transferirCederGravarOEnajenarLaConcesion"⟩
]

end Guatemala
