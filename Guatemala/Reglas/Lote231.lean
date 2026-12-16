import Guatemala.Textos.ReglamentoPresupuesto

namespace Guatemala

/- Lote 231: Reglamento de la Ley Orgánica del Presupuesto (Acuerdo Gubernativo 540-2013),
   artículos restantes con plazos y obligaciones expresas (CODEDE, transferencias,
   liquidación, tesorería y caja única). -/
def reglasLote231 : List Regla := [
  ⟨ReglamentoPresupuesto.art3, [.hecho "unidadDePlanificacionDeUnOrganismoDelEstado"], .obliga, "asesorarALaMaximaAutoridadEnPoliticasPlanesProgramasYProyectos"⟩,
  ⟨ReglamentoPresupuesto.art19, [.hecho "desviacionRespectoDeMetasYCalendariosDeTrabajo"], .obliga, "ministerioDeFinanzasInformarAlMinisterioOEntidadParaAplicarMedidasCorrectivas"⟩,
  ⟨ReglamentoPresupuesto.art28, [.hecho "presupuestoAprobadoDeCadaEjercicioFiscal", .maximo "diasParaTrasladarloALaSegeplan" 15], .obliga, "direccionTecnicaDelPresupuestoTrasladarloElectronicamente"⟩,
  ⟨ReglamentoPresupuesto.art31, [.hecho "consejoDepartamentalDeDesarrolloConEjecucionDeProyectos", .maximo "diaDeEneroParaPresentarElInforme" 31], .obliga, "presentarElInformeDeEjecucionPresupuestariaDelEjercicioAnterior"⟩,
  ⟨ReglamentoPresupuesto.art36, [.hecho "transferenciaPresupuestariaTipoIntraUno", .maximo "diasCalendarioParaResolver" 10], .obliga, "resolverlaTrasConcluirLaDocumentacionYLosTramites"⟩,
  ⟨ReglamentoPresupuesto.art46, [.hecho "entidadDescentralizadaOAutonomaIncluidaLaUsacYLasMunicipalidades"], .obliga, "presentarLaLiquidacionDeSuPresupuestoALaDireccionDeContabilidadDelEstado"⟩,
  ⟨ReglamentoPresupuesto.art50, [.hecho "liquidacionDelPresupuestoGeneralYCierreContable"], .requiere, "balanceGeneralEstadoDeResultadosYEstadosDeEjecucionPresupuestaria"⟩,
  ⟨ReglamentoPresupuesto.art51, [.hecho "organismoOEntidadDescentralizadaOAutonoma"], .obliga, "remitirLosEstadosFinancierosDelCierreAnteriorALaDireccionDeContabilidadDelEstado"⟩,
  ⟨ReglamentoPresupuesto.art58, [.hecho "flujoDeCajaDeLaTesoreriaNacional"], .afirma, "cuotasDePagoConVigenciaDeUnAno"⟩,
  ⟨ReglamentoPresupuesto.art69, [.hecho "recursosDepositadosEnLaCuentaUnicaNacional"], .obliga, "ministerioDeFinanzasLlevarControlYRegistroPorEntidadTitularEnElSicoin"⟩,
  ⟨ReglamentoPresupuesto.art70, [.hecho "entidadIntegradaALaCajaUnica"], .obliga, "presentarLaProgramacionDeCajaAlMinisterioDeFinanzas"⟩,
  ⟨ReglamentoPresupuesto.art71, [.hecho "pagoOrdenadoPorEntidadDeCajaUnica"], .afirma, "tesoreriaNacionalLiquidaPorElSistemaBancarioNacional"⟩,
  ⟨ReglamentoPresupuesto.art89, [.hecho "fideicomisoConAsignacionPresupuestariaVigente"], .requiere, "unidadEjecutoraEspecifica"⟩
]

end Guatemala
