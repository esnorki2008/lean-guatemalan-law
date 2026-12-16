import Guatemala.Textos.Salud

namespace Guatemala

/- Lote 96: Código de Salud (Decreto 90-97), arts. 179–241: estupefacientes, profesiones y
   laboratorios, radiaciones, infracciones, sanciones y procedimiento. Plazos en días. -/
def reglasLote96 : List Regla := [
  ⟨Salud.art179, [.hecho "ministerioDeSalud"], .obliga, "vigilarProduccionImportacionYComercioDeEstupefacientesYSicotropicos"⟩,
  ⟨Salud.art181, [.hecho "consumoPersonalDeEstupefacientesOSicotropicos", .hecho "finTerapeuticoConPrescripcionYVigilanciaMedica"], .permite, "consumirlos"⟩,
  ⟨Salud.art185, [.hecho "hechoSancionadoPorLeyesPenalesCivilesOAdministrativas"], .afirma, "responsabilidadDeLasPersonasInvolucradas"⟩,
  ⟨Salud.art187, [.hecho "donativoDeMedicamentos"], .requiere, "necesidadExpresadaYAcordeALaMorbilidadDelPais"⟩,
  ⟨Salud.art188, [.hecho "medicamentoDonado"], .requiere, "fuenteFidedignaYNormasDeCalidadReconocidas"⟩,
  ⟨Salud.art189, [.hecho "ministerioDeSaludConElSector"], .obliga, "promoverCentrosDeRehabilitacionFisicaPsicologicaSocialYOcupacional"⟩,
  ⟨Salud.art193, [.hecho "ejercicioDeProfesionUniversitariaDeSalud"], .requiere, "tituloOIncorporacionDeLaUsacYColegiadoActivo"⟩,
  ⟨Salud.art197, [.hecho "laboratorioDeSaludPublicoOPrivado"], .requiere, "aprobacionDeFuncionamientoDelMinisterioDeSalud"⟩,
  ⟨Salud.art200, [.hecho "propietarioDeLaboratorioQueIncumpleLasDisposiciones"], .afirma, "responsableSolidarioConElDirectorPorDanosYPerjuicios"⟩,
  ⟨Salud.art206, [.hecho "actividadConRadiacionesIonizantes"], .obliga, "cumplirLasDisposicionesDelMinisterioDeEnergiaYMinas"⟩,
  ⟨Salud.art207, [.hecho "trabajadorExpuestoARadiacionesIonizantes"], .derecho, "vigilanciaMedicaYExamenesPreocupacionalesYOcupacionales"⟩,
  ⟨Salud.art208, [.hecho "importacionFabricacionOUsoDeSustanciasRadiactivas"], .requiere, "autorizacionDeLaAutoridadCompetente"⟩,
  ⟨Salud.art212, [.hecho "comercianteDeBienesQueEmitenRadiacion"], .obliga, "garantizarRotulacionEnEspanolYQueNoEstenProhibidosEnElPaisDeOrigen"⟩,
  ⟨Salud.art213, [.hecho "importacionFabricacionComercializacionOSuministroDeEquiposDeRadiacion"], .requiere, "autorizacionDelMinisterioDeSalud"⟩,
  ⟨Salud.art214, [.hecho "bienRadiactivoProhibidoEnPaisDeOrigenOEnMalEstado"], .prohibe, "importarloComercializarloOSuministrarlo"⟩,
  ⟨Salud.art216, [.hecho "accionOOmisionQueViolaNormasDeSalud"], .afirma, "infraccionSancionablePorElMinisterioDeSalud"⟩,
  ⟨Salud.art217, [.hecho "conflictoDeLeyesSobreInfraccionesContraLaSalud"], .afirma, "prevalecenLasNormasDelCodigoDeSalud"⟩,
  ⟨Salud.art219, [.hecho "infraccionContraLaSalud", .intervalo "salariosMinimosDeLaMulta" 2 150], .afirma, "multaEntreDosYCientoCincuentaSalariosMinimos"⟩,
  ⟨Salud.art219, [.hecho "cierreTemporalDelEstablecimiento", .intervalo "diasDeCierreTemporal" 5 180], .afirma, "cierreDeCincoDiasASeisMesesConSuspensionDeLicenciaSanitaria"⟩,
  ⟨Salud.art224, [.hecho "ventaDeBebidasAlcoholicasOTabacoAMenoresDeEdad"], .afirma, "infraccionContraLaPromocionDeLaSalud"⟩,
  ⟨Salud.art224, [.hecho "permitirConsumoDeAlcoholOTabacoAMenoresDeEdad"], .afirma, "infraccionContraLaPromocionDeLaSalud"⟩,
  ⟨Salud.art224, [.hecho "omitirAdvertenciaDeDanoEnEnvaseOAnuncioDeAlcoholOTabaco"], .afirma, "infraccionContraLaPromocionDeLaSalud"⟩,
  ⟨Salud.art226, [.hecho "funcionarioDeEstablecimientoDeSaludQueOmiteNotificarEnfermedadDeNotificacionObligatoria"], .afirma, "infraccionContraLaPrevencionDeLaSalud"⟩,
  ⟨Salud.art228, [.hecho "servicioDeSaludPrivadoSinCertificadoDeAcreditacionDeCalidad"], .afirma, "infraccionContraLaRecuperacionDeLaSalud"⟩,
  ⟨Salud.art234, [.hecho "normaSancionatoriaDelCodigoDeSalud"], .afirma, "noTieneEfectoRetroactivoSalvoQueFavorezcaAlInfractor"⟩,
  ⟨Salud.art237, [.hecho "procedimientoSancionatorioDeSalud"], .requiere, "iniciarloFuncionarioAutorizadoQueAcrediteSuCalidad"⟩,
  ⟨Salud.art238, [.hecho "presuntoInfractorDeNormasDeSalud", .maximo "diasDeAudienciaImprorrogables" 5], .derecho, "audienciaAntesDeLaSancion"⟩,
  ⟨Salud.art238, [.hecho "solicitudDeAperturaAPrueba", .maximo "diasDelPeriodoDePrueba" 5], .derecho, "periodoPerentorioDePrueba"⟩,
  ⟨Salud.art238, [.hecho "vencidaLaAudienciaOLaPrueba", .maximo "diasParaResolver" 3], .obliga, "autoridadAdministrativaResolverSinMasTramite"⟩,
  ⟨Salud.art239, [.hecho "resolucionSancionatoriaFirmeConMulta", .maximo "diasParaPagarLaMulta" 5], .obliga, "pagarLaMultaEnCajasFiscales"⟩,
  ⟨Salud.art239, [.hecho "multaNoPagada"], .obliga, "remitirElExpedienteALaProcuraduriaParaCobroEconomicoCoactivo"⟩,
  ⟨Salud.art240, [.hecho "actoAdministrativoEnMateriaDeSalud"], .afirma, "seRigePorLaLeyDeLoContenciosoAdministrativo"⟩,
  ⟨Salud.art241, [.hecho "peticionDeCertificacionAutorizacionODictamen", .hecho "autoridadNoEmitioDentroDelPlazo"], .afirma, "seDaPorResueltaFavorablemente"⟩,
  ⟨Salud.art242, [.hecho "epigrafeDeArticuloDelCodigoDeSalud"], .prohibe, "citarloOUsarloParaInterpretar"⟩
]

end Guatemala
