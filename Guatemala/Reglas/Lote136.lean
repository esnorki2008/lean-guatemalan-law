import Guatemala.Textos.Educacion

namespace Guatemala

/- Lote 136: Ley de Educación Nacional (Decreto 12-91), arts. 1–106 seleccionados: sistema educativo,
   centros educativos, obligaciones y derechos de la comunidad educativa, becas y textos. -/
def reglasLote136 : List Regla := [
  ⟨Educacion.art1, [.hecho "educacionEnGuatemala"], .afirma, "derechoInherenteALaPersonaYObligacionDelEstado"⟩,
  ⟨Educacion.art8, [.hecho "ministerioDeEducacion"], .afirma, "responsableDeCoordinarYEjecutarLasPoliticasEducativas"⟩,
  ⟨Educacion.art10, [.hecho "despachoMinisterial"], .afirma, "ministroEsLaMaximaAutoridadDelRamo"⟩,
  ⟨Educacion.art18, [.hecho "comunidadEducativa"], .afirma, "integradaPorEducandosPadresEducadoresYOrganizacionesEducativas"⟩,
  ⟨Educacion.art19, [.hecho "centrosEducativos"], .afirma, "establecimientosPublicosPrivadosOPorCooperativas"⟩,
  ⟨Educacion.art21, [.hecho "centroEducativoPublico"], .afirma, "administradoYFinanciadoPorElEstadoSinDiscriminacion"⟩,
  ⟨Educacion.art24, [.hecho "centroEducativoPrivado"], .requiere, "autorizacionPreviaDelMinisterioDeEducacion"⟩,
  ⟨Educacion.art24, [.hecho "centroPrivadoConPlanesDistintosALosOficiales", .negativo "proyectoAprobadoPorElMinisterio"], .prohibe, "funcionar"⟩,
  ⟨Educacion.art25, [.hecho "centroEducativoPorCooperativa"], .afirma, "establecimientoNoLucrativoDeJurisdiccionDepartamentalOMunicipal"⟩,
  ⟨Educacion.art26, [.hecho "centroEducativoPorCooperativa"], .afirma, "financiadoPorMunicipalidadPadresDeFamiliaYMinisterio"⟩,
  ⟨Educacion.art29, [.hecho "subsistemaDeEducacionEscolar"], .afirma, "nivelesInicialPreprimariaPrimariaYMedia"⟩,
  ⟨Educacion.art32, [.hecho "educacionDesescolarizada"], .afirma, "ministerioPromueveAlternanciaEnsenanzaLibreYEducacionADistancia"⟩,
  ⟨Educacion.art35, [.hecho "padresDeFamilia"], .obliga, "enviarASusHijosALosCentrosEducativos"⟩,
  ⟨Educacion.art39, [.hecho "educando"], .derecho, "organizarseEnAsociacionesEstudiantilesSinRepresalias"⟩,
  ⟨Educacion.art39, [.hecho "educando"], .derecho, "serEvaluadoConObjetividadYJusticia"⟩,
  ⟨Educacion.art49, [.hecho "ministerioDeEducacion"], .obliga, "crearProgramasParaPrevenirAtenderEIntegrarCasosEspeciales"⟩,
  ⟨Educacion.art51, [.hecho "personaConDiscapacidad"], .derecho, "centrosYProgramasDeOrientacionYCapacitacionOcupacional"⟩,
  ⟨Educacion.art58, [.hecho "poblacionIndigena"], .afirma, "preeminenciaDeLaEducacionEnLenguasVernaculas"⟩,
  ⟨Educacion.art66, [.hecho "centrosEducativosPublicosPrivadosYPorCooperativas"], .obliga, "ministerioGarantizarLaCalidadDeLaEducacion"⟩,
  ⟨Educacion.art69, [.hecho "evaluacionEducativa"], .requiere, "procesoSistematicoYPermanente"⟩,
  ⟨Educacion.art75, [.hecho "estudiosRealizadosEnCentrosDelSistema"], .afirma, "validezAcreditadaPorCertificadosAvaladosPorElMinisterio"⟩,
  ⟨Educacion.art80, [.hecho "importacionDeUtilesEscolaresDelMinisterio"], .exime, "todoTipoDeImpuestos"⟩,
  ⟨Educacion.art81, [.hecho "ministerioDeEducacion"], .obliga, "producirDistribuirYEvaluarTextosBasicosDePreprimariaPrimariaYMedia"⟩,
  ⟨Educacion.art84, [.hecho "textoUnicoANivelNacional"], .prohibe, "estadoAutorizarlo"⟩,
  ⟨Educacion.art85, [.hecho "educandoGuatemaltecoPorVocacionRendimientoOFaltaDeMedios"], .derecho, "beca"⟩,
  ⟨Educacion.art88, [.hecho "personasBecadas"], .derecho, "utilizacionEnElServicioDeInstitucionesPublicasEnSuAreaDeEspecializacion"⟩,
  ⟨Educacion.art92, [.hecho "centrosEducativosDelPais"], .obliga, "programaPermanenteDeFormacionCulturalMoralYCivica"⟩,
  ⟨Educacion.art93, [.hecho "leyDeEducacionNacionalYSuReglamento"], .obliga, "traducirlaYDifundirlaEnCuatroIdiomasIndigenasMayoritarios"⟩,
  ⟨Educacion.art96, [.hecho "autoridadesMunicipalesYLocales"], .obliga, "colaborarConElMinisterioDeEducacion"⟩,
  ⟨Educacion.art100, [.hecho "comunidadesEducativas"], .prohibe, "intervencionPoliticoPartidistaMilitarOdeOtraIndole"⟩,
  ⟨Educacion.art103, [.hecho "ensenanzaReligiosaEnEstablecimientosOficiales"], .afirma, "optativaYSinDiscriminacion"⟩,
  ⟨Educacion.art105, [.hecho "reglamentoDeLaLey", .maximo "diasParaElaborarloTrasLaPromulgacion" 60], .obliga, "ministerioDeEducacionElaborarloYAprobarlo"⟩
]

end Guatemala
