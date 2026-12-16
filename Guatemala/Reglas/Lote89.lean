import Guatemala.Textos.Contraloria

namespace Guatemala

/- Lote 89: Ley Orgánica de la Contraloría General de Cuentas (Decreto 31-2002, actualizada a 2016):
   naturaleza, auditoría, subcontralores, informes, presupuesto, infracciones, sanciones y recursos.
   Plazos en la unidad de la clave; montos en quetzales; porcentajes en puntos enteros. -/
def reglasLote89 : List Regla := [
  ⟨Contraloria.art1, [.hecho "contraloriaGeneralDeCuentas"], .afirma, "institucionPublicaTecnicaYDescentralizadaConIndependenciaFuncional"⟩,
  ⟨Contraloria.art4, [.hecho "disposicionDeLaContraloriaEnSuCampoDeCompetencia"], .afirma, "deObservanciaObligatoriaParaLosEntesFiscalizados"⟩,
  ⟨Contraloria.art7, [.hecho "auditorDesignadoDeLaContraloria"], .afirma, "accesoDirectoACualquierFuenteDeInformacionDeLosEntesFiscalizados"⟩,
  ⟨Contraloria.art8, [.hecho "contraRevisionDeOperacionesYaAuditadas"], .requiere, "auditorDistintoAlQueAudito"⟩,
  ⟨Contraloria.art9, [.hecho "personalDeLaContraloria"], .obliga, "guardarConfidencialidadYReservaDeLaInformacionDeAuditoria"⟩,
  ⟨Contraloria.art10, [.hecho "bancosYEntidadesFinancierasConCuentasDeEntesFiscalizados"], .obliga, "proporcionarInformesALaContraloria"⟩,
  ⟨Contraloria.art12, [.hecho "contralorGeneralDeCuentas"], .afirma, "gozaDeLasInmunidadesDeLosMagistradosDeLaCorteDeApelaciones"⟩,
  ⟨Contraloria.art14, [.hecho "subcontralorDeProbidad", .minimo "aniosDeExperienciaProfesional" 10], .requiere, "profesionalColegiadoActivoConDiezAniosDeExperiencia"⟩,
  ⟨Contraloria.art14, [.hecho "ausenciaTemporalDelContralorGeneral"], .afirma, "elSubcontralorDeProbidadLoSustituyeEnPrimeraInstancia"⟩,
  ⟨Contraloria.art17, [.hecho "subcontralorDeProbidad"], .obliga, "rendirInformesAlMenosDosVecesAlAnio"⟩,
  ⟨Contraloria.art18, [.hecho "subcontralorDeCalidadDeGastoPublico", .minimo "aniosDeExperienciaProfesional" 10], .requiere, "profesionalColegiadoActivoConDiezAniosDeExperiencia"⟩,
  ⟨Contraloria.art21, [.hecho "subcontralorDeCalidadDeGastoPublico"], .obliga, "rendirInformesAlMenosDosVecesAlAnio"⟩,
  ⟨Contraloria.art21Bis, [.hecho "subcontralorAdministrativo", .minimo "aniosDeExperienciaProfesional" 10], .requiere, "profesionalColegiadoActivoConDiezAniosDeExperiencia"⟩,
  ⟨Contraloria.art22, [.hecho "contralorSubcontralorOAuditorGubernamental"], .prohibe, "desempenarOtrosCargosEnLaAdministracionPublica"⟩,
  ⟨Contraloria.art23, [.hecho "personalDeLaContraloriaQueCausaDanoPorDoloCulpaONegligencia"], .afirma, "responsableConformeAlOrdenamientoJuridico"⟩,
  ⟨Contraloria.art23Bis, [.hecho "contralorSubcontraloresYDirectores"], .obliga, "remitirDeclaracionJuradaPatrimonialAlInicioYAlFinalDeSuGestion"⟩,
  ⟨Contraloria.art24, [.hecho "renunciaRemocionOFallecimientoDelContralor"], .afirma, "elCongresoEligeAlNuevoTitularParaCompletarElPeriodo"⟩,
  ⟨Contraloria.art25, [.hecho "contralorGeneral"], .obliga, "rendirInformeDeGestionAlCongresoDosVecesAlAnio"⟩,
  ⟨Contraloria.art25, [.hecho "cierreDelEjercicioFiscalAnterior", .maximo "diasParaPresentarInformeYDictamen" 150], .obliga, "presentarInformeYDictamenDeLaAuditoriaAlCongreso"⟩,
  ⟨Contraloria.art26, [.hecho "congresoImprobaElInformeYDictamen"], .obliga, "contraloriaImponerSancionesAdministrativasYDenunciarDelitosContraLaHaciendaPublica"⟩,
  ⟨Contraloria.art27, [.hecho "auditorGubernamental"], .requiere, "guatemaltecoEnGoceDeDerechosCiudadanosYProfesionalColegiadoActivo"⟩,
  ⟨Contraloria.art28, [.hecho "informeDeAuditoria"], .afirma, "medioDePruebaParaEstablecerResponsabilidades"⟩,
  ⟨Contraloria.art29, [.hecho "auditorGubernamental"], .afirma, "independienteRespectoDeLosEntesAuditados"⟩,
  ⟨Contraloria.art30, [.hecho "auditorQueDescubrePosiblesDelitosContraElPatrimonio"], .obliga, "presentarLaDenunciaYHacerloDelConocimientoDelContralor"⟩,
  ⟨Contraloria.art31, [.hecho "contralorSubcontraloresDirectoresJefesYAuditores"], .obliga, "caucionarSuResponsabilidadConFianzaYPresentarDeclaracionDeBienes"⟩,
  ⟨Contraloria.art32, [.hecho "presupuestoAnualDeLaContraloria", .minimo "porcentajeDeLosIngresosOrdinariosDelEstado" 1], .afirma, "asignacionAnualNoMenorDelUnoPorCientoDeLosIngresosOrdinarios"⟩,
  ⟨Contraloria.art35, [.hecho "contraloriaGeneralDeCuentas"], .afirma, "administraEjecutaRegistraYControlaSusFondos"⟩,
  ⟨Contraloria.art36, [.hecho "memoriaDeLabores", .maximo "diaDeFebreroParaRemitirla" 10], .obliga, "remitirlaAlCongresoEnLosPrimerosDiezDiasDeFebrero"⟩,
  ⟨Contraloria.art36, [.hecho "auditoriaExternaDeLasFinanzasDeLaContraloria", .maximo "mesesDelAnioParaContratarla" 6], .obliga, "contratarlaPorConcursoPublicoEnLosPrimerosSeisMeses"⟩,
  ⟨Contraloria.art38, [.hecho "accionUOmisionQueViolaNormasOProcedimientosDeFiscalizacion"], .afirma, "infraccionSancionablePorLaContraloria"⟩,
  ⟨Contraloria.art38Bis, [.hecho "obstaculoALaFiscalizacionTrasVencidoElPlazo", .minimo "diasDeResistencia" 11, .intervalo "multaEnQuetzales" 40000 60000], .afirma, "resistenciaALaAccionFiscalizadora"⟩,
  ⟨Contraloria.art40, [.hecho "imposicionDeSancion", .maximo "diasDeAudienciaAlPresuntoInfractor" 5], .obliga, "conferirAudienciaImprorrogable"⟩,
  ⟨Contraloria.art40, [.hecho "aperturaAPruebaSolicitada", .maximo "diasHabilesDePrueba" 10], .afirma, "periodoDePruebaPerentorio"⟩,
  ⟨Contraloria.art40Bis, [.hecho "personaSancionadaConCausaJustificadaQueSolicitaConvenio", .maximo "mesesDelConvenioDePago" 24], .permite, "convenioDePagoDeLaSancion"⟩,
  ⟨Contraloria.art41, [.hecho "multaImpuestaPorLaContraloria"], .permite, "cobroPorLaViaEconomicoCoactiva"⟩,
  ⟨Contraloria.art42, [.hecho "reincidenteEnInfraccionSancionadaConMulta", .minimo "incrementoPorCientoDeLaPrimeraMulta" 50], .afirma, "multaIncrementadaEnCincuentaPorCiento"⟩,
  ⟨Contraloria.art43, [.hecho "cumplimientoDeSancionPrescripcionOMuerteDelInfractor"], .afirma, "seExtingueLaResponsabilidad"⟩,
  ⟨Contraloria.art44, [.hecho "resolucionDelContralorGeneral"], .afirma, "procedeRecursoDeReposicion"⟩,
  ⟨Contraloria.art44, [.hecho "resolucionDeSubcontraloresDirectoresOJefes"], .afirma, "procedeRecursoDeRevocatoria"⟩
]

end Guatemala
