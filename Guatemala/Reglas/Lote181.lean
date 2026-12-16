import Guatemala.Textos.ProcesalPenal

namespace Guatemala

/- Lote 181: Código Procesal Penal (Decreto 51-92), artículos restantes con reglas explícitas:
   fines del proceso, oportunidad, competencia, derechos del imputado, aprehensión, autos,
   sentencia, apelación especial, costas y defensa pública. -/
def reglasLote181 : List Regla := [
  ⟨ProcesalPenal.art5, [.hecho "procesoPenal"], .afirma, "averiguarElHechoDelictivoYSusCircunstanciasLaParticipacionDelSindicadoLaSentenciaYSuEjecucion"⟩,
  ⟨ProcesalPenal.art25, [.hecho "delitoDeEscasaInsignificancia", .hecho "consentimientoDelAgraviado", .hecho "autorizacionDelJuez", .negativo "cometidoPorFuncionarioEnElCargo", .maximo "anosDeMaximoDePena" 2], .permite, "ministerioPublicoAbstenerseDeEjercitarLaAccionPenal"⟩,
  ⟨ProcesalPenal.art25, [.hecho "culpabilidadMinimaDelSindicado", .negativo "cometidoPorFuncionarioEnElCargo"], .permite, "ministerioPublicoAbstenerseDeEjercitarLaAccionPenal"⟩,
  ⟨ProcesalPenal.art27, [.hecho "suspensionCondicionalDeLaPersecucionPenal", .hecho "imputadoConformeConLosHechos", .hecho "danoReparadoOAfianzado"], .permite, "juezDePrimeraInstanciaDisponerLaSuspension"⟩,
  ⟨ProcesalPenal.art36, [.hecho "renunciaDeLaAccionPrivada"], .afirma, "aprovechaSoloAPartipesAQuienesSeRefiere"⟩,
  ⟨ProcesalPenal.art36, [.hecho "representanteDeMenorOIncapaz"], .requiere, "autorizacionJudicialParaRenunciarOALaQuerella"⟩,
  ⟨ProcesalPenal.art43, [.hecho "materiaPenal"], .afirma, "competenJuecesDePazNarcoactividadAmbientePrimeraInstanciaSentenciaSalasCorteYEjecucion"⟩,
  ⟨ProcesalPenal.art71, [.hecho "imputado"], .derecho, "hacerValerSusDerechosPorSiOPorDefensorDesdeElPrimerActoDelProcedimiento"⟩,
  ⟨ProcesalPenal.art71, [.hecho "sindicadoPrivadoDeLibertad"], .obliga, "autoridadAvisarleInmediatamenteSusDerechos"⟩,
  ⟨ProcesalPenal.art77, [.hecho "internacionEnHospitalPsiquiatricoParaObservacion"], .requiere, "ordenDelJuezDePrimeraInstanciaOTribunalCompetente"⟩,
  ⟨ProcesalPenal.art77, [.hecho "internacionParaObservacion", .maximo "mesesDeInternacion" 1], .afirma, "duracionMaximaDeUnMes"⟩,
  ⟨ProcesalPenal.art83, [.hecho "declaracionDelSindicadoEnProcedimientoPreparatorio"], .requiere, "constarEnActaFirmadaPorTodos"⟩,
  ⟨ProcesalPenal.art84, [.hecho "declaracionDelSindicadoEnProcedimientoPreparatorio"], .obliga, "comunicarAlDefensorElDiaYLaHora"⟩,
  ⟨ProcesalPenal.art258, [.hecho "personaConOrdenDeDetencionOFugadaDeEstablecimiento"], .permite, "aprehensionDeLaPersona"⟩,
  ⟨ProcesalPenal.art258, [.hecho "aprehendidoPorOrdenDeDetencionOFuga"], .obliga, "ponerloInmediatamenteADisposicionDeLaAutoridad"⟩,
  ⟨ProcesalPenal.art260, [.hecho "autoDePrision"], .requiere, "datosDelImputadoHechoFundamentosYDisposicionesPenales"⟩,
  ⟨ProcesalPenal.art321, [.hecho "autoDeProcesamiento"], .requiere, "datosDelImputadoHechoCalificacionLegalYFundamentos"⟩,
  ⟨ProcesalPenal.art389, [.hecho "sentenciaPenal"], .requiere, "hechosAcreditadosRazonamientosYParteResolutiva"⟩,
  ⟨ProcesalPenal.art415, [.hecho "sentenciaOResolucionQuePoneFinALaAccionOALaPena"], .permite, "recursoDeApelacionEspecial"⟩,
  ⟨ProcesalPenal.art423, [.hecho "apelacionEspecialInterpuesta"], .obliga, "remitirLasActuacionesElDiaHabilSiguienteDeNotificadasLasPartes"⟩,
  ⟨ProcesalPenal.art423, [.hecho "apelacionEspecialInterpuesta", .maximo "diasParaComparecerYFijarLugar" 5], .obliga, "partesComparecerYFijarNuevoLugarParaNotificaciones"⟩,
  ⟨ProcesalPenal.art425, [.hecho "apelacionEspecialRecibida"], .obliga, "tribunalExaminarRequisitosDeTiempoArgumentacionFundamentacionYProtesta"⟩,
  ⟨ProcesalPenal.art515, [.hecho "incidenteORecursoDesfavorable"], .afirma, "costasALaParteQueLoInterpuso"⟩,
  ⟨ProcesalPenal.art515, [.hecho "incidenteORecursoFavorable"], .afirma, "costasALosQueSeOpusieron"⟩,
  ⟨ProcesalPenal.art519, [.hecho "conmutacionDeLaPena"], .obliga, "juezDeEjecucionAsegurarElPagoDeLasCostasConFianzaOGarantia"⟩,
  ⟨ProcesalPenal.art540, [.hecho "abogadoDelServicioPublicoDeDefensaPenal", .negativo "beneficiarioSinMediosEconomicos"], .derecho, "cobrarHonorariosDelCondenadoEnCostasODeSuCliente"⟩,
  ⟨ProcesalPenal.art540, [.hecho "beneficiarioSinMediosEconomicosParaSuSubsistencia"], .afirma, "defensorPagadoSegunElArancelEspecialDeLaTesoreriaDelOrganismoJudicial"⟩
]

end Guatemala
