import Guatemala.Textos.Microfinanzas
import Guatemala.Textos.ReglamentoContrataciones1992

namespace Guatemala

/- Lote 196: Ley de Microfinanzas (Decreto 25-2016) y Reglamento de la Ley de Contrataciones
   del Estado (Acuerdo Gubernativo 1056-92), artículos restantes con reglas explícitas. -/
def reglasLote196 : List Regla := [
  ⟨Microfinanzas.art11, [.hecho "miembroDeJuntaMonetariaOFuncionarioDelBanguatOSuperintendencia"], .prohibe, "actuarComoOrganizadorAccionistaOAdministradorDeEntidadDeMicrofinanzas"⟩,
  ⟨Microfinanzas.art11, [.hecho "menorDeEdad"], .prohibe, "actuarComoOrganizadorAccionistaOAdministradorDeEntidadDeMicrofinanzas"⟩,
  ⟨Microfinanzas.art11, [.hecho "quebradoInsolventeNoRehabilitado"], .prohibe, "actuarComoOrganizadorAccionistaOAdministradorDeEntidadDeMicrofinanzas"⟩,
  ⟨Microfinanzas.art11, [.hecho "condenadoPorQuiebraCulpableOFraudulenta"], .prohibe, "actuarComoOrganizadorAccionistaOAdministradorDeEntidadDeMicrofinanzas"⟩,
  ⟨Microfinanzas.art25, [.hecho "entidadDeMicrofinanzas"], .obliga, "mantenerProporcionesGlobalesEnMonedaExtranjeraSegunLaJuntaMonetaria"⟩,
  ⟨Microfinanzas.art38, [.hecho "registroContableDeEntidadDeMicrofinanzas"], .requiere, "normasDeLaJuntaMonetariaYNormasInternacionalesDeContabilidad"⟩,
  ⟨Microfinanzas.art40, [.hecho "entidadDeMicrofinanzas"], .obliga, "divulgarAlPublicoInformacionPrecisaCorrectaYOportunaDeSuPosicionFinanciera"⟩,
  ⟨Microfinanzas.art45, [.hecho "entidadDeMicrofinanzas"], .obliga, "mantenerPatrimonioComputableNoMenorAlPatrimonioRequerido"⟩,
  ⟨Microfinanzas.art54, [.hecho "suspensionDeOperacionesDeEntidadDeMicrofinanzas"], .obliga, "juntaMonetariaNombrarJuntaDeExclusionDeTresMiembrosAMasTardarAlDiaSiguiente"⟩,
  ⟨Microfinanzas.art55, [.hecho "suspensionDeOperacionesDeEntidadDeMicrofinanzas"], .obliga, "juntaMonetariaNombrarRepresentanteLegalAMasTardarAlDiaSiguiente"⟩,
  ⟨Microfinanzas.art57, [.hecho "procesoOMedidaCautelarContraActivosExcluidosTransferidos"], .afirma, "quedaEnSuspenso"⟩,
  ⟨Microfinanzas.art63, [.hecho "transmisionDeActivosOTransferenciaDePasivosPorExclusion"], .exime, "impuestoAlValorAgregadoYTimbresFiscales"⟩,
  ⟨Microfinanzas.art63, [.hecho "rentaDeFideicomisoDeExclusionDeActivos"], .exime, "impuestoSobreLaRenta"⟩,
  ⟨Microfinanzas.art64, [.hecho "fondoDeGarantiaParaDepositantesEnMicrofinanzas"], .afirma, "garantizaLaRecuperacionDeDepositosEInversiones"⟩,
  ⟨Microfinanzas.art67, [.hecho "entidadDeMicrofinanzas"], .obliga, "aportarMensualmenteCuotaFijaDeUnaDoceavaParteDelDosPorMillarDeDepositos"⟩,
  ⟨Microfinanzas.art71, [.hecho "bancoDeGuatemalaComoAdministradorDelFondoDeGarantia"], .prohibe, "invertirEnInstrumentosAcargoDeEntidadesQueContribuyenAlFondo"⟩,
  ⟨Microfinanzas.art73, [.hecho "bancoDeGuatemalaAdministradorDelFondoDeGarantia"], .obliga, "presentarTrimestralmenteALaJuntaMonetariaInformeDeOperaciones"⟩,
  ⟨Microfinanzas.art73, [.hecho "entidadDeMicrofinanzasQueCaptaOperaciones"], .obliga, "informarQueLaCoberturaAplicaADepositosEInversionesHastaElMontoDeCobertura"⟩,
  ⟨ReglamentoContrataciones1992.art13, [.hecho "seDeprescindeDeLaNegociacionEntreEntidadesPublicas"], .obliga, "dependenciaCalcularYPagarLaCompensacionConCargoALaPartidaPresupuestaria"⟩,
  ⟨ReglamentoContrataciones1992.art29, [.hecho "valorOriginalAjustadoDelContrato"], .afirma, "valorOriginalPorIndiceDePreciosDelMesAnteriorEntreIndiceDelMesDeLaOferta"⟩,
  ⟨ReglamentoContrataciones1992.art37, [.hecho "adjudicacionAprobadaYNotificada", .hecho "oferenteEnTercerLugarOSiguiente"], .permite, "cancelarLaGarantiaDeSostenimientoDeOferta"⟩,
  ⟨ReglamentoContrataciones1992.art37, [.hecho "oferenteEnSegundoLugar"], .requiere, "mantenerGarantiaHastaQueElContratoSeaAprobado"⟩,
  ⟨ReglamentoContrataciones1992.art47, [.hecho "personaPrecalificada"], .requiere, "inscripcionEnLibrosAutorizadosPorLaContraloriaGeneralDeCuentas"⟩,
  ⟨ReglamentoContrataciones1992.art49, [.hecho "interesadoInscritoEnElRegistro", .hecho "solicitudDelInteresado"], .obliga, "registroEntregarConstanciaDeInscripcionYCapacidadEconomica"⟩,
  ⟨ReglamentoContrataciones1992.art57, [.hecho "accionFrivolaEImpertinenteQueEntorpeceLaContratacion"], .obliga, "estadoDemandarCompensacionPorDanosYPerjuicios"⟩,
  ⟨ReglamentoContrataciones1992.art64, [.hecho "contratoDeConcesion"], .requiere, "aceptacionDeLosReglamentosDelObjetoDeLaConcesion"⟩,
  ⟨ReglamentoContrataciones1992.art67, [.hecho "servicioConcesionadoNotoriamenteDeficiente"], .obliga, "estadoRescatarElServicioIndemnizandoSiProcede"⟩,
  ⟨ReglamentoContrataciones1992.art67, [.hecho "concesionarioAumentaTarifasSinAutorizacion"], .obliga, "estadoRescatarElServicioIndemnizandoSiProcede"⟩
]

end Guatemala
