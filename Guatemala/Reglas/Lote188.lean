import Guatemala.Textos.Educacion

namespace Guatemala

/- Lote 188: Ley de Educación Nacional (Decreto Legislativo 12-91), artículos restantes con reglas
   explícitas: sistema educativo, Ministerio, comunidad educativa, centros educativos, obligaciones
   y modalidades educativas. -/
def reglasLote188 : List Regla := [
  ⟨Educacion.art4, [.hecho "sistemaEducativoNacional"], .afirma, "participativoRegionalizadoDescentralizadoYDesconcentrado"⟩,
  ⟨Educacion.art8, [.hecho "ministerioDeEducacion"], .afirma, "responsableDeCoordinarYEjecutarLasPoliticasEducativas"⟩,
  ⟨Educacion.art10, [.hecho "despachoMinisterial"], .afirma, "ministroEsLaMaximaAutoridadDelRamo"⟩,
  ⟨Educacion.art18, [.hecho "educandosPadresEducadoresYOrganizacionesEducativas"], .afirma, "integranLaComunidadEducativa"⟩,
  ⟨Educacion.art19, [.hecho "establecimientoPublicoPrivadoOPorCooperativaDeEducacionEscolar"], .afirma, "centroEducativo"⟩,
  ⟨Educacion.art21, [.hecho "establecimientoAdministradoYFinanciadoPorElEstado"], .afirma, "centroEducativoPublico"⟩,
  ⟨Educacion.art23, [.hecho "establecimientoDeIniciativaPrivadaConServiciosEducativos"], .afirma, "centroEducativoPrivado"⟩,
  ⟨Educacion.art25, [.hecho "establecimientoEducativoNoLucrativoDeJurisdiccionDepartamentalOMunicipal"], .afirma, "centroEducativoPorCooperativa"⟩,
  ⟨Educacion.art26, [.hecho "centroEducativoPorCooperativa"], .afirma, "financiadoPorLaMunicipalidadLosPadresYElMinisterioDeEducacion"⟩,
  ⟨Educacion.art33, [.hecho "estado"], .obliga, "garantizarLaLibertadDeEnsenanzaYCriterioDocente"⟩,
  ⟨Educacion.art33, [.hecho "estado"], .obliga, "propiciarEducacionGratuitaYObligatoriaDentroDeLosLimitesDeEdad"⟩,
  ⟨Educacion.art33, [.hecho "estado"], .obliga, "darPrioridadALaEducacionEnLaAsignacionDelPresupuesto"⟩,
  ⟨Educacion.art35, [.hecho "padreDeFamilia"], .obliga, "enviarASusHijosALosCentrosEducativos"⟩,
  ⟨Educacion.art35, [.hecho "padreDeFamilia"], .obliga, "brindarApoyoMoralYMaterialParaElProcesoEducativo"⟩,
  ⟨Educacion.art43, [.hecho "educacionDesdeLaConcepcionHastaLosCuatroAnos", .maximo "anosDeEdad" 4], .afirma, "educacionInicial"⟩,
  ⟨Educacion.art47, [.hecho "programasParaDeficienciaDeLenguajeIntelectualFisicoOSensorial"], .afirma, "educacionEspecial"⟩,
  ⟨Educacion.art47, [.hecho "programasParaCapacidadSuperiorALaNormal"], .afirma, "educacionEspecial"⟩,
  ⟨Educacion.art56, [.hecho "educacionEnLugaresConDiversosGruposEtnicosYLinguisticos"], .afirma, "educacionBilingue"⟩,
  ⟨Educacion.art58, [.hecho "zonaDePoblacionIndigena"], .afirma, "educacionEnLenguaVernaculaPreeminenteEnTodosLosNiveles"⟩,
  ⟨Educacion.art61, [.hecho "educacionFisica"], .derecho, "derechoFundamentalYObligatoriaEnTodosLosNiveles"⟩,
  ⟨Educacion.art62, [.hecho "personaQueNoCursoONoConcluyoLaPrimaria"], .derecho, "educacionAceleradaParaAdultos"⟩,
  ⟨Educacion.art64, [.hecho "personaQueNoCursoElNivelMedioPorRazonesSocioeconomicas"], .derecho, "educacionPorMadurez"⟩,
  ⟨Educacion.art66, [.hecho "ministerioDeEducacion"], .obliga, "garantizarLaCalidadEnCentrosPublicosPrivadosYPorCooperativa"⟩
]

end Guatemala
