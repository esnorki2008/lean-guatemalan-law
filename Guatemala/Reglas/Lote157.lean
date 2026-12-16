import Guatemala.Textos.DesarrolloSocial

namespace Guatemala

/- Lote 157: Ley de Desarrollo Social (Decreto 42-2001), arts. 1–50 seleccionados: principios, política
   de desarrollo social y población, salud, educación, migración, presupuesto e informe anual. -/
def reglasLote157 : List Regla := [
  ⟨DesarrolloSocial.art1, [.hecho "leyDeDesarrolloSocial"], .afirma, "marcoJuridicoParaLaPoliticaDeDesarrolloSocialYPoblacion"⟩,
  ⟨DesarrolloSocial.art3, [.hecho "persona"], .derecho, "derechosYLibertadesDeLaConstitucionYLosTratadosInternacionales"⟩,
  ⟨DesarrolloSocial.art5, [.hecho "persona"], .derecho, "decidirLibreResponsableYConscientementeSobreSuParticipacionEnElDesarrollo"⟩,
  ⟨DesarrolloSocial.art6, [.hecho "familiaPorMatrimonioUnionDeHechoOMadresYPadresSolteros"], .afirma, "nucleoFamiliarConLosMismosDerechos"⟩,
  ⟨DesarrolloSocial.art7, [.hecho "accesoAlDesarrollo"], .afirma, "derechoInalienableDeLaPersona"⟩,
  ⟨DesarrolloSocial.art9, [.hecho "descentralizacionEconomicaYAdministrativa"], .afirma, "estrategiaParaAtenderLasDemandasSociales"⟩,
  ⟨DesarrolloSocial.art10, [.hecho "accionesGubernativasDeDesarrollo"], .afirma, "elEstadoPorElOrganismoEjecutivoEsResponsableDeSuPlanificacionYEjecucion"⟩,
  ⟨DesarrolloSocial.art12, [.hecho "programaPlanOEstrategiaGubernativa"], .obliga, "observarLaLeyDeDesarrolloSocialYPoblacion"⟩,
  ⟨DesarrolloSocial.art13, [.hecho "programaDeSaludEducacionEmpleoViviendaOAmbiente"], .obliga, "considerarElVolumenEstructuraYDinamicaDeLaPoblacion"⟩,
  ⟨DesarrolloSocial.art17, [.hecho "institutoNacionalDeEstadistica"], .obliga, "recolectarElaborarYPublicarEstadisticasDePoblacionDesagregadasPorSexo"⟩,
  ⟨DesarrolloSocial.art19, [.hecho "politicaDeDesarrolloSocialYPoblacion"], .afirma, "aprobadaPorElPresidenteEnConsejoDeMinistros"⟩,
  ⟨DesarrolloSocial.art21, [.hecho "segeplanConEconomiaEIne"], .obliga, "elaborarYMantenerActualizadoElMapaOficialDePobreza"⟩,
  ⟨DesarrolloSocial.art23, [.hecho "entidadDelSectorPublico"], .obliga, "producirInformacionEstadisticaDemograficaDesagregadaPorSexo"⟩,
  ⟨DesarrolloSocial.art24, [.hecho "persona"], .derecho, "proteccionIntegralDeLaSalud"⟩,
  ⟨DesarrolloSocial.art27, [.hecho "persona"], .derecho, "educacion"⟩,
  ⟨DesarrolloSocial.art28, [.hecho "ministerioDeEducacion"], .obliga, "promoverLaIncorporacionYPermanenciaEscolar"⟩,
  ⟨DesarrolloSocial.art31, [.hecho "educacionEnPoblacion"], .afirma, "formaParteDeLosPlanesYProgramasOficialesDeEstudio"⟩,
  ⟨DesarrolloSocial.art33, [.hecho "trabajadorMigrante"], .derecho, "remuneracionYPrestacionesLegales"⟩,
  ⟨DesarrolloSocial.art34, [.hecho "segeplan"], .obliga, "realizarEstudiosPermanentesSobreLasCorrientesMigratoriasInternas"⟩,
  ⟨DesarrolloSocial.art37, [.hecho "segeplan"], .obliga, "estudiarLaPoblacionEnZonasDeRiesgosNaturales"⟩,
  ⟨DesarrolloSocial.art39, [.hecho "secretariaDeComunicacionSocial"], .obliga, "difundirMensajesSobrePoblacionYDesarrollo"⟩,
  ⟨DesarrolloSocial.art42, [.hecho "ministerioDeFinanzasPublicas"], .obliga, "fijarAnualmenteUnaPartidaEspecificaParaLaPoliticaDeDesarrolloSocial"⟩,
  ⟨DesarrolloSocial.art43, [.hecho "segeplan"], .obliga, "gestionarCooperacionFinancieraNoReembolsable"⟩,
  ⟨DesarrolloSocial.art46, [.hecho "segeplan"], .obliga, "establecerUnaUnidadTecnicaDeApoyo"⟩,
  ⟨DesarrolloSocial.art47, [.hecho "informeAnualDeDesarrolloSocialYPoblacion"], .obliga, "segeplanPresentarloEnLaPrimeraQuincenaDeNoviembre"⟩,
  ⟨DesarrolloSocial.art47, [.hecho "informeAnualDeDesarrolloSocialYPoblacion"], .afirma, "caracterPublico"⟩,
  ⟨DesarrolloSocial.art48, [.hecho "vigenciaDeLaLey", .maximo "mesesParaConvocar" 1], .obliga, "segeplanConvocarALasOrganizaciones"⟩,
  ⟨DesarrolloSocial.art50, [.hecho "politicaNacionalDeDesarrolloSocial", .maximo "mesesDesdeLaPublicacion" 3], .obliga, "entrarEnVigencia"⟩
]

end Guatemala
