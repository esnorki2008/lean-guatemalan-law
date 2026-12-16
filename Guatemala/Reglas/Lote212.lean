import Guatemala.Textos.ProcesalPenal

namespace Guatemala

/- Lote 212: Código Procesal Penal (Decreto 51-92), artículos restantes con reglas explícitas:
   acción penal, conversión, reconocimiento, declaración del sindicado, querellante,
   notificaciones, peritaje, debate, recursos y procedimiento simplificado. -/
def reglasLote212 : List Regla := [
  ⟨ProcesalPenal.art24, [.hecho "delitoDeAccionPublica", .negativo "delitoPerseguibleSoloPorInstanciaDeParte"], .obliga, "perseguirseDeOficioPorElMinisterioPublico"⟩,
  ⟨ProcesalPenal.art25Bis, [.hecho "criterioDeOportunidadNumeralesUnoACinco", .hecho "imputadoRepararoElDanoOAcuerdoConElAgraviado"], .requiere, "garantiasParaElCumplimientoDelAcuerdo"⟩,
  ⟨ProcesalPenal.art25Bis, [.hecho "criterioDeOportunidadSinAgraviadoDirecto", .hecho "imputadoInsolventeDeLosDanosASociedad"], .obliga, "prestarServicioSocialADiezAQuinceHorasSemanalesDuranteUnAno"⟩,
  ⟨ProcesalPenal.art25Ter, [.hecho "solicitudDeCriterioDeOportunidad"], .obliga, "juezDePazCitarALasPartesAAudienciaDeConciliacion"⟩,
  ⟨ProcesalPenal.art26, [.hecho "casoDeCriterioDeOportunidad", .negativo "impactoSocial"], .permite, "convertirLaAccionPublicaEnPrivada"⟩,
  ⟨ProcesalPenal.art26, [.hecho "delitoContraElPatrimonio", .negativo "impactoSocial", .hecho "autorizacionDelMinisterioPublico"], .permite, "convertirLaAccionPublicaEnPrivada"⟩,
  ⟨ProcesalPenal.art78, [.hecho "casoDeUrgenciaReconocimientoPersonalSinPerito", .hecho "anuenciaDelSindicado", .hecho "presenciaDelDefensor"], .permite, "reconocimientoPersonalSinMedicoForense"⟩,
  ⟨ProcesalPenal.art81, [.hecho "declaracionDelSindicado"], .requiere, "comunicarleElHechoLaCalificacionYLosElementosDePrueba"⟩,
  ⟨ProcesalPenal.art81, [.hecho "declaracionDelSindicado"], .derecho, "abstenerseDeDeclararSinQueSeUseEnSuPerjuicio"⟩,
  ⟨ProcesalPenal.art121, [.hecho "solicitudDeQuerellanteSinOposicion"], .afirma, "admisionDefinitiva"⟩,
  ⟨ProcesalPenal.art138, [.hecho "ejercicioDeLaAccionReparadora"], .derecho, "terceroCivilmenteDemandadoIntervenirEspontaneamente"⟩,
  ⟨ProcesalPenal.art150, [.hecho "expedienteJudicialPenal"], .requiere, "llevarseDuplicado"⟩,
  ⟨ProcesalPenal.art150Bis, [.hecho "incidenteSinProcedimientoEspecifico", .hecho "cuestionDeDerecho", .maximo "diasParaLaAudiencia" 2], .afirma, "audienciaDelIncidenteDentroDeLosPlazos"⟩,
  ⟨ProcesalPenal.art150Bis, [.hecho "incidenteSinProcedimientoEspecifico", .hecho "cuestionDeHecho", .maximo "diasParaLaAudiencia" 5], .afirma, "audienciaDelIncidenteDentroDeLosPlazos"⟩,
  ⟨ProcesalPenal.art166, [.hecho "notificacionPersonalEnElTribunal"], .requiere, "leerLaResolucionYDejarConstanciaConLugarDiaYHora"⟩,
  ⟨ProcesalPenal.art188, [.hecho "inspeccionJudicialConOposicionDeLasPersonas"], .permite, "compelerPorLaFuerzaPublica"⟩,
  ⟨ProcesalPenal.art196, [.hecho "identificacionDelCadaverInsuficiente", .hecho "estadoDelCadaverLoPermite"], .afirma, "exposicionDelCadaverAlPublicoAntesDelEnterramiento"⟩,
  ⟨ProcesalPenal.art218Ter, [.hecho "declaracionPorVideoconferenciaComoAnticipoDePrueba", .minimo "diasDeAnticipacionALasPartes" 10], .afirma, "diligenciaRegularmenteInformada"⟩,
  ⟨ProcesalPenal.art230, [.hecho "ordenDePeritaje"], .afirma, "partesPuedenProponerConsultoresTecnicosEnNumeroNoSuperiorAlDePeritos"⟩,
  ⟨ProcesalPenal.art292, [.hecho "cuestionPrejudicialAceptada", .hecho "imputadoDetenido"], .obliga, "ordenarSuLibertad"⟩,
  ⟨ProcesalPenal.art292, [.hecho "cuestionPrejudicialAceptada"], .afirma, "seSuspendeElProcedimientoSalvoActosUrgentesDeInvestigacion"⟩,
  ⟨ProcesalPenal.art292, [.hecho "cuestionPrejudicialRechazada"], .afirma, "continuaElProcedimiento"⟩,
  ⟨ProcesalPenal.art341, [.hecho "acusacionConVicioFormal"], .obliga, "ordenarAlMinisterioPublicoSuCorreccion"⟩,
  ⟨ProcesalPenal.art368, [.hecho "diaYHoraFijadosParaElDebate"], .obliga, "presidenteVerificarPresenciaDeLasPartesYDeclararAbiertoElDebate"⟩,
  ⟨ProcesalPenal.art377, [.hecho "testigoAntesDeDeclararEnElDebate"], .prohibe, "comunicarseConOtrosNiPresenciarElDebate"⟩,
  ⟨ProcesalPenal.art394, [.hecho "faltaOContradiccionEnLaMotivacionDeLaSentencia"], .afirma, "vicioQueHabilitaLaApelacionEspecial"⟩,
  ⟨ProcesalPenal.art394, [.hecho "faltaFechaOFirmaDeLosJueces"], .afirma, "vicioQueHabilitaLaApelacionEspecial"⟩,
  ⟨ProcesalPenal.art420, [.hecho "vicioDeLaSentenciaOInjusticiaNotoria"], .exime, "protestaPrevia"⟩,
  ⟨ProcesalPenal.art427, [.hecho "audienciaDelRecursoDeApelacionEspecial"], .prohibe, "replicas"⟩,
  ⟨ProcesalPenal.art429, [.hecho "deliberacionDiferidaEnApelacionEspecial", .maximo "diasParaPronunciarLaSentencia" 10], .afirma, "sentenciaPronunciadaEnAudienciaPublica"⟩,
  ⟨ProcesalPenal.art435, [.hecho "resolucionInterlocutoriaQuePoneFinALaAccionOALaPena"], .permite, "recursoDeCasacion"⟩,
  ⟨ProcesalPenal.art465, [.hecho "procedimientoAbreviadoConAcusacionAdmitida"], .prohibe, "condenaSuperiorALaPenaRequeridaPorElMinisterioPublico"⟩
]

end Guatemala
