import Guatemala.Textos.SociedadesFinancieras
import Guatemala.Textos.SupervisionFinanciera

namespace Guatemala

/- Lote 218: Ley de Sociedades Financieras Privadas (Decreto-Ley 208) y Ley de Supervisión
   Financiera (Decreto 18-2002), artículos restantes con reglas explícitas. -/
def reglasLote218 : List Regla := [
  ⟨SociedadesFinancieras.art1, [.hecho "institucionNoAutorizadaConformeALaLey"], .prohibe, "operarComoSociedadFinancieraYUsarLaPalabraFinanciera"⟩,
  ⟨SociedadesFinancieras.art3, [.hecho "constitucionDeSociedadFinanciera"], .requiere, "requisitosDeLaLeyDeBancosYProcedimientoDeNuevosBancos"⟩,
  ⟨SociedadesFinancieras.art4, [.hecho "sociedadFinanciera"], .afirma, "sujetaALaJuntaMonetariaYALaVigilanciaDeLaSuperintendenciaDeBancos"⟩,
  ⟨SociedadesFinancieras.art5, [.hecho "sociedadFinancieraQueEmiteTitulosParaCaptarRecursosDelPublico"], .permite, "financiarOperacionesActivasDeLaLey"⟩,
  ⟨SociedadesFinancieras.art9, [.hecho "obligacionesDeLaSociedadFinancieraConVencimientoMenorOIgualATreintaDias", .minimo "porcentajeDeDepositoEnElBancoDeGuatemala" 35], .afirma, "depositoMinimoConforme"⟩,
  ⟨SociedadesFinancieras.art9, [.hecho "obligacionesDeLaSociedadFinancieraConVencimientoHastaUnAno", .minimo "porcentajeDeDepositoEnElBancoDeGuatemala" 10], .afirma, "depositoMinimoConforme"⟩,
  ⟨SociedadesFinancieras.art10, [.hecho "creditoObtenidoEnElExterior"], .requiere, "autorizacionPreviaDeLaJuntaMonetaria"⟩,
  ⟨SociedadesFinancieras.art11, [.hecho "creditoConVencimientoMenorDeTresAnos", .negativo "excepcionLegalYCondicionesDeLaJuntaMonetaria"], .prohibe, "otorgarlo"⟩,
  ⟨SociedadesFinancieras.art11, [.hecho "sociedadFinanciera"], .prohibe, "abrirYOperarCuentasDeDepositosMonetariosAhorroYPlazo"⟩,
  ⟨SociedadesFinancieras.art12, [.hecho "emisionDeObligacionesDeTerceros"], .requiere, "estudioTecnicoYEstudioFinancieroPrevios"⟩,
  ⟨SociedadesFinancieras.art14, [.hecho "bienInmuebleAdjudicadoORecibidoEnPago", .maximo "anosParaTransferirSuPropiedad" 3], .obliga, "transferirloPorVentaOPorOtroTitulo"⟩,
  ⟨SociedadesFinancieras.art14, [.hecho "bienInmuebleAdjudicadoORecibidoEnPago", .hecho "solicitudDeProrrogaAprobadaPorLaJuntaMonetaria", .maximo "anosDeProrrogaAdicional" 2], .permite, "prorrogarElPlazoDeTransferencia"⟩,
  ⟨SociedadesFinancieras.art17, [.hecho "interesesDeTitulosEmitidosPorLaSociedadFinancieraParaCaptarRecursos"], .exime, "impuestoSobreLaRenta"⟩,
  ⟨SupervisionFinanciera.art1, [.hecho "superintendenciaDeBancos"], .afirma, "organoDeBancaCentralTecnicoBajoLaDireccionDeLaJuntaMonetaria"⟩,
  ⟨SupervisionFinanciera.art2, [.hecho "funcionDeSupervisionDeLaSuperintendencia"], .afirma, "noImplicaAsuncionDeResponsabilidadPorLaGestionDeLasEntidades"⟩,
  ⟨SupervisionFinanciera.art4, [.hecho "superintendenteDeBancos"], .afirma, "autoridadAdministrativaSuperiorYRepresentanteLegal"⟩,
  ⟨SupervisionFinanciera.art11, [.hecho "superintendenteCondenadoEnSentenciaFirmeEnDelitosDeFaltaDeProbidad"], .afirma, "causalDeRemocionPorElPresidenteDeLaRepublica"⟩,
  ⟨SupervisionFinanciera.art11, [.hecho "superintendenteDeclaradoEnInterdiccionOQuiebra"], .afirma, "causalDeRemocionPorElPresidenteDeLaRepublica"⟩,
  ⟨SupervisionFinanciera.art14, [.hecho "intendenteDeLaSuperintendencia"], .requiere, "mismasCalidadesQueElSuperintendente"⟩,
  ⟨SupervisionFinanciera.art16, [.hecho "relacionLaboralDeLaSuperintendenciaConSusTrabajadores"], .afirma, "reglamentoInternoYSupletoriamenteElCodigoDeTrabajo"⟩,
  ⟨SupervisionFinanciera.art17, [.hecho "proyectoDePresupuestoDeLaSuperintendencia", .minimo "mesesDeAnticipacionAlEjercicioFiscal" 1], .obliga, "presentarloALaJuntaMonetariaParaSuAprobacion"⟩,
  ⟨SupervisionFinanciera.art18, [.hecho "auditoriaExternaDeLaSuperintendencia", .maximo "mesesParaConcluirDespuesDelCierreContable" 2], .obliga, "presentarElInformeALaJuntaMonetaria"⟩,
  ⟨SupervisionFinanciera.art22, [.hecho "aplicacionDeLaLeyDeSupervisionFinanciera"], .obliga, "juntaMonetariaEmitirLosReglamentosNecesarios"⟩
]

end Guatemala
