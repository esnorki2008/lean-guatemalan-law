import Guatemala.Textos.Vacunacion

namespace Guatemala

/- Lote 249. Vacunación. Competencias, requisitos y plazos en la copia del Decreto 25-2024. -/
def reglasLote249 : List Regla := [
  ⟨Vacunacion.art1, [.hecho "objetoDelDecreto25_2024"], .afirma, "finalidadDeProteccionContraEnfermedadesInmunoprevenibles"⟩,
  ⟨Vacunacion.art2, [.hecho "vacunacionDecreto25_2024"], .requiere, "equidadIgualdadDisponibilidadVoluntariedadLibertadGratuidadYUniversalidad"⟩,
  ⟨Vacunacion.art3, [.hecho "integranteDelSectorSaludArticulo8CodigoDeSalud"], .afirma, "sujetoObligadoDecreto25_2024"⟩,
  ⟨Vacunacion.art5, [.hecho "programaDeInmunizacionesMSPAS"], .afirma, "enteTecnicoNormativoDelegadoPorDespachoMinisterial"⟩,
  ⟨Vacunacion.art6, [.hecho "programaDeInmunizacionesMSPAS"], .obliga, "recomendarEsquemaNacionalDeVacunacion"⟩,
  ⟨Vacunacion.art7, [.hecho "conapi"], .afirma, "organoTecnicoCientificoDeAsesoramiento"⟩,
  ⟨Vacunacion.art8, [.hecho "conapi"], .requiere, "integrarExpertosMedicosYDeSaludPublica"⟩,
  ⟨Vacunacion.art9, [.hecho "coordinacionYSecretariaDelConapi"], .afirma, "responsabilidadDelMSPAS"⟩,
  ⟨Vacunacion.art10, [.hecho "conapi"], .afirma, "funcionAsesoraAlMSPASEnPoliticasDeInmunizacion"⟩,
  ⟨Vacunacion.art11, [.hecho "vacunaIncluidaEnEsquemaNacional"], .obliga, "mspasGarantizarExistenciaSuficienteYOportuna"⟩,
  ⟨Vacunacion.art12, [.hecho "mspasEnServiciosDeVacunacion"], .obliga, "fortalecerRecursosHumanosCadenaDeFrioYTransporte"⟩,
  ⟨Vacunacion.art13, [.hecho "vacunaDonadaParaInmunizacionEnElPais"], .requiere, "cumplimientoNormativaYProcedimientosDelMSPAS"⟩,
  ⟨Vacunacion.art14, [.hecho "institucionDeSaludQueParticipaEnInmunizacion"], .obliga, "asegurarReporteCompletoYOportunoDeDatosDeVacunacion"⟩,
  ⟨Vacunacion.art15, [.hecho "autorizacionMinisterialParaAcreditarVacunador"], .requiere, "constanciaPreviaDeFormacionYCapacitacionTecnica"⟩,
  ⟨Vacunacion.art16, [.hecho "accesoOPermanenciaEnTrabajoOInstitucionEducativa"], .prohibe, "exigirVacunacion"⟩,
  ⟨Vacunacion.art17, [.hecho "vacunacionDeMenorOInterdicto"], .requiere, "presenciaOAutorizacionExpresaDePadreMadreTutorORepresentanteACargo"⟩,
  ⟨Vacunacion.art18, [.hecho "institucionDeSaludQueParticipaEnInmunizacion"], .obliga, "cumplirNormativaDelMSPASParaCalidadYVacunacionSegura"⟩,
  ⟨Vacunacion.art19, [.hecho "vacunacionDecreto25_2024"], .obliga, "promoverParticipacionComunitaria"⟩,
  ⟨Vacunacion.art20, [.hecho "vacunaIncluidaEnEsquemaNacional"], .obliga, "mspasGarantizarGratuidadYAccesoUniversalVoluntario"⟩,
  ⟨Vacunacion.art21, [.hecho "reglamentoDecreto25_2024EnVigor"], .obliga, "mspasImplementarRegistroUnicoEnUnAnioDesdeVigenciaDelReglamento"⟩,
  ⟨Vacunacion.art22, [.hecho "mspasEnComunicacionSobreVacunacion"], .obliga, "organizarEducacionEInformacionConPertinenciaCulturalEIdiomasNacionales"⟩,
  ⟨Vacunacion.art23, [.hecho "mspasEnServiciosDeVacunacion"], .obliga, "mantenerSistemaDeVigilanciaEInformacionEnVacunas"⟩,
  ⟨Vacunacion.art24, [.hecho "programaDeInmunizacionesMSPAS"], .obliga, "informarPeriodicamenteSobreCoberturasYExistencias"⟩,
  ⟨Vacunacion.art25, [.hecho "emergenciaConPoblacionEnRiesgoDeEnfermedadInmunoprevenible"], .obliga, "mspasCoordinarYEjecutarEstrategiasConAsesoriaConapi"⟩,
  ⟨Vacunacion.art26, [.hecho "mspasMinfinYSujetosDelArticulo3Decreto25_2024"], .obliga, "asignarAnualmentePartidaEspecificaParaAdquisicionDistribucionYAdministracionDeVacunas"⟩,
  ⟨Vacunacion.art27, [.hecho "adquisicionDeVacunasPorSectorSalud"], .obliga, "garantizarCalidadYProcurarMenorPrecio"⟩,
  ⟨Vacunacion.art28, [.hecho "compraDeVacunasParaProgramaDeInmunizacionesMSPAS"], .exime, "impuestosYGravamenesArancelariosOAduaneros"⟩,
  ⟨Vacunacion.art29, [.hecho "entradaEnVigorDeDecreto25_2024"], .obliga, "ejecutivoEmitirReglamentoEnSesentaDiasDesdeVigencia"⟩
]

end Guatemala
