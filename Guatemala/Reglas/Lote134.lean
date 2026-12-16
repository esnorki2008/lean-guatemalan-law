import Guatemala.Textos.ReglamentoPresupuesto

namespace Guatemala

/- Lote 134: Reglamento de la Ley Orgánica del Presupuesto (Acuerdo Gubernativo 540-2013), arts. 1–91
   seleccionados: UDAF, Comisión Técnica, calendario presupuestario, ajustes, devengados, tesorería,
   letras, crédito público y fideicomisos. Plazos en días hábiles y meses. -/
def reglasLote134 : List Regla := [
  ⟨ReglamentoPresupuesto.art1, [.hecho "organismoOEnteDelSectorPublico"], .obliga, "organizarUnaUnidadDeAdministracionFinanciera"⟩,
  ⟨ReglamentoPresupuesto.art5, [.hecho "normasInternacionalesDeContabilidad"], .afirma, "implementacionGradualPorAcuerdoMinisterialDeFinanzas"⟩,
  ⟨ReglamentoPresupuesto.art6, [.hecho "comisionTecnicaDeFinanzasPublicas"], .afirma, "organoAsesorDelMinistroYViceministrosDeFinanzas"⟩,
  ⟨ReglamentoPresupuesto.art10, [.hecho "comisionTecnicaDeFinanzasPublicas"], .afirma, "reuneOrdinariamenteAlMenosUnaVezAlMes"⟩,
  ⟨ReglamentoPresupuesto.art10, [.hecho "decisionDeLaComisionTecnica"], .requiere, "votoDeLaMitadMasUnoDeSusMiembros"⟩,
  ⟨ReglamentoPresupuesto.art11, [.hecho "presupuestosDelGobiernoCentralYEntidadesDescentralizadas"], .afirma, "principiosDeAnualidadUnidadEquilibrioProgramacionYPublicidad"⟩,
  ⟨ReglamentoPresupuesto.art12, [.hecho "formulacionYEjecucionDelPresupuestoDeEgresos"], .obliga, "utilizarElCatalogoDeInsumosDelSistemaIntegrado"⟩,
  ⟨ReglamentoPresupuesto.art13, [.hecho "ministerioDeFinanzasPublicasPorLaDireccionTecnicaDelPresupuesto"], .afirma, "organoRectorDelProcesoPresupuestarioPublico"⟩,
  ⟨ReglamentoPresupuesto.art23, [.hecho "secretariaDePlanificacionYProgramacion", .maximo "diaDeFebreroParaInformeDeEvaluacion" 28], .obliga, "presentarElInformeDeEvaluacionDeLaPoliticaGeneral"⟩,
  ⟨ReglamentoPresupuesto.art24, [.hecho "anteproyectoDePresupuesto", .maximo "diaDeJulioDePresentacion" 15], .obliga, "presentarloAlMinisterioDeFinanzasPublicas"⟩,
  ⟨ReglamentoPresupuesto.art29, [.hecho "contratoConCargoARenglonesDeConstruccionDeBienesNacionales"], .requiere, "constanciasDeDisponibilidadPresupuestariaYFinanciera"⟩,
  ⟨ReglamentoPresupuesto.art29, [.hecho "constanciasDeDisponibilidadPresupuestariaYFinanciera"], .obliga, "publicarlasEnGuatecomprasComoAnexosDelContrato"⟩,
  ⟨ReglamentoPresupuesto.art32, [.hecho "ejecucionDelPresupuestoDeIngresos"], .obliga, "publicarlaEnLaPaginaWebDelMinisterioDeFinanzas"⟩,
  ⟨ReglamentoPresupuesto.art34, [.hecho "ingresosTributarios"], .obliga, "administracionTributariaRegistrarlosAlMaximoDetalleEnElSICOIN"⟩,
  ⟨ReglamentoPresupuesto.art37, [.hecho "medidasDeAjustePresupuestario", .maximo "diasHabilesParaInformar" 5], .obliga, "ministerioDeFinanzasInformarALasInstitucionesYPublicarlas"⟩,
  ⟨ReglamentoPresupuesto.art41, [.hecho "gastosDevengadosNoPagadosAlTreintaYUnoDeDiciembre"], .obliga, "ministerioDeFinanzasCancelarlosConLasDisponibilidadesDelSiguienteEjercicio"⟩,
  ⟨ReglamentoPresupuesto.art42, [.hecho "institucionesConSaldosDeEfectivo"], .obliga, "trasladarlosALaCuentaGobiernoSinRequerimiento"⟩,
  ⟨ReglamentoPresupuesto.art44, [.hecho "ampliacionODisminucionPresupuestaria"], .requiere, "aprobacionDelOrganismoEjecutivo"⟩,
  ⟨ReglamentoPresupuesto.art48, [.hecho "presupuestosEInformesDeEntidadesDescentralizadasYAutonomas", .maximo "diaDeEneroDePresentacion" 31], .obliga, "presentarlos"⟩,
  ⟨ReglamentoPresupuesto.art53, [.hecho "donacionesEnEspecie"], .obliga, "registrarlasDirectamenteEnElSistemaDeContabilidadIntegrada"⟩,
  ⟨ReglamentoPresupuesto.art56, [.hecho "sistemaDeTesoreria"], .afirma, "objetivoGestionarEficientementeLaLiquidezDelTesoroPublico"⟩,
  ⟨ReglamentoPresupuesto.art57, [.hecho "pagoDeObligacionesDelPresupuestoDeEgresos"], .afirma, "correspondeALaTesoreriaNacionalBajoSuExclusivaResponsabilidad"⟩,
  ⟨ReglamentoPresupuesto.art59, [.hecho "saldosDelFondoComun", .negativo "disponibilidadGarantizada"], .prohibe, "tesoreriaUtilizarlosTemporalmente"⟩,
  ⟨ReglamentoPresupuesto.art60, [.hecho "pagoDeObligacionesDelEstado"], .afirma, "directoACadaBeneficiarioConComprobanteUnicoDeRegistro"⟩,
  ⟨ReglamentoPresupuesto.art61, [.hecho "programaAnualDeCaja"], .afirma, "elaboradoPorLaTesoreriaNacionalSegunProyeccionDeIngresosYPagos"⟩,
  ⟨ReglamentoPresupuesto.art62, [.hecho "emisionDeLetrasDeTesoreria"], .requiere, "acuerdoGubernativoYOpinionFavorableDeLaComisionTecnica"⟩,
  ⟨ReglamentoPresupuesto.art63, [.hecho "redencionDeLetrasDeTesoreria"], .afirma, "operacionDeCajaConCostosFinancierosConCargoALaPartidaPresupuestaria"⟩,
  ⟨ReglamentoPresupuesto.art73, [.hecho "funcionesDelSistemaDeCreditoPublico"], .afirma, "desarrolladasPorLaDireccionDeCreditoPublico"⟩,
  ⟨ReglamentoPresupuesto.art75, [.hecho "proyectoDeInversionSinAvanceFisicoYFinanciero", .minimo "anosSinAvance" 2], .afirma, "seEnviaReporteAlMinisterioDeFinanzasParaRenegociarElPrestamo"⟩,
  ⟨ReglamentoPresupuesto.art77, [.hecho "fondoDeAmortizacion"], .afirma, "cuentasFiscalesDeActivosAdministradasPorElBancoDeGuatemala"⟩,
  ⟨ReglamentoPresupuesto.art78, [.hecho "entidadDeudoraSinRecursosParaElPagoDeLaCuota", .minimo "mesesDeAnticipacionDelAviso" 2], .obliga, "informarALaDireccionDeCreditoPublicoYSuscribirConvenioDeReconocimientoDeDeuda"⟩,
  ⟨ReglamentoPresupuesto.art82, [.hecho "emisionDeTitulosValores"], .afirma, "bancoDeGuatemalaEmiteLosCertificadosRepresentativosGlobalesComoAgenteFinanciero"⟩,
  ⟨ReglamentoPresupuesto.art87, [.hecho "fideicomisoConstituidoConFondosPublicos"], .afirma, "seRigePorLaNormativaEspecificaEnConstitucionModificacionYLiquidacion"⟩
]

end Guatemala
