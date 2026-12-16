import Guatemala.Textos.Bancos

namespace Guatemala

/- Lote 14: Ley de Bancos y Grupos Financieros (Decreto 19-2002, con reformas hasta 2016 según la copia).
   Montos en unidades monetarias enteras; porcentajes en puntos; plazos en la unidad de la clave. -/
def reglasLote14 : List Regla := [
  ⟨Bancos.art6, [.hecho "bancoPrivadoNacional"], .requiere, "constituirseComoSociedadAnonima"⟩,
  ⟨Bancos.art7, [.hecho "constitucionDeBanco"], .requiere, "autorizacionDeLaJuntaMonetaria"⟩,
  ⟨Bancos.art7, [.hecho "constitucionDeBanco", .negativo "dictamenPrevioDeLaSuperintendenciaDeBancos"],
    .prohibe, "autorizarLaConstitucion"⟩,
  ⟨Bancos.art9, [.hecho "bancoAutorizado", .maximo "mesesDesdeLaNotificacion" 6], .afirma, "inicioDeOperacionesEnPlazo"⟩,
  ⟨Bancos.art9, [.hecho "bancoAutorizado", .minimo "mesesDesdeLaNotificacion" 7, .negativo "prorrogaDeLaSuperintendencia"],
    .niega, "inicioDeOperacionesEnPlazo"⟩,
  ⟨Bancos.art10, [.hecho "modificacionDeEscrituraConstitutivaDeBanco"], .requiere, "autorizacionDeLaJuntaMonetaria"⟩,
  ⟨Bancos.art15, [.hecho "capitalSocialDeBancoNacional"], .requiere, "accionesNominativas"⟩,
  ⟨Bancos.art18, [.hecho "capitalPagadoDeSucursalDeBancoExtranjero", .negativo "autorizacionDeLaJuntaMonetaria"],
    .prohibe, "retirarElCapital"⟩,
  ⟨Bancos.art19, [.hecho "adquisicionDeAcciones", .minimo "porcentajeDelCapitalPagado" 5], .requiere, "autorizacionDeLaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art20, [.hecho "consejoDeAdministracionDeBanco", .minimo "numeroDeAdministradores" 3], .afirma, "integracionMinimaCumplida"⟩,
  ⟨Bancos.art20, [.hecho "consejoDeAdministracionDeBanco", .maximo "numeroDeAdministradores" 2], .niega, "integracionMinimaCumplida"⟩,
  ⟨Bancos.art23, [.hecho "asistenteConInteresPersonalEnElAsunto"], .obliga, "abstenerseDeParticiparEnLaDeliberacion"⟩,
  ⟨Bancos.art26, [.hecho "sucursalDeBancoExtranjero"], .requiere, "unoOMasAdministradoresDomiciliadosEnElPais"⟩,
  ⟨Bancos.art27, [.hecho "agrupacionDeDosOMasPersonasJuridicasFinancieras", .hecho "unaDeEllasEsBanco", .hecho "controlComun"],
    .afirma, "grupoFinanciero"⟩,
  ⟨Bancos.art32, [.hecho "empresaControladora"], .requiere, "sociedadAnonimaConAccionesNominativas"⟩,
  ⟨Bancos.art33, [.hecho "constitucionDeEmpresaControladora"], .requiere, "autorizacionDeLaJuntaMonetaria"⟩,
  ⟨Bancos.art34, [.hecho "fusionIncorporacionOSeparacionDeEmpresaDelGrupo"], .requiere, "autorizacionDeLaJuntaMonetaria"⟩,
  ⟨Bancos.art35, [.hecho "empresaControladora", .minimo "porcentajeDeParticipacionEnElCapitalPagado" 51], .afirma, "controlEfectivo"⟩,
  ⟨Bancos.art35, [.hecho "empresaControladora", .maximo "porcentajeDeParticipacionEnElCapitalPagado" 50], .niega, "controlEfectivo"⟩,
  ⟨Bancos.art36, [.hecho "empresaEspecializadaEnServiciosFinancierosDeGrupo"], .afirma, "supervisionConsolidadaDeLaSuperintendencia"⟩,
  ⟨Bancos.art40, [.hecho "empresaNoPertenecienteAGrupoFinanciero"], .niega, "vigilanciaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art42, [.hecho "bancoAutorizado"], .permite, "pactarLibrementeTasasDeInteresComisionesYCargos"⟩,
  ⟨Bancos.art43, [.hecho "bancoAutorizado", .hecho "cambioDeHorarioDeAtencion"], .obliga, "comunicarloALaSuperintendencia"⟩,
  ⟨Bancos.art45, [.hecho "banco", .hecho "financiamientoParaEspeculacion"], .prohibe, "realizarLaOperacion"⟩,
  ⟨Bancos.art48, [.hecho "gastosDeOrganizacionDeBanco", .maximo "porcentajeDelCapitalPagadoInicial" 5], .afirma, "computablesComoGastosDeOrganizacion"⟩,
  ⟨Bancos.art48, [.hecho "gastosDeOrganizacionDeBanco", .maximo "aniosDeAmortizacion" 5], .afirma, "amortizacionEnPlazo"⟩,
  ⟨Bancos.art50, [.hecho "bancoQueConcedeFinanciamiento"], .obliga, "verificarCapacidadDelSolicitanteDeGenerarFlujos"⟩,
  ⟨Bancos.art51, [.hecho "creditoBancario"], .requiere, "garantiaFiduciariaHipotecariaPrendariaOMobiliaria"⟩,
  ⟨Bancos.art55, [.hecho "bancoOEmpresaDeGrupoFinanciero"], .obliga, "administrarRiesgosDeCreditoMercadoYLiquidez"⟩,
  ⟨Bancos.art57, [.hecho "bancoOEmpresaDeGrupoFinanciero"], .obliga, "mantenerSistemaDeControlInterno"⟩,
  ⟨Bancos.art61, [.hecho "bancoOEmpresaDeGrupoFinanciero"], .obliga, "presentarInformacionMensualYDeCadaEjercicio"⟩,
  ⟨Bancos.art64, [.hecho "bancoOSociedadFinanciera"], .obliga, "mantenerPatrimonioMinimoEnRelacionConSusRiesgos"⟩,
  ⟨Bancos.art67, [.hecho "patrimonioComputableMenorAlRequerido"], .afirma, "deficienciaPatrimonial"⟩,
  ⟨Bancos.art68, [.hecho "empresaControladora"], .obliga, "consolidarMensualmenteLosEstadosFinancieros"⟩,
  ⟨Bancos.art70, [.hecho "deficienciaPatrimonialDeBanco"], .obliga, "informarInmediatamenteALaSuperintendencia"⟩,
  ⟨Bancos.art70, [.hecho "deficienciaPatrimonialInformada", .maximo "diasDesdeElInforme" 5], .afirma, "planDeRegularizacionEnPlazo"⟩,
  ⟨Bancos.art70, [.hecho "deficienciaPatrimonialInformada", .minimo "diasDesdeElInforme" 6, .negativo "planDeRegularizacionPresentado"],
    .niega, "planDeRegularizacionEnPlazo"⟩,
  ⟨Bancos.art75, [.hecho "bancoOSociedadFinancieraQueSuspendeElPagoDeObligaciones"], .obliga, "juntaMonetariaSuspendeOperacionesDeInmediato"⟩,
  ⟨Bancos.art77, [.hecho "regimenDeSuspensionDeOperaciones"], .afirma, "procesosYMedidasCautelaresEnSuspenso"⟩
]

end Guatemala
