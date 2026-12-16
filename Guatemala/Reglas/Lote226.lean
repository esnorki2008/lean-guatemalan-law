import Guatemala.Textos.Vivienda

namespace Guatemala

/- Lote 226: Ley de Vivienda (Decreto 9-2012), artículos restantes con plazos, cifras y
   mandatos expresos (adjudicación de inmuebles del Estado y exención de IVA). -/
def reglasLote226 : List Regla := [
  ⟨Vivienda.art2, [.hecho "personaEnGuatemala"], .derecho, "viviendaDignaAdecuadaYSaludable"⟩,
  ⟨Vivienda.art11, [.hecho "conaviConsideraOportunoSolicitarOpinionTecnica"], .permite, "pedirApoyoAUniversidadesProfesionalesEInstituciones"⟩,
  ⟨Vivienda.art14, [.hecho "presupuestoDelEnteRector"], .obliga, "contemplarLosRecursosParaElFuncionamientoDelConavi"⟩,
  ⟨Vivienda.art16, [.hecho "mancomunidadOrganizadaConFinesHabitacionales"], .afirma, "elEnteRectorLeBrindaAsesoriaYRedesDeApoyo"⟩,
  ⟨Vivienda.art22, [.hecho "municipalidad"], .obliga, "procurarArmonizarSusPlanesDeViviendaConLosDelEnteRector"⟩,
  ⟨Vivienda.art36, [.hecho "enteRector"], .obliga, "promoverNormasDeEdificacionActualizadasQueGaranticenSeguridadEstructuralYHabitabilidad"⟩,
  ⟨Vivienda.art46, [.hecho "recursosDelEnteRectorParaLaProduccionSocialDeVivienda"], .requiere, "proporcionalidadYEquidadEntreLasRegionesDelPais"⟩,
  ⟨Vivienda.art64, [.hecho "entidadIntermediariaDeFinanciamientoDeVivienda"], .obliga, "establecerProgramasDeAmortizacionConCuotasAjustablesDuranteLaVigencia"⟩,
  ⟨Vivienda.art66, [.hecho "personasEnPobrezaOPobrezaExtremaOrganizadasEnGrupoAsociativo"], .afirma, "personalidadJuridicaConstituidaPorActaDelAlcaldeOActaNotarial"⟩
]

end Guatemala
