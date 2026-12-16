import Guatemala.Textos.Presupuesto
import Guatemala.Textos.GarantiasMobiliarias

namespace Guatemala

/- Lote 195: Ley Orgánica del Presupuesto (Decreto 101-97) y Ley de Garantías Mobiliarias
   (Decreto 51-2007), artículos restantes con reglas explícitas. -/
def reglasLote195 : List Regla := [
  ⟨Presupuesto.art5, [.hecho "comisionTecnicaDeFinanzasPublicas"], .afirma, "asesoraAlMinistroYViceministrosDeFinanzasPublicas"⟩,
  ⟨Presupuesto.art15, [.hecho "creditoParaObraOBienesConEjecucionMayorAUnEjercicioFiscal"], .requiere, "montoInvertidoEnAnosAnterioresYFuturosConCronogramaDeEjecucionFisica"⟩,
  ⟨Presupuesto.art22, [.hecho "asignacionPrivativaDeOrdenConstitucionalOLegal"], .afirma, "seDeterminaSobreIngresosTributariosSinDestinoEspecifico"⟩,
  ⟨Presupuesto.art29, [.hecho "ministroOSecretarioDeEstadoOPresidenteDeOrganismo"], .afirma, "autorizadorDeEgresos"⟩,
  ⟨Presupuesto.art29, [.hecho "autorizadorDeEgresos"], .permite, "delegarLaAutorizacionEnOtroServidorPublicoDeLaInstitucion"⟩,
  ⟨Presupuesto.art31, [.hecho "institucionConIngresosPropios"], .obliga, "registrarlosEnElSicoin"⟩,
  ⟨Presupuesto.art33, [.hecho "recursoAsignadoConObligacionDeReembolsoParaProyectoQueProduceRenta"], .permite, "darseEnFideicomiso"⟩,
  ⟨Presupuesto.art33, [.hecho "fideicomisoDelEstado"], .requiere, "constituirseEnBancoDelSistemaNacional"⟩,
  ⟨Presupuesto.art45, [.hecho "empresaConCapitalMayoritarioDelEstado"], .afirma, "reglamentoDefineMetodosEspecificosDelSistemaPresupuestario"⟩,
  ⟨Presupuesto.art51, [.hecho "ministerioDeFinanzasPublicas"], .obliga, "coordinarConMunicipiosElSistemaDeInformacionFinanciera"⟩,
  ⟨Presupuesto.art58, [.hecho "ministerioDeFinanzasPublicas"], .permite, "autorizarFondosRotativosConLosLimitesDelReglamento"⟩,
  ⟨Presupuesto.art75, [.hecho "remuneracionDeFuncionariosYEmpleadosPublicos", .negativo "leyEspecificaDelOrganismoOEntidad"], .afirma, "seFijaConLaLeyDeSalariosDeLaAdministracionPublica"⟩,
  ⟨Presupuesto.art75, [.hecho "remuneracionDeFuncionariosYEmpleadosPublicos"], .obliga, "elaborarAnualmentePresupuestoAnaliticoDePuestosYRemuneraciones"⟩,
  ⟨Presupuesto.art80, [.hecho "organoRectorDeSistemaRegulado"], .obliga, "dictarLasDisposicionesQueFacilitenElCumplimientoDeLaLey"⟩,
  ⟨GarantiasMobiliarias.art4, [.hecho "garantiaMobiliaria"], .permite, "constituirseSobreBienesMueblesPresentesOFuturosParaObligacionesDeTodaNaturaleza"⟩,
  ⟨GarantiasMobiliarias.art14, [.hecho "garantiaMobiliariaSinPosesion", .negativo "pactoEnContrario"], .derecho, "deudorGaranteUsarDisponerYConservarLosBienesEnElCursoNormalDeSusNegocios"⟩,
  ⟨GarantiasMobiliarias.art21, [.hecho "deudorDelCreditoEnGarantia"], .permite, "oponerAlAcreedorGarantizadoLasExcepcionesDelContratoOriginal"⟩,
  ⟨GarantiasMobiliarias.art22, [.hecho "deudorDeCreditoCedidoEnGarantia", .negativo "notificacionDelAcreedorGarantizado"], .permite, "extinguirSuObligacionPagandoAlDeudorGarante"⟩,
  ⟨GarantiasMobiliarias.art22, [.hecho "pagoDeSaldoDespuesDeNotificacionDelAcreedorGarantizado"], .obliga, "pagarElSaldoAlAcreedorGarantizado"⟩,
  ⟨GarantiasMobiliarias.art24, [.hecho "garantiaMobiliariaSobreCredito", .negativo "creditoDocumentario"], .afirma, "validaAunConAcuerdoQueLimiteLaCesion"⟩,
  ⟨GarantiasMobiliarias.art26, [.hecho "garantiaSobreObligacionNoDineraria"], .derecho, "acreedorGarantizadoNotificarPersonalmenteAlObligado"⟩,
  ⟨GarantiasMobiliarias.art33, [.hecho "tituloRepresentativoEntregadoAlDeudorGarante"], .requiere, "registroDeLaNuevaGarantiaMobiliariaPorElAcreedor"⟩,
  ⟨GarantiasMobiliarias.art38, [.hecho "acreedorGarantizadoEnPosesion"], .prohibe, "usarLosBienesEnGarantiaSalvoLoAcordadoEnElContrato"⟩,
  ⟨GarantiasMobiliarias.art38, [.hecho "acreedorGarantizadoEnPosesionConDoloOCulpa"], .obliga, "indemnizarAlDeudorGarantePorLosDanosYPerjuicios"⟩,
  ⟨GarantiasMobiliarias.art46, [.hecho "usuarioNacionalOExtranjeroSolicitante"], .derecho, "accesoRemotoYElectronicoAlRegistroDeGarantiasMobiliarias"⟩,
  ⟨GarantiasMobiliarias.art48, [.hecho "solicitudDeInscripcionConsultaOCertificacionEnElRegistro"], .obliga, "pagarElArancelDelReglamentoDelRegistro"⟩,
  ⟨GarantiasMobiliarias.art51, [.hecho "registradorDeGarantiasMobiliarias"], .requiere, "abogadoYNotarioColegiadoActivoGuatemaltecoConDiezAnosDeEjercicio"⟩,
  ⟨GarantiasMobiliarias.art51, [.hecho "registradorDeGarantiasMobiliarias"], .afirma, "nombradoPorElPresidenteDeUnaTernaDelMinistroDeEconomia"⟩,
  ⟨GarantiasMobiliarias.art65, [.hecho "acreedorGarantizadoYDeudorGaranteConvienenEjecucionPrivada"], .permite, "ejecutarLaGarantiaMobiliariaEnFormaPrivada"⟩,
  ⟨GarantiasMobiliarias.art74, [.hecho "deudorGarante", .negativo "sinAsientoPrincipalDeNegocios"], .afirma, "domiciliadoDondeSeUbicaElAsientoPrincipalDeSusNegocios"⟩,
  ⟨GarantiasMobiliarias.art74, [.hecho "deudorGaranteSinAsientoPrincipalDeNegocios"], .afirma, "domiciliadoEnElLugarDeSuResidenciaHabitual"⟩,
  ⟨GarantiasMobiliarias.art78, [.hecho "garantiaMobiliaria"], .permite, "pactoDeAdquisicionEnPago"⟩,
  ⟨GarantiasMobiliarias.art80, [.hecho "contratoVigenteAlEntrarEnVigenciaLaLey"], .afirma, "continuaRigiendoseConLosTerminosOriginalmenteAcordados"⟩
]

end Guatemala
