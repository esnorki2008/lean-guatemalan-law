import Guatemala.Textos.Presupuesto

namespace Guatemala

/- Lote 141: Ley Orgánica del Presupuesto (Decreto 101-97), arts. 2–80 Bis seleccionados:
   ejercicio fiscal, presupuesto, ejecución, crédito público y sanciones. -/
def reglasLote141 : List Regla := [
  ⟨Presupuesto.art6, [.hecho "ejercicioFiscalDelSectorPublico"], .afirma, "inicioElUnoDeEneroYTerminaElTreintaYUnoDeDiciembre"⟩,
  ⟨Presupuesto.art10, [.hecho "presupuestoDeOrganismosYEntes"], .afirma, "anualYContieneLaTotalidadDeAsignacionesYRecursos"⟩,
  ⟨Presupuesto.art16, [.hecho "organismosYEntidadesRegidasPorLaLey"], .obliga, "llevarRegistrosDeLaEjecucionPresupuestaria"⟩,
  ⟨Presupuesto.art17, [.hecho "controlDePresupuestosDelSectorPublico", .negativo "municipalidadOUniversidadDeSanCarlos"], .afirma, "correspondeAlMinisterioDeFinanzasPublicas"⟩,
  ⟨Presupuesto.art18, [.hecho "economiasSuperavitEIngresosEventuales"], .permite, "atenderGastosOperacionalesDeInversionOServicioDeLaDeuda"⟩,
  ⟨Presupuesto.art19, [.hecho "leyDePresupuestoGeneral"], .afirma, "constaDeTresTitulos"⟩,
  ⟨Presupuesto.art23, [.hecho "proyectoDePresupuestoGeneral", .maximo "fechaLimiteDosDeSeptiembre" 2], .obliga, "organismoEjecutivoPresentarloAlCongreso"⟩,
  ⟨Presupuesto.art24, [.hecho "presupuestoNoAprobadoAlIniciarElAnioFiscal"], .afirma, "rigeDeNuevoElPresupuestoDelEjercicioAnterior"⟩,
  ⟨Presupuesto.art28, [.hecho "ingresosCorrientesSignificativamenteInferioresALoEstimado"], .obliga, "ministerioDeFinanzasRealizarAjustesPresupuestarios"⟩,
  ⟨Presupuesto.art30Bis, [.hecho "obraDeInfraestructuraDelEstado"], .requiere, "ejecutarseEnInmuebleDePropiedadOPosesionDelEstado"⟩,
  ⟨Presupuesto.art37, [.hecho "gastoComprometidoYNoDevengadoAl31DeDiciembre"], .permite, "trasladarseAlEjercicioSiguiente"⟩,
  ⟨Presupuesto.art37, [.hecho "gastoDevengadoYNoPagadoAl31DeDiciembre"], .obliga, "cancelarseDuranteElAnioSiguiente"⟩,
  ⟨Presupuesto.art38, [.hecho "saldoDeEfectivoNoDevengadoAl31DeDiciembre", .maximo "diasParaReintegrar" 10], .obliga, "reintegrarloALaCuentaFondoComunCuentaUnicaNacional"⟩,
  ⟨Presupuesto.art43, [.hecho "finDeEjercicioPresupuestario"], .obliga, "prepararLaLiquidacionDelPresupuesto"⟩,
  ⟨Presupuesto.art47, [.hecho "municipalidad"], .obliga, "remitirPresupuestosAprobadosAlMinisterioAlCongresoYALaContraloria"⟩,
  ⟨Presupuesto.art49, [.hecho "direccionDeContabilidadDelEstado"], .afirma, "organoRectorDelSistemaDeContabilidadIntegradaGubernamental"⟩,
  ⟨Presupuesto.art55, [.hecho "tesoreriaNacional"], .afirma, "organoRectorDelSistemaDeTesoreria"⟩,
  ⟨Presupuesto.art55Bis, [.hecho "ingresosDelEstado"], .obliga, "depositarseEnElFondoComun"⟩,
  ⟨Presupuesto.art57, [.hecho "deficienciaEstacionalDeIngresos"], .permite, "organismoEjecutivoUsarLetrasDeTesoreria"⟩,
  ⟨Presupuesto.art59, [.hecho "bancoDeGuatemalaOAgenteFinancieroDelGobierno"], .obliga, "rendirInformesDiariosAlMinisterioDeFinanzas"⟩,
  ⟨Presupuesto.art62, [.hecho "ministerioDeFinanzasPublicas"], .afirma, "organoRectorDelSistemaDeCreditoPublico"⟩,
  ⟨Presupuesto.art64, [.hecho "entidadDelSectorPublicoQueIniciaTramitesDeCreditoPublico"], .requiere, "autorizacionPreviaDelMinisterioDeFinanzasPublicas"⟩,
  ⟨Presupuesto.art70, [.hecho "operacionDeCreditoPublicoContrariaALaLey"], .afirma, "nulaYSinEfecto"⟩,
  ⟨Presupuesto.art72, [.hecho "titulosDeDeudaPublicaEmitidos"], .permite, "rescateAnticipadoPorElMinisterioDeFinanzas"⟩,
  ⟨Presupuesto.art74, [.hecho "operacionDelBancoDeGuatemalaParaEstabilidadMonetaria"], .exime, "disposicionesDeLaLeyOrganicaDelPresupuesto"⟩,
  ⟨Presupuesto.art76, [.hecho "retribucionPersonalNoDevengadaOServicioNoPrestado"], .prohibe, "reconocerlo"⟩,
  ⟨Presupuesto.art78, [.hecho "dietasDeServidoresPublicos"], .afirma, "noSeConsideranSalarios"⟩,
  ⟨Presupuesto.art78, [.hecho "fijacionDeDietas", .negativo "entidadConPlenaAutonomia"], .requiere, "acuerdoGubernativoConDictamenFavorableDelMinisterioDeFinanzas"⟩,
  ⟨Presupuesto.art79, [.hecho "funcionarioQueRecaudaAdministraOCustodiaFondosDelEstado"], .obliga, "caucionarSuResponsabilidadMedianteFianza"⟩,
  ⟨Presupuesto.art80Bis, [.hecho "funcionarioQueIncumpleSinCausaJustificada"], .afirma, "multaDelCincoPorCientoDeLaAsignacionPendienteDeProgramar"⟩
]

end Guatemala
