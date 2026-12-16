import Guatemala.Textos.Bancos

namespace Guatemala

/- Lote 129: Ley de Bancos y Grupos Financieros (Decreto 19-2002), arts. 1–111 seleccionados:
   uso de nombre, parentesco, Fondo para la Protección del Ahorro, exclusión de activos, quiebra,
   delito de intermediación financiera y sanciones (unidades de multa de US$1). -/
def reglasLote129 : List Regla := [
  ⟨Bancos.art2, [.hecho "sucursalDeBancoExtranjeroEstablecidaEnElPais"], .afirma, "seComprendeEnLaDenominacionBanco"⟩,
  ⟨Bancos.art12, [.hecho "entidadSinAutorizacionConformeALaLey"], .prohibe, "usarLasPalabrasBancoEnSuNombreODescripcionDeNegocios"⟩,
  ⟨Bancos.art22, [.hecho "miembroDelConsejoDeAdministracionOGerenteGeneral"], .afirma, "responsableCivilAdministrativaYPenalmentePorSusAccionesYOmisiones"⟩,
  ⟨Bancos.art25, [.hecho "personaConParentescoHastaCuartoGradoDeConsanguinidadOSegundoDeAfinidadConLosAdministradores", .negativo "excepcionDeLaJuntaMonetaria"], .prohibe, "bancoContratarlaComoFuncionarioOEmpleado"⟩,
  ⟨Bancos.art28, [.hecho "vigilanciaEInspeccionSobreUnGrupoFinanciero"], .afirma, "supervisionConsolidadaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art41, [.hecho "bancoAutorizado"], .permite, "operarEnMonedaNacionalOExtranjeraYRecibirDepositosMonetariosAPlazoYDeAhorro"⟩,
  ⟨Bancos.art41, [.hecho "inversionEnTitulosValoresDeEntidadesPrivadas"], .requiere, "aprobacionPreviaDeLaJuntaMonetaria"⟩,
  ⟨Bancos.art76, [.hecho "liquidacionVoluntariaAnteJuez"], .requiere, "autorizacionPreviaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art82, [.hecho "transferenciaDeActivosYPasivosConcluida", .maximo "diasParaInformeDeLaJuntaDeExclusion" 5], .obliga, "juntaDeExclusionRendirInformeEscritoALaJuntaMonetaria"⟩,
  ⟨Bancos.art82, [.hecho "transferenciaDeActivosYPasivosConcluida", .maximo "diasParaRevocarLaAutorizacion" 5], .obliga, "juntaMonetariaRevocarLaAutorizacionParaOperar"⟩,
  ⟨Bancos.art83, [.hecho "informeDeLaJuntaDeExclusionRecibido", .maximo "diasParaInstruirALaSuperintendencia" 15], .obliga, "juntaMonetariaInstruirParaSolicitarLaDeclaratoriaDeQuiebra"⟩,
  ⟨Bancos.art83, [.hecho "solicitudDeQuiebraRecibidaPorElJuzgado", .maximo "diasParaResolver" 5], .obliga, "juzgadoResolverLaDeclaratoriaDeQuiebra"⟩,
  ⟨Bancos.art85, [.hecho "fondoParaLaProteccionDelAhorro"], .afirma, "garantizaAlDepositanteLaRecuperacionDeSusDepositos"⟩,
  ⟨Bancos.art87, [.hecho "depositanteEnBancoPrivadoNacionalOSucursalExtranjera", .maximo "quetzalesDeCobertura" 20000], .afirma, "elFondoCubreHastaVeinteMilQuetzalesPorPersona"⟩,
  ⟨Bancos.art87, [.hecho "cuentasConSaldoInferiorOIgualALaCoberturaVigente", .maximo "porcentajeDeCuentasCubiertas" 89], .obliga, "juntaMonetariaModificarElMontoDeCobertura"⟩,
  ⟨Bancos.art89, [.hecho "bancoCuyoAporteAlFondoAlcanzaElCincoPorCiento"], .afirma, "cesaLaObligacionDeAportarCuotasDeFormacion"⟩,
  ⟨Bancos.art89, [.hecho "aporteDelBancoPorDebajoDelCincoPorCiento"], .obliga, "bancoReiniciarElPagoDeSusCuotasDeFormacion"⟩,
  ⟨Bancos.art90, [.hecho "recursosDelFondoParaLaProteccionDelAhorro"], .afirma, "administradosPorElBancoDeGuatemala"⟩,
  ⟨Bancos.art93, [.hecho "fondoParaLaProteccionDelAhorro"], .afirma, "sujetoALaVigilanciaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art96, [.hecho "personaSinAutorizacionQueCaptaDineroDelPublicoHabitualmente"], .afirma, "delitoDeIntermediacionFinanciera"⟩,
  ⟨Bancos.art97, [.hecho "empresaQueActuaComoGrupoFinancieroSinSerlo", .intervalo "unidadesDeMultaDiaria" 500 5000], .afirma, "multaDiariaHastaQueRegularice"⟩,
  ⟨Bancos.art97, [.hecho "empresaQueActuaComoGrupoFinancieroSinSerlo", .minimo "mesesSinRegularizar" 2], .afirma, "seAplicanSuspensionDeOperacionesOLiquidacion"⟩,
  ⟨Bancos.art99, [.hecho "primeraInfraccionDeBancoSociedadFinancieraOEntidadFueraDePlaza", .intervalo "unidadesDeMulta" 500 40000], .afirma, "sancionPecuniariaSegunLaGravedad"⟩,
  ⟨Bancos.art99, [.hecho "segundaInfraccionDeLaMismaNaturaleza"], .afirma, "sancionIgualAlDobleDeLaPrimera"⟩,
  ⟨Bancos.art99, [.hecho "terceraInfraccionDeLaMismaNaturaleza"], .afirma, "sancionIgualAlDobleDeLaSegunda"⟩,
  ⟨Bancos.art99, [.hecho "infraccionDeOtraEmpresaDeGrupoFinancieroSinSancionEspecifica", .intervalo "unidadesDeMulta" 100 10000], .afirma, "sancionPecuniariaSegunLaGravedad"⟩,
  ⟨Bancos.art103, [.hecho "unidadDeMulta"], .afirma, "valeUnDolarDeLosEstadosUnidosAlTipoDeCambioDeReferencia"⟩,
  ⟨Bancos.art104, [.hecho "resolucionDelSuperintendenteDeBancos"], .afirma, "obligatoriaConRecursoDeApelacionAnteLaJuntaMonetaria"⟩,
  ⟨Bancos.art109, [.hecho "juicioEjecutivoDeBancoOEmpresaDeGrupoFinanciero"], .afirma, "elJuezSoloDaTramiteALasExcepcionesDePrescripcionOPago"⟩,
  ⟨Bancos.art111, [.hecho "bancosYSociedadesFinancieras"], .obliga, "costearLosServiciosDeVigilanciaEInspeccionConCuotaAnual"⟩
]

end Guatemala
