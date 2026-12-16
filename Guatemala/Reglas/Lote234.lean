import Guatemala.Textos.Municipal

namespace Guatemala

/- Lote 234: Código Municipal (Decreto 12-2002), artículos restantes con plazos, votaciones
   y mandatos expresos (préstamos, presupuesto, situado constitucional, urbanización,
   juzgados de asuntos municipales). -/
def reglasLote234 : List Regla := [
  ⟨Municipal.art31, [.hecho "asuntoDeDivisionOModificacionDeCircunscripcionMunicipal"], .permite, "congresoSometerloAConsultaDeLasPoblacionesAfectadas"⟩,
  ⟨Municipal.art59, [.hecho "serviciosDeAlcaldeComunitarioOAuxiliar"], .afirma, "retribucionRegulaLaMunicipalidadSegunSusRecursos"⟩,
  ⟨Municipal.art113, [.hecho "prestamoInternoOExternoDeLaMunicipalidad", .hecho "productoParaObrasOServiciosPublicosMunicipales"], .requiere, "destinoExclusivoAObrasOServicios"⟩,
  ⟨Municipal.art113, [.hecho "prestamoInternoOExternoDeLaMunicipalidad", .minimo "porcentajeDeVotosFavorablesDelConcejo" 67], .requiere, "votoDeDosTercerasPartesDelTotalDeMiembrosDelConcejo"⟩,
  ⟨Municipal.art113, [.hecho "prestamoExternoDeLaMunicipalidad"], .requiere, "canalizacionPorElMinisterioDeFinanzasPublicas"⟩,
  ⟨Municipal.art122, [.hecho "calculoDefinitivoDelSituadoConstitucional"], .obliga, "publicarloAntesDeFinalizarElMesDeEnero"⟩,
  ⟨Municipal.art122, [.hecho "ajusteALosMontosAsignadosAMunicipio", .maximo "diasParaPublicarElAjuste" 15], .obliga, "publicarElAjuste"⟩,
  ⟨Municipal.art124, [.hecho "municipalidadConAsignacionEnLeyEspecifica"], .derecho, "seguirPercibiendoLaAsignacion"⟩,
  ⟨Municipal.art131, [.hecho "proyectoDePresupuestoMunicipal", .maximo "semanaDeOctubreParaSometerloAlConcejo" 1], .obliga, "alcaldeSometerloALaConsideracionDelConcejo"⟩,
  ⟨Municipal.art131, [.hecho "presupuestoMunicipalAnual", .maximo "diaDeDiciembreDeAprobacion" 15], .requiere, "aprobacionAMasTardarElQuinceDeDiciembre"⟩,
  ⟨Municipal.art131, [.hecho "ejercicioIniciadoSinPresupuestoNuevoAprobado"], .afirma, "rigeElPresupuestoDelAnoAnterior"⟩,
  ⟨Municipal.art143, [.hecho "planDeOrdenamientoTerritorialYDesarrolloIntegral"], .obliga, "respetarLugaresSagradosODeSignificacionHistoricaOCultural"⟩,
  ⟨Municipal.art147, [.hecho "lotificacionParcelamientoOUrbanizacionDePersonaOEntidad"], .requiere, "licenciaMunicipal"⟩,
  ⟨Municipal.art162, [.hecho "juezDeAsuntosMunicipales"], .afirma, "ejerceJurisdiccionEnTodaLaCircunscripcionMunicipal"⟩,
  ⟨Municipal.art169, [.hecho "juezDeAsuntosMunicipalesAntesDeResolver", .maximo "diasDelPlazoParaDiligenciasDeMejorFallar" 5], .permite, "ordenarDiligenciasOExhibicionDeDocumentosParaMejorFallar"⟩,
  ⟨Municipal.art169, [.hecho "personaCitadaQueIncumpleResolucionDelJuezDeAsuntosMunicipales"], .afirma, "apercibimientoMultaOConduccionPersonalMedianteJuezDePaz"⟩,
  ⟨Municipal.art175, [.hecho "asociacionCivilOComiteAutorizados"], .exime, "impuestoDeTimbresFiscales"⟩
]

end Guatemala
