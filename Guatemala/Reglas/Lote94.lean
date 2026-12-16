import Guatemala.Textos.Salud

namespace Guatemala

/- Lote 94: Código de Salud (Decreto 90-97), arts. 1–86: derecho a la salud, sector salud,
   promoción y prevención, enfermedades transmisibles, ambiente y agua potable. -/
def reglasLote94 : List Regla := [
  ⟨Salud.art1, [.hecho "habitanteDeLaRepublica"], .derecho, "prevencionPromocionRecuperacionYRehabilitacionDeSuSaludSinDiscriminacion"⟩,
  ⟨Salud.art5, [.hecho "comunidad"], .derecho, "participarEnPlanificacionControlYFiscalizacionSocialDeLosServiciosDeSalud"⟩,
  ⟨Salud.art6, [.hecho "habitanteEnRelacionConSuSalud"], .derecho, "respetoADignidadIntimidadYSecretoProfesionalYAInformacionComprensible"⟩,
  ⟨Salud.art7, [.hecho "dudaEntreLeyesSanitariasYDeSeguridadSocial"], .afirma, "prevaleceLaNormaMasFavorableALaSalud"⟩,
  ⟨Salud.art12, [.hecho "consejoNacionalDeSalud"], .afirma, "organoAsesorDelSectorAdscritoAlMinisterioDeSalud"⟩,
  ⟨Salud.art15, [.hecho "consejoNacionalDeSalud"], .afirma, "presididoPorElMinistroDeSalud"⟩,
  ⟨Salud.art17, [.hecho "ministerioDeSalud"], .obliga, "ejercerLaRectoriaYFormularPoliticasNacionalesDeSalud"⟩,
  ⟨Salud.art18, [.hecho "ministerioDeSalud"], .obliga, "definirUnModeloDeAtencionIntegralEnSalud"⟩,
  ⟨Salud.art21, [.hecho "estado"], .obliga, "asignarRecursosParaServiciosDeSaludConPrioridadALaPoblacionDeMayorPostergacion"⟩,
  ⟨Salud.art24, [.hecho "ministerioDeSalud"], .permite, "celebrarConveniosYContratosConInstitucionesDelSector"⟩,
  ⟨Salud.art25, [.hecho "ministerioDeSaludYEntidadesDelSector"], .obliga, "priorizarElRecursoHumanoEnSalud"⟩,
  ⟨Salud.art33, [.hecho "relacionLaboralMinisterioDeSaludConSusTrabajadores"], .afirma, "seRigePorLaConstitucionYLaLeyDelServicioCivil"⟩,
  ⟨Salud.art34, [.hecho "ministerioDeSalud"], .obliga, "promoverPoliticasDeInvestigacionEnSalud"⟩,
  ⟨Salud.art39, [.hecho "programaDeEducacionParaGrupoEtnico"], .requiere, "realizarseEnSuPropioIdioma"⟩,
  ⟨Salud.art40, [.hecho "ministerioDeSaludYSector"], .obliga, "velarPorLaSaludMental"⟩,
  ⟨Salud.art41, [.hecho "estadoYMinisterioDeSalud"], .obliga, "promoverLaSaludDeLaMujerYLaNinez"⟩,
  ⟨Salud.art42, [.hecho "ministerioDeSaludConElIgss"], .obliga, "desarrollarProgramasParaLaAtencionIntegralDeLosAncianos"⟩,
  ⟨Salud.art44, [.hecho "estadoEIgssYMinisterioDeTrabajo"], .obliga, "desarrollarAccionesDeAmbientesLaboralesSaludables"⟩,
  ⟨Salud.art49, [.hecho "publicidadDeTabacoOBebidasAlcoholicas"], .requiere, "autorizacionDelMinisterioDeSalud"⟩,
  ⟨Salud.art51, [.hecho "localDeOficinasDelEstadoOCentroEducativoOUnidadDeTransporteColectivo"], .prohibe, "fumar"⟩,
  ⟨Salud.art55, [.hecho "enfermoPortadorDeEnfermedadTransmisible"], .derecho, "accesoADiagnosticoYAtencionConConfidencialidadEIntegridadPersonal"⟩,
  ⟨Salud.art56, [.hecho "enfermoPortadorDeEnfermedadTransmisibleOContacto"], .obliga, "acatarLasDisposicionesDelMinisterioDeSalud"⟩,
  ⟨Salud.art58, [.hecho "epidemiaORiesgoSocioambiental"], .obliga, "ministerioDeSaludEmitirNormasYProcedimientosDeProteccion"⟩,
  ⟨Salud.art61, [.hecho "enfermedadPrevenibleConVacunacion"], .obliga, "ministerioDeSaludApoyarLosProgramasDeInmunizaciones"⟩,
  ⟨Salud.art62, [.hecho "enfermedadDeTransmisionSexual"], .obliga, "ministerioDeSaludFormularEvaluarYSupervisarAccionesDeControl"⟩,
  ⟨Salud.art64, [.hecho "ministerioDeSaludConAgriculturaYMunicipalidades"], .obliga, "administrarProgramasDePrevencionDeLaRabiaYGarantizarVacunas"⟩,
  ⟨Salud.art66, [.hecho "ministerioDeSalud"], .obliga, "desarrollarProgramasDeEnriquecimientoDeAlimentosConNutrientes"⟩,
  ⟨Salud.art69, [.hecho "ministerioDeSaludYComisionNacionalDelMedioAmbiente"], .obliga, "establecerLimitesDeExposicionYDeCalidadAmbientalPermisibles"⟩,
  ⟨Salud.art70, [.hecho "ministerioDeSaludYComisionDelMedioAmbiente"], .obliga, "establecerSistemaDeVigilanciaDeLaCalidadAmbiental"⟩,
  ⟨Salud.art71, [.hecho "contaminantesQueExcedenLosLimitesDeExposicion"], .obliga, "divulgarALaPoblacionLosRiesgosParaLaSalud"⟩,
  ⟨Salud.art74, [.hecho "estudioDeEvaluacionDeImpactoAmbiental"], .requiere, "criteriosFijadosPorElMinisterioDeSaludYLaComisionDelMedioAmbiente"⟩,
  ⟨Salud.art75, [.hecho "produccionImportacionOVentaDeSustanciasPeligrosas"], .requiere, "cumplirLosCriteriosNormasYEstandaresFijados"⟩,
  ⟨Salud.art78, [.hecho "estadoYMinisterioDeSalud"], .obliga, "garantizarAccesoYCoberturaUniversalDeAguaPotable"⟩,
  ⟨Salud.art79, [.hecho "municipalidad"], .obliga, "abastecerDeAguaPotableALasComunidadesDeSuJurisdiccion"⟩,
  ⟨Salud.art80, [.hecho "estadoYMinisterioDeSalud"], .obliga, "protegerConservarYUsarRacionalmenteLasFuentesDeAgua"⟩,
  ⟨Salud.art83, [.hecho "empresaAgroindustrialODeCualquierOtraIndole"], .obliga, "garantizarAguaParaConsumoHumanoASusTrabajadores"⟩,
  ⟨Salud.art86, [.hecho "ministerioDeSalud"], .obliga, "establecerNormasDeConstruccionYMantenimientoDeServiciosDeAguaPotableYVigilarSuCalidad"⟩
]

end Guatemala
