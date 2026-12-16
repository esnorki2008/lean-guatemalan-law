import Guatemala.Textos.PescaAcuicultura

namespace Guatemala

/- Lote 148: Ley General de Pesca y Acuicultura (Decreto 80-2002), arts. 1–94 seleccionados:
   dominio, tipos de pesca, concesiones y licencias, registros y vigilancia. -/
def reglasLote148 : List Regla := [
  ⟨PescaAcuicultura.art4, [.hecho "recursoHidrobiologicoSilvestreEnAguasNacionales"], .afirma, "bienNacionalDelDominioPublico"⟩,
  ⟨PescaAcuicultura.art7, [.hecho "conservacionYExplotacionDeRecursosHidrobiologicos"], .obliga, "aplicarElCriterioDePrecaucion"⟩,
  ⟨PescaAcuicultura.art10, [.hecho "autoridadCompetente"], .afirma, "administraLosRecursosPesquerosYAplicaLaLey"⟩,
  ⟨PescaAcuicultura.art12, [.hecho "maga"], .afirma, "enteRectorDeLaPoliticaNormativaYPlanificacionDeLaPescaYLaAcuicultura"⟩,
  ⟨PescaAcuicultura.art16, [.hecho "pescaSegunElMedio"], .afirma, "maritimaOContinental"⟩,
  ⟨PescaAcuicultura.art17, [.hecho "pescaSegunSuProposito"], .afirma, "comercialDeportivaCientificaODeSubsistencia"⟩,
  ⟨PescaAcuicultura.art18, [.hecho "pescaComercial"], .afirma, "artesanalPequenaMedianaGranEscalaOTunidos"⟩,
  ⟨PescaAcuicultura.art20, [.hecho "pescaComercialArtesanalOPequenaEscala"], .afirma, "reservadaExclusivamenteParaGuatemaltecos"⟩,
  ⟨PescaAcuicultura.art21, [.hecho "pescaComercialMedianaGranEscalaOTunidos"], .permite, "ejercerlaPersonasGuatemaltecasOExtranjeras"⟩,
  ⟨PescaAcuicultura.art23, [.hecho "pescaComercialDeTunidos", .minimo "millasNauticasDeLaZonaEconomicaExclusiva" 100], .permite, "autorizarla"⟩,
  ⟨PescaAcuicultura.art24, [.hecho "requisitosDeArtesYAparejosDePesca"], .afirma, "lasFijaUnicamenteLaAutoridadCompetente"⟩,
  ⟨PescaAcuicultura.art27, [.hecho "pescaDeportiva"], .permite, "ejercerlaPersonasNacionalesOExtranjeras"⟩,
  ⟨PescaAcuicultura.art30, [.hecho "pescaCientifica"], .afirma, "elEstadoSeReservaElDerechoDeRealizarla"⟩,
  ⟨PescaAcuicultura.art34, [.hecho "pescaDeSubsistencia"], .afirma, "soloPorGuatemaltecosYSinPagoPorDerechoDeAcceso"⟩,
  ⟨PescaAcuicultura.art35, [.hecho "armadorDeEmbarcacionPesquera"], .obliga, "cumplirLaLeyYLasDisposicionesDeNavegacion"⟩,
  ⟨PescaAcuicultura.art36, [.hecho "embarcacionesPesquerasDeBanderaNacional"], .afirma, "flotaPesqueraRegulada"⟩,
  ⟨PescaAcuicultura.art37, [.hecho "artesYAparejosDePesca"], .afirma, "caracteristicasEspecificadasPorLaAutoridadCompetenteEnElReglamento"⟩,
  ⟨PescaAcuicultura.art42, [.hecho "desarrolloDeLaAcuicultura"], .requiere, "estudioDeImpactoAmbiental"⟩,
  ⟨PescaAcuicultura.art43, [.hecho "acuicultura"], .obliga, "elEstadoPromoverlaYFomentarla"⟩,
  ⟨PescaAcuicultura.art44, [.hecho "cultivoDeEspeciesHidrobiologicasDeCicloCompleto"], .requiere, "concesionPorLicenciaControlEstadisticoYSupervision"⟩,
  ⟨PescaAcuicultura.art49, [.hecho "concesionDePescaYAcuicultura"], .afirma, "unicaAutoridadElMagaConDictamenTecnico"⟩,
  ⟨PescaAcuicultura.art52, [.hecho "pescaArtesanalOComercialDePequenaEscala"], .requiere, "permisoOLicencia"⟩,
  ⟨PescaAcuicultura.art53, [.hecho "concesionOtorgadaPorLicenciaOPermiso"], .afirma, "seIntegraEnUnaFichaTecnica"⟩,
  ⟨PescaAcuicultura.art57, [.hecho "esfuerzoDePescaTotalYCapacidadDeSoporte"], .afirma, "lasDeterminaLaAutoridadCompetenteConBaseCientifica"⟩,
  ⟨PescaAcuicultura.art62, [.hecho "licenciaDePescaMedianaOGranEscala", .intervalo "anosDeVigencia" 10 10], .afirma, "vigenciaDeDiezAnos"⟩,
  ⟨PescaAcuicultura.art62, [.hecho "licenciaDePescaDeTunidos", .intervalo "anosDeVigencia" 10 10], .afirma, "vigenciaDeDiezAnos"⟩,
  ⟨PescaAcuicultura.art62, [.hecho "licenciaDePescaDeportiva", .intervalo "anosDeVigencia" 10 10], .afirma, "vigenciaDeDiezAnos"⟩,
  ⟨PescaAcuicultura.art62, [.hecho "licenciaDeAcuiculturaComercial", .intervalo "anosDeVigencia" 10 10], .afirma, "vigenciaDeDiezAnos"⟩,
  ⟨PescaAcuicultura.art66, [.hecho "prorrogaDeLicencia"], .afirma, "porUnPeriodoIgualAlDeLaLicenciaOtorgada"⟩,
  ⟨PescaAcuicultura.art70, [.hecho "prorrogaDelPermisoDePescaArtesanalOPequenaEscala"], .afirma, "porUnPeriodoIgualAlDelPermisoOtorgado"⟩,
  ⟨PescaAcuicultura.art72, [.hecho "pescaCientificaEInvestigacionEnAcuicultura"], .afirma, "reservadasAlEstadoConConcesionesPorPermiso"⟩,
  ⟨PescaAcuicultura.art73, [.hecho "embarcacionExtranjeraDePescaDeportiva"], .permite, "ejercerPescaDeportivaConPermisoDePlazoFijo"⟩,
  ⟨PescaAcuicultura.art77, [.hecho "recaudacionesDePescaYAcuicultura"], .afirma, "setentaYCincoPorCientoAFondosPrivativosYVeinticincoPorCientoAMunicipalidadesRiberenas"⟩,
  ⟨PescaAcuicultura.art78, [.hecho "mejorEvidenciaTecnicaOCriterioDePrecaucion"], .permite, "establecerVedasParaLaPesca"⟩,
  ⟨PescaAcuicultura.art83, [.hecho "productoPerecederoDecomisadoConResolucionJudicial"], .obliga, "rematarloDeInmediatoEnPublicaSubasta"⟩,
  ⟨PescaAcuicultura.art84, [.hecho "autoridadCompetente"], .obliga, "llevarElRegistroNacionalDePescaYAcuicultura"⟩,
  ⟨PescaAcuicultura.art85, [.hecho "autoridadCompetente"], .obliga, "organizarElSistemaEstadisticoPesqueroYAcuicola"⟩,
  ⟨PescaAcuicultura.art86, [.hecho "fichaTecnicaDeLaConcesion"], .afirma, "documentoSuficienteQueAcreditaLosDerechosDeLaConcesion"⟩,
  ⟨PescaAcuicultura.art88, [.hecho "embarcacionPesquera"], .requiere, "matriculaYRegistro"⟩,
  ⟨PescaAcuicultura.art91, [.hecho "reglamentoDeLaLey", .maximo "diasDesdeLaPromulgacion" 120], .obliga, "magaReglamentarLaLey"⟩,
  ⟨PescaAcuicultura.art92, [.hecho "licenciaAnteriorALaLey"], .obliga, "ajustarseALasNuevasDisposicionesAlMomentoDeLaProrroga"⟩
]

end Guatemala
