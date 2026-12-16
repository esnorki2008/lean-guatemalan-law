import Guatemala.Textos.SeguridadAlimentaria

namespace Guatemala

/- Lote 164: Ley del Sistema Nacional de Seguridad Alimentaria y Nutricional (Decreto 32-2005),
   arts. 2–43 seleccionados: SINASAN, CONASAN, SESAN, responsabilidades sectoriales y presupuesto. -/
def reglasLote164 : List Regla := [
  ⟨SeguridadAlimentaria.art2, [.hecho "discriminacionEnElAccesoAAlimentos"], .prohibe, "discriminarPorRazaEtniaSexoIdiomaReligionOPosicion"⟩,
  ⟨SeguridadAlimentaria.art3, [.hecho "seguridadAlimentariaYNutricional"], .afirma, "politicaDeEstadoConEnfoqueIntegral"⟩,
  ⟨SeguridadAlimentaria.art6, [.hecho "sistemaNacionalDeSeguridadAlimentaria"], .afirma, "creadoYIntegradoPorGobiernoYSociedad"⟩,
  ⟨SeguridadAlimentaria.art8, [.hecho "sinasan"], .afirma, "tresNivelesDireccionCoordinacionYEjecucion"⟩,
  ⟨SeguridadAlimentaria.art10, [.hecho "delegadoDeInstitucionDelSistema"], .requiere, "delegacionDeAutoridadInstitucional"⟩,
  ⟨SeguridadAlimentaria.art12, [.hecho "conasan"], .afirma, "enteRectorDelSinasan"⟩,
  ⟨SeguridadAlimentaria.art13, [.hecho "consejoNacionalDeSeguridadAlimentaria"], .afirma, "presididoPorElVicepresidenteDeLaRepublica"⟩,
  ⟨SeguridadAlimentaria.art14, [.hecho "integranteDelConasan"], .obliga, "impulsarEnSuInstitucionElCumplimientoDeLaPoliticaSan"⟩,
  ⟨SeguridadAlimentaria.art16, [.hecho "conasan", .maximo "mesesEntreReunionesOrdinarias" 3], .obliga, "reunirseObligatoriamenteEnFormaTrimestral"⟩,
  ⟨SeguridadAlimentaria.art17, [.hecho "planCoyunturalContraDesnutricionYHambre"], .requiere, "resolucionDelCongresoParaReorientarRecursos"⟩,
  ⟨SeguridadAlimentaria.art17, [.hecho "planCoyunturalContraDesnutricionYHambre"], .afirma, "sinDeclararEstadoDeEmergencia"⟩,
  ⟨SeguridadAlimentaria.art18, [.hecho "institucionGubernamentalMiembroDelConasan"], .obliga, "incluirLineasDeAccionSanEnSuPlanOperativoAnual"⟩,
  ⟨SeguridadAlimentaria.art19, [.hecho "secretariaDeSeguridadAlimentaria"], .afirma, "creadaEnLaPresidenciaDeLaRepublica"⟩,
  ⟨SeguridadAlimentaria.art20, [.hecho "sesan"], .afirma, "enteCoordinadorDelSinasan"⟩,
  ⟨SeguridadAlimentaria.art23, [.hecho "secretarioDeSeguridadAlimentaria"], .obliga, "actuarComoSecretarioDelConasan"⟩,
  ⟨SeguridadAlimentaria.art24, [.hecho "secretarioDeSeguridadAlimentaria"], .requiere, "mismosRequisitosYJerarquiaQueUnMinistro"⟩,
  ⟨SeguridadAlimentaria.art28, [.hecho "ministerioDeAgricultura"], .obliga, "impulsarLaDisponibilidadDeAlimentos"⟩,
  ⟨SeguridadAlimentaria.art31, [.hecho "ministerioDeSaludPublica"], .obliga, "impulsarLaUtilizacionBiologicaDeLosAlimentos"⟩,
  ⟨SeguridadAlimentaria.art32, [.hecho "ministerioDeSaludPublica"], .obliga, "fortalecerElTratamientoDeLaDesnutricion"⟩,
  ⟨SeguridadAlimentaria.art33, [.hecho "sesan"], .obliga, "operarElSistemaDeInformacionYVigilanciaSan"⟩,
  ⟨SeguridadAlimentaria.art34, [.hecho "consejosDeDesarrolloUrbanoYRural"], .obliga, "conformarComisionesEspecificasDeSan"⟩,
  ⟨SeguridadAlimentaria.art35, [.hecho "leyDeSeguridadAlimentaria"], .afirma, "observanciaGeneralEnElTerritorioNacional"⟩,
  ⟨SeguridadAlimentaria.art37, [.hecho "institucionDelConasan"], .obliga, "asignarRecursosDeSuPresupuestoOrdinarioParaProgramasSan"⟩,
  ⟨SeguridadAlimentaria.art38, [.hecho "presupuestoGeneralDelEstado"], .obliga, "incluirMedioPuntoPorcentualParaProgramasDeSanDeLaPoblacionEnPobreza"⟩,
  ⟨SeguridadAlimentaria.art39, [.hecho "conasan"], .obliga, "solicitarAnualmenteLaEstimacionDeRecursosDelIva"⟩,
  ⟨SeguridadAlimentaria.art42, [.hecho "proyectoDeReglamento", .maximo "diasCalendarioDesdeLaAprobacion" 90], .obliga, "conasanElaborarloPorLaSesan"⟩,
  ⟨SeguridadAlimentaria.art43, [.hecho "leyDeSeguridadAlimentaria"], .obliga, "organismoEjecutivoDivulgarlaPorTodosLosMedios"⟩
]

end Guatemala
