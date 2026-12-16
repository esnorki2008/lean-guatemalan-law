import Guatemala.Textos.ReglamentoPresupuesto

namespace Guatemala

/- Lote 187: Reglamento de la Ley Orgánica del Presupuesto (Acuerdo Gubernativo 540-2013),
   artículos restantes con reglas explícitas: comisión técnica, resultado económico, estructura
   programática, ingresos propios, caja única, crédito público y fideicomisos. -/
def reglasLote187 : List Regla := [
  ⟨ReglamentoPresupuesto.art2, [.hecho "unidadDeAdministracionFinanciera"], .obliga, "coordinarLaFormulacionDelPresupuestoYLaProgramacionDeLaEjecucion"⟩,
  ⟨ReglamentoPresupuesto.art7, [.hecho "comisionTecnicaDeFinanzasPublicas"], .afirma, "presididaPorElViceministroDeAdministracionFinanciera"⟩,
  ⟨ReglamentoPresupuesto.art14, [.hecho "recursosCorrientesMayoresQueGastosCorrientes"], .afirma, "ahorroEnCuentaCorriente"⟩,
  ⟨ReglamentoPresupuesto.art14, [.hecho "gastosCorrientesMayoresQueRecursosCorrientes"], .afirma, "desahorroEnCuentaCorriente"⟩,
  ⟨ReglamentoPresupuesto.art14, [.hecho "resultadoFinancieroNegativo"], .afirma, "deficitConFuentesDeFinanciamientoYSusAplicaciones"⟩,
  ⟨ReglamentoPresupuesto.art15, [.hecho "presupuestoDeInstitucionPublica"], .requiere, "programaSubprogramaProyectoYActividadUObra"⟩,
  ⟨ReglamentoPresupuesto.art22, [.hecho "leyDelPresupuestoGeneral"], .afirma, "constaDeTresTitulosIngresosEgresosYDisposicionesGenerales"⟩,
  ⟨ReglamentoPresupuesto.art27, [.hecho "cuotasFinancierasDeGasto"], .afirma, "autorizadasSegunElManualDelMinisterioDeFinanzas"⟩,
  ⟨ReglamentoPresupuesto.art33, [.hecho "ingresosPropiosDeDependenciasDelOrganismoEjecutivo"], .obliga, "utilizarseExclusivamenteParaGastosDeLosServiciosQuePrestan"⟩,
  ⟨ReglamentoPresupuesto.art33, [.hecho "ingresosPropiosDeDependenciasDelOrganismoEjecutivo"], .obliga, "incluirseAnualmenteEnElAnteproyectoDePresupuesto"⟩,
  ⟨ReglamentoPresupuesto.art40, [.hecho "gastoComprometidoYNoDevengadoAlCierreDelEjercicio", .maximo "mesesParaImputarAlNuevoPresupuesto" 6], .obliga, "unidadDeAdministracionFinancieraImputarloAlNuevoPresupuesto"⟩,
  ⟨ReglamentoPresupuesto.art43, [.hecho "acuerdoGubernativoQueApruebaPresupuestoDeEntidadAutonoma", .hecho "ministerioDeVinculo"], .requiere, "refrendoDelMinistroDeFinanzasYDelTitularDelMinisterioDeVinculo"⟩,
  ⟨ReglamentoPresupuesto.art43, [.hecho "acuerdoGubernativoQueApruebaPresupuestoDeEntidadAutonoma", .negativo "ministerioDeVinculo"], .requiere, "refrendoUnicamenteDelMinistroDeFinanzas"⟩,
  ⟨ReglamentoPresupuesto.art64, [.hecho "ministerioDeFinanzasPorLaTesoreriaNacional"], .permite, "autorizarElFuncionamientoDeFondosRotativos"⟩,
  ⟨ReglamentoPresupuesto.art65, [.hecho "tesoreriaNacional"], .permite, "otorgarAnticiposSegunLosManuales"⟩,
  ⟨ReglamentoPresupuesto.art67, [.hecho "implementacionDeLaCajaUnica"], .requiere, "procedimientoDelMinisterioDeFinanzasPublicas"⟩,
  ⟨ReglamentoPresupuesto.art74, [.hecho "operacionDeCreditoPublico"], .requiere, "aprobacionDelCongresoSegunElArticulo171LiteralIConstitucional"⟩,
  ⟨ReglamentoPresupuesto.art80, [.hecho "funcionarioQueAdministraFondosDeFinanciamientoExterno"], .requiere, "contratacionConRenglon011O022"⟩,
  ⟨ReglamentoPresupuesto.art81, [.hecho "entidadDescentralizadaQueRequiereGarantiaSoberana"], .requiere, "limiteDeEndeudamientoFijadoPorLaDireccionDeCreditoPublico"⟩
]

end Guatemala
