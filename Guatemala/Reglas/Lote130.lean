import Guatemala.Textos.Municipal

namespace Guatemala

/- Lote 130: Código Municipal (Decreto 12-2002), arts. 3–174 seleccionados: municipio, vecindad,
   préstamos, asignación constitucional, presupuesto, sanciones, recursos y juzgados de asuntos municipales. -/
def reglasLote130 : List Regla := [
  ⟨Municipal.art3, [.hecho "municipio"], .afirma, "eligeASusAutoridadesYEjerceElGobiernoYLaAdministracionDeSusIntereses"⟩,
  ⟨Municipal.art7, [.hecho "municipio"], .afirma, "personeriaJuridicaYCapacidadParaAdquirirDerechosYContraerObligaciones"⟩,
  ⟨Municipal.art8, [.hecho "municipio"], .afirma, "integradoPorPoblacionTerritorioYAutoridad"⟩,
  ⟨Municipal.art12, [.hecho "personaIndividualQueResideEnLaCircunscripcionMunicipal"], .afirma, "vecinoDelMunicipio"⟩,
  ⟨Municipal.art18, [.hecho "vecinos"], .permite, "organizarseEnAsociacionesComunitarias"⟩,
  ⟨Municipal.art60, [.hecho "concejoMunicipal"], .obliga, "facilitarInformacionYParticipacionCiudadana"⟩,
  ⟨Municipal.art75, [.hecho "contratoDeConcesionDeServicioMunicipal"], .requiere, "condicionesAdicionalesALasDeLaLeyDeContratacionesDelEstado"⟩,
  ⟨Municipal.art85, [.hecho "ausenciaTemporalLicenciaOExcusaDelSecretario"], .afirma, "loSustituyeElOficialDeSecretariaQueCorresponda"⟩,
  ⟨Municipal.art92, [.hecho "empleadoMunicipal"], .afirma, "derechosYObligacionesSegunLaLeyDeServicioMunicipal"⟩,
  ⟨Municipal.art106, [.hecho "bienesYValoresDeLaHaciendaMunicipal"], .afirma, "propiedadExclusivaDelMunicipioConPrivilegiosDeLosBienesDelEstado"⟩,
  ⟨Municipal.art107, [.hecho "municipalidad"], .afirma, "administraSusBienesSinMasLimitacionesQueLasDeLasLeyes"⟩,
  ⟨Municipal.art108, [.hecho "ventaPermutaOArrendamientoDeBienesMunicipales"], .requiere, "observarLaLeyDeContratacionesDelEstado"⟩,
  ⟨Municipal.art110, [.hecho "prestamoMunicipalConPlazoDeAmortizacionMayorAlPeriodoDeGobierno"], .prohibe, "contraerlo"⟩,
  ⟨Municipal.art110, [.hecho "emisionDeTitulosValoresMunicipales"], .requiere, "opinionesPreviasDelOrganismoEjecutivoYDeLaJuntaMonetaria"⟩,
  ⟨Municipal.art114, [.hecho "pignoracionDeIngresosMunicipales", .negativo "montoDentroDeLoPrevistoParaElPeriodoDeGobierno"], .prohibe, "pignorarlos"⟩,
  ⟨Municipal.art121, [.hecho "informacionDeEjecucionDeGastosEIngresosDelAnoAnterior", .maximo "diaDelMesDeMarzo" 31], .obliga, "concejosMunicipalesPresentarlaPorElSIAF"⟩,
  ⟨Municipal.art121, [.hecho "municipioQueNoReportaPorSIAFElSiguienteAno"], .afirma, "seConsideraQueNoTuvoIngresosPropiosParaElCalculo"⟩,
  ⟨Municipal.art123, [.hecho "asignacionConstitucionalNoUtilizadaEnElPeriodoFiscal"], .permite, "reprogramarlaParaElSiguienteEjercicioConservandoSuCaracter"⟩,
  ⟨Municipal.art125, [.hecho "ejercicioFiscalMunicipal"], .afirma, "principiaElUnoDeEneroYTerminaElTreintaYUnoDeDiciembre"⟩,
  ⟨Municipal.art127, [.hecho "montoDeEgresosSuperiorAIngresosPrevistosMasSaldoDisponible"], .prohibe, "fijarlo"⟩,
  ⟨Municipal.art127, [.hecho "ampliacionDelPresupuestoConSaldoDeCajaOIngresoEventual"], .prohibe, "aplicarlaAAumentoDeSueldosCreacionDePlazasOGastosCorrientesPermanentes"⟩,
  ⟨Municipal.art128, [.hecho "elaboracionDelPresupuestoMunicipal"], .requiere, "baseEnLasEstimacionesDeLosUltimosCincoAnos"⟩,
  ⟨Municipal.art134, [.hecho "usoIndebidoIlegalOSinAutorizacionDeRecursos"], .afirma, "responsabilidadAdministrativaOPenalSolidariaDeQuienLoRealizoYAutorizo"⟩,
  ⟨Municipal.art136, [.hecho "fiscalizacionDeLaEjecucionDeRecursosMunicipales"], .afirma, "correspondeALaContraloriaGeneralDeCuentas"⟩,
  ⟨Municipal.art139, [.hecho "oficinasRegistrosYExpedientesDeLaMunicipalidad"], .afirma, "publicosYConsultablesPorCualquierPersona"⟩,
  ⟨Municipal.art140, [.hecho "asuntoTramitadoPorEscrito"], .requiere, "expedienteDebidamenteFoliado"⟩,
  ⟨Municipal.art148, [.hecho "licenciaMunicipalDeUrbanizacion"], .requiere, "garantizarElCumplimientoDeLasObligacionesDelProyecto"⟩,
  ⟨Municipal.art151, [.hecho "faltaAdministrativaContraOrdenanzasOReglamentosMunicipales"], .permite, "amonestacionMultaSuspensionCancelacionCierreODemolicion"⟩,
  ⟨Municipal.art151, [.hecho "suspensionDeLicenciaOPermisoMunicipal", .maximo "mesesDeSuspension" 3], .permite, "suspenderLaLicenciaOPermiso"⟩,
  ⟨Municipal.art154, [.hecho "personaSancionadaSinHaberSidoCitadaOidaYVencida"], .prohibe, "sancionarla"⟩,
  ⟨Municipal.art155, [.hecho "acuerdoOResolucionDelAlcaldeOOrganoColegiadoDistintoDelConcejo"], .afirma, "procedeRecursoDeRevocatoria"⟩,
  ⟨Municipal.art156, [.hecho "resolucionAunNoConsentidaPorLosAfectados"], .permite, "revocarlaDeOficio"⟩,
  ⟨Municipal.art157, [.hecho "resolucionOriginariaDelConcejoMunicipal"], .afirma, "procedeRecursoDeReposicion"⟩,
  ⟨Municipal.art158, [.hecho "resolucionDelConcejoSobreRevocatoriaOReposicion"], .afirma, "procedeElProcesoContenciosoAdministrativo"⟩,
  ⟨Municipal.art163, [.hecho "juezDeAsuntosMunicipales"], .afirma, "nombradoPorElConcejoMunicipal"⟩,
  ⟨Municipal.art164, [.hecho "juezDeAsuntosMunicipales"], .requiere, "mismosRequisitosDeLosJuecesDePazYHablarElIdiomaMayoritarioOAuxiliarseDeTraductor"⟩,
  ⟨Municipal.art168, [.hecho "denunciaQuejaOReporteRecibidosPorElJuzgadoMunicipal", .minimo "diasHabilesDeAudiencia" 5], .obliga, "concederAudienciaALosInteresados"⟩,
  ⟨Municipal.art171, [.hecho "procedimientoDeAsuntosMunicipales"], .afirma, "seAplicanSupletoriamenteLosCodigosProcesalesYLaLeyDelOrganismoJudicial"⟩,
  ⟨Municipal.art176, [.hecho "normasDelCodigoMunicipal"], .afirma, "asumenEquidadDeGeneroYNoDiscriminacion"⟩
]

end Guatemala
