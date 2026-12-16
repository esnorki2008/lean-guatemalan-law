import Guatemala.Textos.Trabajo

namespace Guatemala

/- Lote 128: Código de Trabajo (Decreto 1441), arts. 205–413: prescripción, faltas y sanciones,
   Inspección General, tribunales de trabajo y conciliación y arbitraje.
   Plazos en días hábiles, meses y horas; multas en salarios mínimos mensuales. -/
def reglasLote128 : List Regla := [
  ⟨Trabajo.art205, [.hecho "trabajadorAgricola"], .derecho, "habitacionesQueReunanCondicionesHigienicas"⟩,
  ⟨Trabajo.art214, [.hecho "celebracionDeContratosYPactosColectivos"], .afirma, "correspondeConExclusividadALosSindicatos"⟩,
  ⟨Trabajo.art260, [.hecho "reclamoPorDespidoOCorreccionDisciplinaria", .minimo "diasHabilesDesdeTerminacionOImposicion" 31], .afirma, "prescribeElDerechoDelTrabajador"⟩,
  ⟨Trabajo.art266, [.hecho "demandaOGestionAnteAutoridadCompetente"], .afirma, "seInterrumpeLaPrescripcion"⟩,
  ⟨Trabajo.art266, [.hecho "reconocimientoDelDerechoOPagoParcial"], .afirma, "seInterrumpeLaPrescripcion"⟩,
  ⟨Trabajo.art266, [.hecho "fuerzaMayorOCasoFortuitoComprobados"], .afirma, "seInterrumpeLaPrescripcion"⟩,
  ⟨Trabajo.art271, [.hecho "faltaDeTrabajoOPrevisionSocial", .minimo "mesesDesdeLaFalta" 6], .afirma, "prescribenLaAccionYLaSancionAdministrativa"⟩,
  ⟨Trabajo.art271, [.hecho "reincidenciaDelInfractor"], .afirma, "multaIncrementadaEnCincuentaPorCiento"⟩,
  ⟨Trabajo.art271, [.hecho "sancionAdministrativa"], .afirma, "noEximeDelCumplimientoDeObligaciones"⟩,
  ⟨Trabajo.art271Bis, [.hecho "actuacionDeInspeccionPrevencionOVerificacion", .maximo "diasHabilesDeDuracionGeneral" 30], .afirma, "plazoGeneralDeLasActuaciones"⟩,
  ⟨Trabajo.art272, [.hecho "patronoQueNoCumplePagoOrdenadoEnResolucionFirme", .intervalo "salariosMinimosDeMulta" 6 18], .afirma, "multaPorIncumplirElPagoDeSalariosEIndemnizaciones"⟩,
  ⟨Trabajo.art272, [.hecho "violacionDeDisposicionProhibitiva", .intervalo "salariosMinimosDeMulta" 3 14], .afirma, "multaPorViolarUnaProhibicion"⟩,
  ⟨Trabajo.art272, [.hecho "violacionPreceptivaSobreSalariosJornadasODescansos", .intervalo "salariosMinimosDeMulta" 3 12], .afirma, "multaPorViolarNormasDeSalariosJornadasODescansos"⟩,
  ⟨Trabajo.art272, [.hecho "violacionPreceptivaSobreHigieneYSeguridad", .intervalo "salariosMinimosDeMulta" 6 14], .afirma, "multaPorViolarNormasDeHigieneYSeguridad"⟩,
  ⟨Trabajo.art275, [.hecho "asuntoDeAutoridadesDeTrabajo"], .afirma, "competenciaExclusivaDeLasAutoridadesQueElCodigoCrea"⟩,
  ⟨Trabajo.art287, [.hecho "organizacionDeTribunalesDeTrabajo"], .afirma, "seAplicaSupletoriamenteLaLeyDelOrganismoJudicial"⟩,
  ⟨Trabajo.art289, [.hecho "juezDeTrabajo"], .requiere, "abogadoDeLosTribunalesDeLaRepublica"⟩,
  ⟨Trabajo.art300, [.hecho "salasDeApelacionesDeTrabajo"], .afirma, "corteSupremaDeterminaSuNumeroYJurisdiccion"⟩,
  ⟨Trabajo.art302, [.hecho "magistradoDeSalaDeTrabajo"], .afirma, "duraCuatroAnosEnElCargo"⟩,
  ⟨Trabajo.art304, [.hecho "deliberacionesDeLaSalaDeTrabajo"], .afirma, "secretasAsiComoLasVotaciones"⟩,
  ⟨Trabajo.art306, [.hecho "personalDeTribunalesDeTrabajo"], .afirma, "nombradoConformeALeyDelOrganismoJudicial"⟩,
  ⟨Trabajo.art311, [.hecho "conflictoDeJurisdiccionOCompetenciaResuelto"], .obliga, "remitirLasActuacionesAlJuezCompetenteALaMayorBrevedad"⟩,
  ⟨Trabajo.art326Bis, [.hecho "expedientesDeTrabajo"], .afirma, "seFormanPorDuplicado"⟩,
  ⟨Trabajo.art361, [.hecho "pruebaEnJuicioDeTrabajo", .negativo "documentosPublicosConfesionJudicialOHechosComprobadosPorElJuez"], .afirma, "seApreciaEnConciencia"⟩,
  ⟨Trabajo.art369, [.hecho "recurrenteQuePideRecibirPruebaDenegada", .maximo "horasDeSolicitud" 48], .permite, "tribunalSenalarAudienciaParaRecibirla"⟩,
  ⟨Trabajo.art409, [.hecho "personaJuridicaEmplazadaComoPatrono"], .permite, "comparecerPorDirectoresGerentesOEmpleadosSuperioresConPoderSuficiente"⟩,
  ⟨Trabajo.art409, [.hecho "trabajadoresEnTribunalDeConciliacionYArbitraje"], .permite, "comparecerPorCompanerosDeLabores"⟩,
  ⟨Trabajo.art413, [.hecho "actasDelTribunalDeConciliacionYArbitraje"], .requiere, "constarPorEscritoYFirmaDeMiembrosIntervinientesYSecretario"⟩
]

end Guatemala
