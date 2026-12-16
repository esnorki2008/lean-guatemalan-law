import Guatemala.Textos.Trabajo

namespace Guatemala

/- Lote 211: Código de Trabajo (Decreto 1441), artículos restantes con reglas explícitas:
   representantes, contrato colectivo, suspensión, terminación por causa justa, trabajo del
   mar, sindicatos, inspección, competencia, procedimiento y conflictos colectivos. -/
def reglasLote211 : List Regla := [
  ⟨Trabajo.art4, [.hecho "representanteDelPatronoConFuncionesDeDireccionOAdministracion"], .afirma, "obligaDirectamenteAlPatronoEnSusRelacionesConLosTrabajadores"⟩,
  ⟨Trabajo.art15, [.hecho "casoNoPrevistoPorElCodigoNiPorLasLeyesDeTrabajo"], .afirma, "seResuelveConPrincipiosDelDerechoDeTrabajoLuegoEquidadYCostumbreYPorUltimoDerechoComun"⟩,
  ⟨Trabajo.art36, [.hecho "profesionalTituladoOTecnicoDeConocimientosMuyCalificados"], .exime, "restriccionesDeLosDosArticulosAnteriores"⟩,
  ⟨Trabajo.art47, [.hecho "individuoObligadoPorContratoColectivo", .hecho "incumplimientoQueLeOcasionaPerjuicioIndividual"], .permite, "ejercerLasAccionesNacidasDelContratoColectivo"⟩,
  ⟨Trabajo.art48, [.hecho "accionFundadaEnContratoColectivoIntentadaPorIndividuoOSindicato"], .permite, "otrosSindicatosAfectadosApersonarseEnElLitigio"⟩,
  ⟨Trabajo.art73, [.hecho "suspensionColectivaPorHuelgaOParoDentroDeLosTerminosLegales"], .afirma, "surteEfectoDesdeElDiaEnQueSeLlevenACabo"⟩,
  ⟨Trabajo.art73, [.hecho "suspensionColectivaPorOtraCausa", .hecho "patronoIniciaComprobacionEnInspeccionGeneral", .maximo "diasDesdeElHechoQueLaOriginoParaIniciarLaComprobacion" 3], .afirma, "surteEfectoDesdeQueConcluyeElDiaDelHecho"⟩,
  ⟨Trabajo.art73, [.hecho "inspeccionGeneralConcluyeQueLaSuspensionEsInjustificada"], .afirma, "trabajadoresPuedenConcluirSusContratosConResponsabilidadDelPatrono"⟩,
  ⟨Trabajo.art79, [.hecho "patronoQueNoPagaElSalarioCompletoEnLaFechaYLugarConvenidos"], .afirma, "causaJustaDeTerminacionParaElTrabajador"⟩,
  ⟨Trabajo.art79, [.hecho "patronoQueIncurreEnFaltaDeProbidadOInjuriaCalumniaOViasDeHechoContraElTrabajador"], .afirma, "causaJustaDeTerminacionParaElTrabajador"⟩,
  ⟨Trabajo.art154, [.hecho "salarioDeDescansosDeMaternidadPorUnidadDeTiempo"], .afirma, "promedioDeSalariosOrdinariosYExtraordinariosDeLosUltimosSeisMeses"⟩,
  ⟨Trabajo.art154, [.hecho "salarioDeDescansosDeMaternidadPagadoDeOtraManera"], .afirma, "promedioDeLosSalariosDevengadosEnLosUltimosNoventaDias"⟩,
  ⟨Trabajo.art182, [.hecho "variacionDelDestinoDeLaNaveAntesDeIniciarElViaje"], .afirma, "causaJustaDeTerminacionDelContratoDeEmbarcoParaElTrabajador"⟩,
  ⟨Trabajo.art182, [.hecho "estadoDeGuerraConLaNacionDeDestino"], .afirma, "causaJustaDeTerminacionDelContratoDeEmbarcoParaElTrabajador"⟩,
  ⟨Trabajo.art182, [.hecho "epidemiaSeguraEnElPuertoDeDescargaAntesDelViaje"], .afirma, "causaJustaDeTerminacionDelContratoDeEmbarcoParaElTrabajador"⟩,
  ⟨Trabajo.art199, [.hecho "trabajoDeFamiliaEjecutadoPorConyugesAscendientesYDescendientesEnSuHabitacion"], .afirma, "obligacionesRecaenSobreElJefeDeFamilia"⟩,
  ⟨Trabajo.art211, [.hecho "organismoEjecutivoPorConductoDelMinisterioDeTrabajo"], .obliga, "garantizarLaLibertadSindicalYMantenerAsesoriaJuridicaGratuitaParaOrganizarse"⟩,
  ⟨Trabajo.art221, [.hecho "estatutosDeUnSindicato"], .requiere, "denominacionObjetoDomicilioDerechosYObligacionesDeLosMiembros"⟩,
  ⟨Trabajo.art221, [.hecho "trabajadorMiembroConCesantiaObligada", .maximo "mesesDeCesantia" 12], .afirma, "noPierdeSusDerechosSindicales"⟩,
  ⟨Trabajo.art270, [.hecho "desobedienciaDeMandatoJudicialEnJuicioOConciliacionDeTrabajo"], .afirma, "correccionDisciplinariaAunQueSePeneConMulta"⟩,
  ⟨Trabajo.art281, [.hecho "inspectorDeTrabajoOTrabajadorSocialDebidamenteAcreditado"], .permite, "visitarLugaresDeTrabajoAHorasDiurnasONocturnas"⟩,
  ⟨Trabajo.art281, [.hecho "libroDeContabilidadAExaminar"], .requiere, "autorizacionDelTribunalCompetenteDeTrabajo"⟩,
  ⟨Trabajo.art314, [.hecho "diferenciaDeTrabajoConLugarDeEjecucion", .negativo "pactoQueNotoriamenteFavorezcaAlTrabajador"], .afirma, "competenteElJuezDeLaZonaDelLugarDeEjecucionDelTrabajo"⟩,
  ⟨Trabajo.art314, [.hecho "variosLugaresDeEjecucionDelTrabajo"], .afirma, "competenteElJuezDeLaResidenciaHabitualDelDemandante"⟩,
  ⟨Trabajo.art314, [.hecho "conflictoEntrePatronosOEntreTrabajadoresPorMotivoDelTrabajo"], .afirma, "competenteElJuezDeLaResidenciaHabitualDelDemandado"⟩,
  ⟨Trabajo.art319, [.hecho "excusaRecusacionOImpedimentoDeJuezDeTrabajo"], .afirma, "pasanLosAutosAlJuezDeIgualCategoriaMasProximo"⟩,
  ⟨Trabajo.art326, [.hecho "expedienteDeTrabajo"], .requiere, "formarsePorDuplicado"⟩,
  ⟨Trabajo.art343, [.hecho "primeraComparecenciaConExcepcionesDilatorias"], .obliga, "juezResolverlasEnLaPrimeraComparecencia"⟩,
  ⟨Trabajo.art343, [.hecho "excepcionPerentoriaONacidaDespuesDeLaContestacion"], .afirma, "seResuelveEnSentencia"⟩,
  ⟨Trabajo.art345, [.hecho "resolucionQueDaTramiteALaDemandaOReconvencion"], .obliga, "pedirDeOficioCertificacionesDeDocumentosOfrecidosEnOficinaPublicaOPoderDeLitigantes"⟩,
  ⟨Trabajo.art355, [.hecho "testigoQueNoSeIdentificaConvenientementeCuandoSeDuda"], .prohibe, "prestarDeclaracion"⟩,
  ⟨Trabajo.art396, [.hecho "huelgaOParoDeclarado", .hecho "solicitudDeUnDelegadoDeLasPartes", .maximo "diasParaPronunciarseSobreJusticiaOInjusticia" 15], .obliga, "juezPronunciarseSobreLaJusticiaOInjusticiaDelMovimiento"⟩,
  ⟨Trabajo.art396, [.hecho "dictamenTecnicoEconomicoSolicitadoAlMinisterioDeTrabajo", .maximo "diasParaRendirElDictamen" 10], .obliga, "ministerioRendirElDictamen"⟩,
  ⟨Trabajo.art419, [.hecho "inspeccionGeneralConoceHechoDeViolacionPorConstanciaODenuncia"], .obliga, "ordenarLaVerificacionLoMasProntoPosible"⟩
]

end Guatemala
