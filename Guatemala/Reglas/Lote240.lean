import Guatemala.Catalogo

namespace Guatemala

/- Lote 240. Violencia intrafamiliar, desarrollo social y seguridad alimentaria.
   Los objetivos y componentes de definiciones son afirmaciones parciales.
   Las enumeraciones se modelan por inciso sin excluir otros supuestos. -/
def reglasLote240 : List Regla := [
  ⟨ViolenciaIntrafamiliar.art1, [.hecho "accionUOmisionCausaDanoFisicoAPersonaDelGrupoFamiliar", .hecho "autorConyugeOExconyugeDeLaVictima"], .afirma, "violenciaIntrafamiliar"⟩,
  ⟨ViolenciaIntrafamiliar.art2, [.hecho "violenciaIntrafamiliar", .hecho "hechoConstitutivoDeDelitoOFalta"], .afirma, "proteccionIndependienteDeSancionesPenales"⟩,
  ⟨ViolenciaIntrafamiliar.art11, [.hecho "materiaDeViolenciaIntrafamiliar", .negativo "previstoEnDecreto97_96"], .afirma, "supletoriedadDeLosDosCodigosCivilesLosDosPenalesLeyDeTribunalesDeFamiliaYLOJ"⟩,
  ⟨ViolenciaIntrafamiliar.art12, [.hecho "formacionJudicialEnViolenciaIntrafamiliar"], .obliga, "estadoCrearInstanciaDeCoordinacionDeCapacitacionesViaPDH"⟩,
  ⟨ViolenciaIntrafamiliar.art13, [.hecho "politicaPublicaDeViolenciaIntrafamiliar", .negativo "enteRectorCreado"], .afirma, "procuraduriaGeneralComoEnteAsesor"⟩,
  ⟨DesarrolloSocial.art2, [.hecho "desarrolloNacionalYSocial"], .obliga, "generarBeneficiosParaGeneracionesPresentesYFuturas"⟩,
  ⟨DesarrolloSocial.art11, [.hecho "desarrolloSocialEconomicoYCulturalDeLaNacion"], .requiere, "considerarTendenciasYCaracteristicasPoblacionales"⟩,
  ⟨DesarrolloSocial.art16, [.hecho "poblacionIndigena"], .afirma, "sectorDeEspecialAtencionEnPoliticaDeDesarrolloSocial"⟩,
  ⟨DesarrolloSocial.art18, [.hecho "actualizacionDeInformacionPoblacionalYCondicionesDeVida"], .obliga, "ineCoordinarEncuestasCensosYOtrosEstudiosConEntidadesCompetentes"⟩,
  ⟨DesarrolloSocial.art25, [.hecho "conceptoDeSaludReproductivaDelDecreto42_2001"], .afirma, "incluyeLibertadResponsableDeProcrearONo"⟩,
  ⟨DesarrolloSocial.art30, [.hecho "educacionEnPoblacion"], .afirma, "objetivoMejorarCalidadYExpectativasDeVidaPersonalFamiliarYSocial"⟩,
  ⟨DesarrolloSocial.art36, [.hecho "migracionYTrasmigracionInternacional"], .obliga, "estadoPromoverEstudiosYDiagnosticos"⟩,
  ⟨SeguridadAlimentaria.art1, [.hecho "personaEnElMarcoDeLaPoliticaNacionalDeSAN"], .derecho, "accesoOportunoYPermanenteAAlimentacionAdecuadaConPertinenciaCultural"⟩,
  ⟨SeguridadAlimentaria.art4, [.hecho "politicaNacionalDeSeguridadAlimentariaYNutricional"], .afirma, "establecePrincipiosEjesYLineamientosDeOrientacionInstitucional"⟩,
  ⟨SeguridadAlimentaria.art7, [.hecho "sinasan"], .afirma, "objetivoEstablecerYMantenerMarcoInstitucionalDeOrganizacionYCoordinacion"⟩,
  ⟨SeguridadAlimentaria.art15, [.hecho "conasan"], .obliga, "vigilarCumplimientoDeObjetivosAcuerdosYCompromisosDelSinasan"⟩,
  ⟨SeguridadAlimentaria.art21, [.hecho "sesan", .hecho "necesidadesDeSusAreasDeTrabajo"], .permite, "desarrollarEstructuraAdministrativaYOperativaNecesaria"⟩,
  ⟨SeguridadAlimentaria.art21, [.hecho "estructuraAdministrativaYOperativaDeSesan"], .requiere, "inclusionEnReglamentoDeLaLey"⟩,
  ⟨SeguridadAlimentaria.art25, [.hecho "instanciaDeConsultaYParticipacionSocial", .hecho "requerimientoDeSesan"], .obliga, "brindarAportesTecnicosEIdentificarEInstrumentarAccionesSAN"⟩,
  ⟨SeguridadAlimentaria.art26, [.hecho "instanciaDeConsultaYParticipacionSocial"], .obliga, "asesorarAlConasanViaSesanEnSectoresRepresentados"⟩,
  ⟨SeguridadAlimentaria.art29, [.hecho "agriculturaEconomiaTrabajoYComunicacionesEnCoordinacionInterinstitucional"], .obliga, "impulsarAccesoFisicoEconomicoYSocialEstableALosAlimentos"⟩,
  ⟨SeguridadAlimentaria.art30, [.hecho "saludEducacionYEconomiaEnCoordinacionInterinstitucional"], .obliga, "impulsarCapacidadDeSeleccionConservacionPreparacionYConsumoDeAlimentos"⟩,
  ⟨SeguridadAlimentaria.art36, [.hecho "sinasan"], .permite, "adjudicarResponsabilidadesEspecificasASusIntegrantes"⟩
]

end Guatemala
