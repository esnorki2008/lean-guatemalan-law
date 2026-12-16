import Guatemala.Textos.Presupuesto

namespace Guatemala

/- Lote 13: Ley Orgánica del Presupuesto (Decreto 101-97, con reformas). Los artículos `Bis` se citan con su sufijo;
   los plazos usan días corridos salvo que la clave diga «Habiles». -/
def reglasLote13 : List Regla := [
  ⟨Presupuesto.art4, [.hecho "entePublicoQueManejaRecursosOBienesDelEstado"], .obliga, "elaborarYPresentarRendicionDeCuentas"⟩,
  ⟨Presupuesto.art9, [.hecho "ministerioDeFinanzasPublicas"], .afirma, "organoRectorDelProcesoPresupuestario"⟩,
  ⟨Presupuesto.art14, [.hecho "presupuestoDeIngresosOEgresos"], .requiere, "baseContableDelDevengado"⟩,
  ⟨Presupuesto.art21, [.hecho "organismoOEntidadDescentralizadaOAutonoma"], .obliga, "presentarAnteproyectoConPlanesOperativos"⟩,
  ⟨Presupuesto.art26, [.hecho "creditoPresupuestarioAprobado"], .afirma, "limiteMaximoDeLasAsignaciones"⟩,
  ⟨Presupuesto.art26, [.hecho "compromisoOGastoDevengado", .negativo "saldoDisponibleDeCreditoPresupuestario"], .prohibe, "adquirirloODevengarlo"⟩,
  ⟨Presupuesto.art26, [.hecho "disposicionDeCreditoParaFinalidadDistinta"], .prohibe, "hacerlo"⟩,
  ⟨Presupuesto.art26Bis, [.hecho "compromisoOContratoDeEntidadDelEstado"], .requiere, "constanciaDeDisponibilidadPresupuestaria"⟩,
  ⟨Presupuesto.art27, [.hecho "presupuestoGeneralEnVigor", .maximo "diasDesdeLaVigencia" 15], .afirma, "distribucionAnaliticaEnPlazo"⟩,
  ⟨Presupuesto.art27, [.hecho "presupuestoGeneralEnVigor", .minimo "diasDesdeLaVigencia" 16, .negativo "distribucionAnaliticaAprobada"],
    .niega, "distribucionAnaliticaEnPlazo"⟩,
  ⟨Presupuesto.art32, [.hecho "transferenciaEntreInstituciones"], .requiere, "acuerdoGubernativoRefrendadoYDictamenFavorableDeFinanzas"⟩,
  ⟨Presupuesto.art32, [.hecho "transferenciaDentroDeUnaMismaInstitucion"], .requiere, "acuerdoDelMinisterioDeFinanzasPublicas"⟩,
  ⟨Presupuesto.art32Bis, [.hecho "aporteAlSectorPrivadoOExterno"], .obliga, "registrarEnSicoinLosDatosDelReceptor"⟩,
  ⟨Presupuesto.art33Ter, [.hecho "contratacionDeObrasOAdquisicion"], .obliga, "cumplirLaLeyDeContrataciones"⟩,
  ⟨Presupuesto.art36, [.hecho "cuentasDelPresupuestoGeneral"], .afirma, "cierreElTreintaYUnoDeDiciembre"⟩,
  ⟨Presupuesto.art36, [.hecho "ingresoRecaudadoDespuesDelCierre"], .afirma, "perteneceAlNuevoEjercicio"⟩,
  ⟨Presupuesto.art40, [.hecho "presupuestoDeEntidadDescentralizada"], .afirma, "aprobacionAntesDelQuinceDeDiciembre"⟩,
  ⟨Presupuesto.art40, [.hecho "entidadDescentralizadaSinPresupuestoEnLaFechaPrevista"], .obliga, "finanzasLoElaboraDeOficio"⟩,
  ⟨Presupuesto.art44, [.hecho "organismoOEnteDelSectorPublico", .hecho "receptorSinPresupuestoAprobado"],
    .prohibe, "realizarAportesOTransferencias"⟩,
  ⟨Presupuesto.art52, [.hecho "ingresoPorRecaudarIncobrable", .hecho "mediosDeCobroAgotados"], .permite, "declararloIncobrable"⟩,
  ⟨Presupuesto.art53, [.hecho "donacionOCooperacionNoReembolsableConGastosEstatales", .negativo "aprobacionDelMinisterioDeFinanzas"],
    .prohibe, "recibirla"⟩,
  ⟨Presupuesto.art53Bis, [.hecho "proyectoConCooperacionExterna", .hecho "prestamo", .maximo "diasHabilesDesdeElCierreDelMes" 10],
    .afirma, "informeMensualEnPlazo"⟩,
  ⟨Presupuesto.art56, [.hecho "presupuestoGeneral"], .afirma, "contaConProgramaAnualDeCaja"⟩,
  ⟨Presupuesto.art57Bis, [.hecho "pagoDeObligacionesDelEstado"], .afirma, "serealizaPorElFondoComunCuentaUnicaNacional"⟩,
  ⟨Presupuesto.art67, [.hecho "operacionDeCreditoPublico"], .requiere, "opinionTecnicaPreviaALaFormalizacion"⟩,
  ⟨Presupuesto.art68, [.hecho "entidadDescentralizadaOAutonomaNoFinanciera", .negativo "excedeLaCapacidadDePago"],
    .permite, "operacionesDeCreditoPublico"⟩,
  ⟨Presupuesto.art77, [.hecho "funcionarioNoIncluidoEnElListado"], .prohibe, "asignarGastosDeRepresentacion"⟩
]

end Guatemala
