import Guatemala.Textos.Municipal

namespace Guatemala

/- Lote 92: Código Municipal (Decreto 12-2002): municipio, vecindad, división territorial,
   Concejo Municipal, alcaldes comunitarios, consultas, servicios, funcionarios y finanzas. -/
def reglasLote92 : List Regla := [
  ⟨Municipal.art2, [.hecho "municipio"], .afirma, "unidadBasicaDeLaOrganizacionTerritorialDelEstado"⟩,
  ⟨Municipal.art6, [.hecho "competenciaInherenteALaAutonomiaMunicipal"], .afirma, "competenciaPropiaDelMunicipio"⟩,
  ⟨Municipal.art6, [.hecho "competenciaDelegadaPorElGobiernoCentralMedianteConvenio"], .afirma, "competenciaAtribuidaPorDelegacion"⟩,
  ⟨Municipal.art9, [.hecho "concejoMunicipal"], .afirma, "organoColegiadoSuperiorDeDeliberacionYDecision"⟩,
  ⟨Municipal.art10, [.hecho "municipalidades"], .permite, "asociarseParaLaDefensaDeSusIntereses"⟩,
  ⟨Municipal.art13, [.hecho "personaConResidenciaContinuaEnLaCircunscripcion", .minimo "mesesDeResidenciaContinua" 13], .afirma, "vecino"⟩,
  ⟨Municipal.art15, [.hecho "guatemaltecoQueRadicaTemporalmenteEnElExtranjero"], .afirma, "mantieneCondicionDeVecinoDeLaUltimaCircunscripcion"⟩,
  ⟨Municipal.art19, [.hecho "asociacionDeVecinos"], .requiere, "escrituraPublicaEInscripcionEnElRegistroCivilParaLaPersonalidadJuridica"⟩,
  ⟨Municipal.art20, [.hecho "comunidadDeLosPueblosIndigenas"], .derecho, "reconocimientoDeSuPersonalidadJuridicaConInscripcionEnElRegistroCivil"⟩,
  ⟨Municipal.art23, [.hecho "distritoMunicipal"], .afirma, "circunscripcionContinuaEnLaQueEjerceAutoridadUnConcejoMunicipal"⟩,
  ⟨Municipal.art23Bis, [.hecho "centroPobladoQueSolicitaCategoriaDeAldea", .intervalo "habitantesDelCentroPoblado" 5000 9999], .requiere, "poblacionEntreCincoMilYNueveMilNovecientosNoventaYNueveHabitantes"⟩,
  ⟨Municipal.art24, [.hecho "conflictoDeLimitesEntreMunicipios", .maximo "mesesDelMinisterioDeGobernacionParaRecabarAntecedentes" 6], .obliga, "ministerioDeGobernacionRecabarAntecedentes"⟩,
  ⟨Municipal.art27, [.hecho "modificacionDelDistritoMunicipal"], .requiere, "quedarEnElAmbitoDeUnSoloDepartamento"⟩,
  ⟨Municipal.art29, [.hecho "solicitudDeNuevoMunicipioConRequisitosCumplidos", .maximo "diasDelGobernadorDepartamental" 30], .obliga, "gobernadorDepartamentalConcederAudienciasYRealizarElTramite"⟩,
  ⟨Municipal.art30, [.hecho "expedienteRecibidoEnMinisterioDeGobernacion", .maximo "mesesParaVerificarYCompletarEstudios" 6], .obliga, "ministerioDeGobernacionVerificarLoActuado"⟩,
  ⟨Municipal.art32, [.hecho "trasladoDeLaCabeceraMunicipal"], .permite, "concejoMunicipalOElDiezPorCientoDeVecinosSolicitarlo"⟩,
  ⟨Municipal.art33, [.hecho "gobiernoDelMunicipio"], .afirma, "correspondeConExclusividadAlConcejoMunicipal"⟩,
  ⟨Municipal.art34, [.hecho "concejoMunicipal"], .obliga, "emitirSuReglamentoInternoYElDePersonal"⟩,
  ⟨Municipal.art36, [.hecho "primeraSesionOrdinariaAnualDelConcejo"], .obliga, "organizarLasComisionesObligatorias"⟩,
  ⟨Municipal.art45, [.hecho "inhabilitadoPorSentenciaFirmeOPrisionPreventiva"], .prohibe, "ejercerFuncionesDeAlcaldeSindicoOConcejal"⟩,
  ⟨Municipal.art45, [.hecho "personaConParteEnContratosOSuministrosConElMunicipio"], .prohibe, "ejercerFuncionesDeAlcaldeSindicoOConcejal"⟩,
  ⟨Municipal.art46, [.hecho "alcaldeSindicoOConcejalMayorDeSetentaAnios", .minimo "edadDelCargoElectoEnAnios" 71], .permite, "renunciarOnoAceptarElCargo"⟩,
  ⟨Municipal.art46, [.hecho "alcaldeSindicoOConcejalConEnfermedadQueImpideElCargo"], .permite, "renunciarOnoAceptarElCargo"⟩,
  ⟨Municipal.art47, [.hecho "miembroElectoDelConcejoMunicipal"], .obliga, "tomarPosesionAlInicioDelPeriodoDeGobiernoMunicipal"⟩,
  ⟨Municipal.art49, [.hecho "mancomunidadDeMunicipios"], .afirma, "entidadDeDerechoPublicoConPersonalidadJuridicaPropia"⟩,
  ⟨Municipal.art52, [.hecho "alcalde"], .afirma, "representanteDeLaMunicipalidadYPresidenteDelConcejoMunicipalDeDesarrollo"⟩,
  ⟨Municipal.art56, [.hecho "alcaldiaComunitariaOAuxiliar"], .afirma, "reconocidaPorElConcejoMunicipalSegunUsosYTradiciones"⟩,
  ⟨Municipal.art57, [.hecho "miembroDeAlcaldiaComunitariaOAuxiliar"], .prohibe, "excederElPeriodoDelConcejoMunicipal"⟩,
  ⟨Municipal.art61, [.hecho "participacionCiudadanaDeLosConcejosDeDesarrollo"], .prohibe, "menoscabarLasFacultadesDeDecisionDelConcejoMunicipal"⟩,
  ⟨Municipal.art62, [.hecho "vecino"], .derecho, "obtenerCopiasYCertificacionesDeLosAcuerdosDelConcejoYConsultarArchivosFinancieros"⟩,
  ⟨Municipal.art63, [.hecho "consultaALosVecinos", .hecho "votoDeLasDosTercerasPartesDelConcejo"], .permite, "acordarLaConsulta"⟩,
  ⟨Municipal.art65, [.hecho "asuntoQueAfectaALasComunidadesIndigenas", .hecho "solicitudDeLasComunidadesOAutoridadesIndigenas"], .obliga, "concejoMunicipalRealizarLaConsulta"⟩,
  ⟨Municipal.art71, [.hecho "delegacionDeCompetenciaAlMunicipio"], .requiere, "aceptacionDelMunicipioYDotacionDeRecursos"⟩,
  ⟨Municipal.art78, [.hecho "deficienciaDenunciadaEnServicioMunicipal"], .obliga, "alcaldeOConcejoComprobarlasYResolverlas"⟩,
  ⟨Municipal.art79, [.hecho "municipioConRecursosYQueLoEstimeConveniente"], .permite, "tenerCuerpoDePoliciaMunicipalBajoOrdenesDelAlcalde"⟩,
  ⟨Municipal.art80, [.hecho "relacionLaboralMunicipalidadEmpleado"], .afirma, "seRigePorLaLeyDeServicioMunicipal"⟩,
  ⟨Municipal.art81, [.hecho "nombramientoDeFuncionariosMunicipales"], .afirma, "concejoMunicipalNombraConBaseEnTernasDelAlcalde"⟩,
  ⟨Municipal.art83, [.hecho "aspiranteASecretarioMunicipal"], .requiere, "guatemaltecoDeOrigenYCiudadanoEnEjercicio"⟩,
  ⟨Municipal.art91, [.hecho "parienteDelAlcaldeOMiembroDeLaCorporacionEnLosGradosDeLey"], .prohibe, "ocuparCargosDeSecretarioAuditorYDemasFuncionariosMunicipales"⟩,
  ⟨Municipal.art97, [.hecho "municipalidad"], .obliga, "contarConDireccionDeAdministracionFinancieraIntegradaMunicipal"⟩,
  ⟨Municipal.art99, [.hecho "finanzasDelMunicipio"], .afirma, "conjuntoDeBienesIngresosYObligaciones"⟩,
  ⟨Municipal.art101, [.hecho "ingresoNoAutorizadoPorLaLey"], .prohibe, "percibirlo"⟩,
  ⟨Municipal.art103, [.hecho "inversionConFondosDelGobiernoCentral", .negativo "convenioPreestablecidoAprobadoPorElConcejo"], .exime, "reintegroDeLosFondosPorLaMunicipalidad"⟩
]

end Guatemala
