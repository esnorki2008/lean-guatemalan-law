import Guatemala.Textos.Educacion

namespace Guatemala

/- Lote 213: Ley de Educación Nacional (Decreto Legislativo 12-91), artículos restantes con
   reglas explícitas: estructura del sistema, derechos y obligaciones, equiparación de
   estudios, becas y calendario escolar. -/
def reglasLote213 : List Regla := [
  ⟨Educacion.art36, [.hecho "educadorQueParticipaEnElProcesoEducativo"], .obliga, "cumplirConLosCalendariosYHorariosDeTrabajoDocente"⟩,
  ⟨Educacion.art36, [.hecho "educadorQueParticipaEnElProcesoEducativo"], .obliga, "planificarPeriodicamenteSuTrabajo"⟩,
  ⟨Educacion.art36, [.hecho "educadorQueParticipaEnElProcesoEducativo"], .obliga, "promoverElConocimientoDeLaConstitucionYDeLosDerechosHumanos"⟩,
  ⟨Educacion.art38, [.hecho "ausenciaDelDirectorDelEstablecimiento"], .obliga, "subdirectorAsumirLasObligacionesDelDirector"⟩,
  ⟨Educacion.art40, [.hecho "padreDeFamilia"], .derecho, "optarPorLaEducacionQueConsiderenMasConvenienteParaSusHijos"⟩,
  ⟨Educacion.art40, [.hecho "padreDeFamilia"], .derecho, "serInformadoPeriodicamenteDelAvanceEducativoDeSusHijos"⟩,
  ⟨Educacion.art41, [.hecho "educador"], .derecho, "ejercerLaLibertadDeEnsenanzaYCriterioDocente"⟩,
  ⟨Educacion.art41, [.hecho "educador"], .derecho, "organizarseEnAsociacionesSindicatosOCooperativas"⟩,
  ⟨Educacion.art41, [.hecho "educador"], .derecho, "gozarDeInamovilidadEnSuCargo"⟩,
  ⟨Educacion.art41, [.hecho "educadorInconformeConSuEvaluacion"], .derecho, "apelarAnteLasAutoridadesCompetentes"⟩,
  ⟨Educacion.art71, [.hecho "evaluacionDelRendimientoEscolar"], .requiere, "realizarseEnPeriodosYSistemasObligatoriosYPermanentes"⟩,
  ⟨Educacion.art76, [.hecho "estudiosRealizadosEnEducacionEscolarOExtraescolar"], .afirma, "equiparables"⟩,
  ⟨Educacion.art76, [.hecho "estudiosPrimariosOMediosRealizadosEnElExtranjero", .hecho "legalizacionConformeAlReglamento"], .afirma, "validos"⟩,
  ⟨Educacion.art77, [.hecho "estudiosEnNivelesYModalidadesDeCompetenciaDelMinisterio"], .afirma, "direccionesRegionalesExtiendenDiplomasYTitulos"⟩,
  ⟨Educacion.art78, [.hecho "educandosEnNivelesObligatorios"], .obliga, "ministerioCrearProgramasDeApoyoEnSaludNutricionYRecreacion"⟩,
  ⟨Educacion.art86, [.hecho "becarioConEstudiosEnElExtranjero"], .obliga, "servirEnInstitucionesPublicasPorElDobleDelTiempoDeLaBeca"⟩,
  ⟨Educacion.art97, [.hecho "direccionRegionalDeEducacion"], .obliga, "proponerCalendarioYHorarioEscolarSegunCondicionesDeLaRegion"⟩,
  ⟨Educacion.art106, [.hecho "reglamentoVigenteQueNoSeOponeALaLey", .negativo "reglamentoNuevoQueLoDeroga"], .afirma, "continuaAplicandose"⟩
]

end Guatemala
