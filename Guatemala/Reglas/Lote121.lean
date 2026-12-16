import Guatemala.Textos.OrganismoJudicial

namespace Guatemala

/- Lote 121: Ley del Organismo Judicial (Decreto 2-89), arts. 155–207: cosa juzgada, ejecución,
   actuaciones, certificaciones, medidas coercitivas, mandatarios judiciales y abogados.
   Montos en quetzales. -/
def reglasLote121 : List Regla := [
  ⟨OrganismoJudicial.art155, [.hecho "sentenciaEjecutoriada", .hecho "identidadDePersonasCosasPretensionYCausa"], .afirma, "cosaJuzgada"⟩,
  ⟨OrganismoJudicial.art156, [.hecho "ejecucionDeSentenciaCivil"], .afirma, "laEjecutaElJuezQueLaDictoEnPrimeraInstancia"⟩,
  ⟨OrganismoJudicial.art157, [.hecho "transaccionOLaudoConFuerzaEjecutiva"], .afirma, "seEjecutaPorElJuezQueDebioConocerElAsunto"⟩,
  ⟨OrganismoJudicial.art158, [.hecho "convenioCelebradoEnJuicio"], .afirma, "loEjecutaElJuezQueConoceElAsunto"⟩,
  ⟨OrganismoJudicial.art159, [.hecho "actuacionesJudiciales"], .prohibe, "usarAbreviaturasYCifrasSalvoCitasDeLeyes"⟩,
  ⟨OrganismoJudicial.art160, [.hecho "expedientesJudiciales"], .prohibe, "entregarlosEnConfianza"⟩,
  ⟨OrganismoJudicial.art161, [.hecho "expedientePerdido"], .afirma, "reposicionACostaDelResponsableConDanosYPerjuicios"⟩,
  ⟨OrganismoJudicial.art163, [.hecho "parientesEnUnMismoTribunalColegiado"], .prohibe, "serSimultaneamenteJueces"⟩,
  ⟨OrganismoJudicial.art168, [.hecho "tribunales"], .obliga, "prestarseMutuoAuxilioParaLasDiligencias"⟩,
  ⟨OrganismoJudicial.art169, [.hecho "ejecucionDeSentenciasYResoluciones"], .permite, "tribunalesRequerirAuxilioDeLaFuerzaPublica"⟩,
  ⟨OrganismoJudicial.art171, [.hecho "expedientesDeLosTribunales"], .afirma, "noDebenSalirDeLaOficinaPudiendoDarseFotocopiasOCertificaciones"⟩,
  ⟨OrganismoJudicial.art173, [.hecho "secretarioDelTribunalNotario"], .permite, "darFePlenaDeLasActuacionesJudicialesDeSuTribunal"⟩,
  ⟨OrganismoJudicial.art174, [.hecho "certificacionDeResoluciones"], .requiere, "hacerConstarSiExisteORecursoPendiente"⟩,
  ⟨OrganismoJudicial.art175, [.hecho "copiaDeExpediente"], .obliga, "secretarioPonerRazonDeLaFechaYRelacionSuscinta"⟩,
  ⟨OrganismoJudicial.art179, [.hecho "personaQueRehusaCumplirResolucionesEnLosPlazos"], .afirma, "tribunalesImponenMedidasCoercitivas"⟩,
  ⟨OrganismoJudicial.art180, [.hecho "abogadosRepresentantesYFuncionariosDelTribunal"], .afirma, "sujetosALosMismosApremiosQueLosLitigantes"⟩,
  ⟨OrganismoJudicial.art184, [.hecho "personaQueSeResisteAComparecerAnteElJuez", .negativo "disposicionEspecialDeLaLey"], .permite, "serConducidaPorLaPoliciaNacional"⟩,
  ⟨OrganismoJudicial.art185, [.hecho "tribunalQueNoImponeLasMultasDeLaLey"], .afirma, "titularesResponsablesPorSuValor"⟩,
  ⟨OrganismoJudicial.art188, [.hecho "personaQueNoQuiereONoPuedeGestionarPersonalmente"], .permite, "constituirMandatarioJudicial"⟩,
  ⟨OrganismoJudicial.art190, [.hecho "mandatarioJudicialPorSoloSuNombramiento"], .afirma, "tieneFacultadesSuficientesParaActosProcesales"⟩,
  ⟨OrganismoJudicial.art190, [.hecho "mandatarioJudicialQuePrestaConfesionODeclaracionDeParte"], .requiere, "facultadesEspecialmenteConferidas"⟩,
  ⟨OrganismoJudicial.art190, [.hecho "mandatarioJudicialQueSeAllanaODesisteDelJuicio"], .requiere, "facultadesEspecialmenteConferidas"⟩,
  ⟨OrganismoJudicial.art190, [.hecho "mandatarioJudicialQueCelebraTransaccionesYConvenios"], .requiere, "facultadesEspecialmenteConferidas"⟩,
  ⟨OrganismoJudicial.art191, [.hecho "mandatarioJudicial"], .obliga, "acreditarSuRepresentacion"⟩,
  ⟨OrganismoJudicial.art192, [.hecho "mandatarioJudicial"], .afirma, "sujetoALasProhibicionesYResponsabilidadDeLosAbogados"⟩,
  ⟨OrganismoJudicial.art193, [.hecho "personaConAutoDePrisionOCondenaPendiente"], .prohibe, "serMandatarioJudicial"⟩,
  ⟨OrganismoJudicial.art193, [.hecho "magistradoJuezFuncionarioOEmpleadoDelOrganismoJudicial"], .prohibe, "serMandatarioJudicial"⟩,
  ⟨OrganismoJudicial.art193, [.hecho "noAbogadoSinRelacionConyugalFamiliarNiCasoEspecial"], .prohibe, "serMandatarioJudicial"⟩,
  ⟨OrganismoJudicial.art193, [.hecho "mandatoParaJuzgadoMenorEnAsuntoDeCuantia", .maximo "cuantiaEnQuetzales" 500], .permite, "mandatarioNoAbogado"⟩,
  ⟨OrganismoJudicial.art194, [.hecho "revocatoriaDeMandato", .negativo "mandanteQueSeApersonaYFijaLugarParaNotificaciones"], .afirma, "noSurteEfectoEnElAsuntoEnQueActuaElMandatario"⟩,
  ⟨OrganismoJudicial.art195, [.hecho "otrosRepresentantesDeLasPartes"], .afirma, "aplicanseLasDisposicionesDelCapituloDeMandatariosJudiciales"⟩,
  ⟨OrganismoJudicial.art198, [.hecho "abogado"], .derecho, "justaLibertadParaSostenerPorEscritoYDePalabraLosDerechosDeSusClientes"⟩,
  ⟨OrganismoJudicial.art199, [.hecho "personaIncapacitada"], .prohibe, "actuarComoAbogado"⟩,
  ⟨OrganismoJudicial.art199, [.hecho "personaConAutoDePrisionOCondenaPendiente", .negativo "libertadEnLosCasosDeLaLey"], .prohibe, "actuarComoAbogado"⟩,
  ⟨OrganismoJudicial.art200, [.hecho "abogado"], .obliga, "guardarLealtadProcesalALasPartesYAlTribunal"⟩,
  ⟨OrganismoJudicial.art203, [.hecho "abogadoQueInterponeRecursosFrivolosOEscritosInjuriosos", .intervalo "multaEnQuetzales" 10 100], .afirma, "multaDeDiezACienQuetzalesLasDosPrimerasVeces"⟩,
  ⟨OrganismoJudicial.art203, [.hecho "abogadoQueInterponeRecursosFrivolosOEscritosInjuriosos", .hecho "terceraVez"], .afirma, "separacionDeLaDireccionYProcuracionDelAsunto"⟩
]

end Guatemala
