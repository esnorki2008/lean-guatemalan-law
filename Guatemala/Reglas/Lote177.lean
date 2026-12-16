import Guatemala.Textos.Bancos

namespace Guatemala

/- Lote 177: Ley de Bancos y Grupos Financieros (Decreto 19-2002), artículos restantes con reglas
   explícitas: objeto, constitución, capital, grupos financieros, patrimonio, regularización,
   Fondo para la Protección del Ahorro, infracciones y juicios ejecutivos. -/
def reglasLote177 : List Regla := [
  ⟨Bancos.art1, [.hecho "leyDeBancos"], .afirma, "reguladoraDeCreacionOrganizacionFusionYLiquidacionDeBancosYGruposFinancieros"⟩,
  ⟨Bancos.art8, [.hecho "solicitudParaConstituirBanco"], .requiere, "presentarseALaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art13, [.hecho "menorDeEdadOQuebrado"], .prohibe, "actuarComoOrganizadorAccionistaOAdministradorDelBancoEnFormacion"⟩,
  ⟨Bancos.art14, [.hecho "bancoNacional", .hecho "paisAnfitrionConSupervisionInternacional"], .permite, "establecerSucursalesEnElExtranjero"⟩,
  ⟨Bancos.art17, [.hecho "aumentoDeCapitalDeUnBanco", .maximo "diasParaInformarALaSuperintendencia" 5], .obliga, "informarALaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art17, [.hecho "aumentoDeCapitalDeBancoNacional"], .requiere, "accionesNominativas"⟩,
  ⟨Bancos.art17, [.hecho "pagoDeAumentoDeCapital"], .requiere, "pagoTotalmenteEnEfectivo"⟩,
  ⟨Bancos.art21, [.hecho "consejoDeAdministracion"], .obliga, "serResponsableDeLaLiquidezYSolvenciaDelBanco"⟩,
  ⟨Bancos.art24, [.hecho "miembroOFuncionarioDeOtroBanco"], .prohibe, "serMiembroDelConsejoOGerenteGeneralDeUnBanco"⟩,
  ⟨Bancos.art29, [.hecho "empresaDelGrupoFinanciero"], .permite, "actuarDeManeraConjuntaFrenteAlPublico"⟩,
  ⟨Bancos.art31, [.hecho "grupoFinancieroDeHechoDeclarado"], .obliga, "conformarseComoGrupoFinanciero"⟩,
  ⟨Bancos.art38, [.hecho "empresaDeApoyoAlGiroBancario", .negativo "asumeRiesgoCrediticio"], .afirma, "empresaDeApoyoAlGiroBancario"⟩,
  ⟨Bancos.art44, [.hecho "banco"], .obliga, "mantenerProporcionesGlobalesEnMonedaExtranjeraSegunLaJuntaMonetaria"⟩,
  ⟨Bancos.art52, [.hecho "concesionDeCredito"], .obliga, "evaluarContinuamenteLaCapacidadDePagoDelDeudor"⟩,
  ⟨Bancos.art53, [.hecho "bancoQueOtorgaFinanciamiento"], .obliga, "valuarActivosYOperacionesContingentes"⟩,
  ⟨Bancos.art54, [.hecho "bienRecibidoDeBuenaFeComoGarantiaOEnPago"], .permite, "adquirirActivosExtraordinarios"⟩,
  ⟨Bancos.art56, [.hecho "bancoOEmpresaDelGrupoFinanciero"], .obliga, "contarConPoliticasEscritasActualizadas"⟩,
  ⟨Bancos.art58, [.hecho "entidadReguladaPorLaLeyDeBancos"], .obliga, "proporcionarInformacionAlSistemaDeInformacionDeRiesgos"⟩,
  ⟨Bancos.art62, [.hecho "banco"], .obliga, "divulgarInformacionSuficienteSobreSusActividadesYPosicionFinanciera"⟩,
  ⟨Bancos.art63, [.hecho "directorGerenteOEmpleadoDeBanco", .negativo "excepcionPorLavadoDeDinero"], .prohibe, "proporcionarInformacionDeDepositantesYOperaciones"⟩,
  ⟨Bancos.art66, [.hecho "posicionPatrimonial"], .requiere, "patrimonioComputableNoMenorAlPatrimonioRequerido"⟩,
  ⟨Bancos.art69, [.hecho "deficienciaPatrimonialDelGrupoFinanciero"], .obliga, "entidadControladoraOEmpresaResponsableSubsanarla"⟩,
  ⟨Bancos.art72, [.hecho "deficienciaPatrimonialDelGrupoFinanciero"], .obliga, "informarInmediatamenteALaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art74, [.hecho "bancoObligadoAPlanDeRegularizacion"], .permite, "superintendenciaDesignarDelegadoConDerechoAVeto"⟩,
  ⟨Bancos.art78, [.hecho "suspensionDeOperacionesDelBanco", .maximo "diasParaNombrarLaJuntaDeExclusion" 1], .obliga, "juntaMonetariaNombrarJuntaDeExclusionDeActivosYPasivos"⟩,
  ⟨Bancos.art78, [.hecho "juntaDeExclusionDeActivosYPasivos", .intervalo "miembrosDeLaJuntaDeExclusion" 3 3], .afirma, "conformadaPorTresMiembrosRelevadosDeFianza"⟩,
  ⟨Bancos.art80, [.hecho "activosExcluidosPorLaJuntaDeExclusion"], .afirma, "procesosYMedidasCautelaresQuedanEnSuspenso"⟩,
  ⟨Bancos.art88, [.hecho "bancoCotizanteAlFondoParaLaProteccionDelAhorro", .intervalo "porMilarComponenteFijoAnual" 2 2], .obliga, "aportarCuotaMensualFijaDeUnaDoceavaParteDelDosPorMilarDeDepositos"⟩,
  ⟨Bancos.art88, [.hecho "bancoCotizanteAlFondoParaLaProteccionDelAhorro", .maximo "porMilarComponenteVariableAnual" 2], .obliga, "aportarComponenteVariableDeHastaElDosPorMilarDeDepositos"⟩,
  ⟨Bancos.art92, [.hecho "recursosDelFondoParaLaProteccionDelAhorro"], .obliga, "bancoDeGuatemalaInvertirConCriteriosDeSeguridadLiquidezYRentabilidad"⟩,
  ⟨Bancos.art94, [.hecho "bancoDeGuatemala"], .obliga, "presentarALaJuntaMonetariaInformeTrimestralDelFondo"⟩,
  ⟨Bancos.art94, [.hecho "bancoConOperacionesDepositarias"], .obliga, "informarQueLaCoberturaAplicaALosDepositosHastaElMontoDeCobertura"⟩,
  ⟨Bancos.art102, [.hecho "usoDeLaPalabraBancoOFinancieraSinAutorizacion", .intervalo "unidadesDeMultaDiaria" 100 500], .afirma, "multaDiariaDeLaSuperintendenciaDeBancos"⟩,
  ⟨Bancos.art106, [.hecho "juicioPromovidoPorBancoOGrupoFinanciero"], .afirma, "juezCompetenteDelDomicilioDelEjecutanteDeLosBienesODeLaObligacion"⟩,
  ⟨Bancos.art108, [.hecho "ejecucionPromovidaPorBanco"], .derecho, "designarYRemoverAlDepositario"⟩,
  ⟨Bancos.art112, [.hecho "entidadDeIntermediacionFinancieraRegistradaEnElExtranjeroQueOperaFueraDeSuPais"], .afirma, "entidadFueraDePlazaOffShore"⟩,
  ⟨Bancos.art113, [.hecho "entidadFueraDePlazaQueOperaEnGuatemala"], .requiere, "autorizacionDeLaJuntaMonetariaPrevioDictamenDeLaSuperintendencia"⟩
]

end Guatemala
