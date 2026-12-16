import Guatemala.Textos.Municipal

namespace Guatemala

/- Lote 184: Código Municipal (Decreto 12-2002), artículos restantes con reglas explícitas:
   población, conflictos de límites, servicios, concesiones, finanzas, presupuesto, fiscalización,
   faltas, impugnación y juzgados de asuntos municipales. -/
def reglasLote184 : List Regla := [
  ⟨Municipal.art11, [.hecho "habitanteDeLaCircunscripcionTerritorialDelMunicipio"], .afirma, "poblacionDelMunicipio"⟩,
  ⟨Municipal.art25, [.hecho "conflictoDeLimitesEntreComunidadesDeUnMismoMunicipio"], .afirma, "resueltoConMediacionDelConcejoMunicipal"⟩,
  ⟨Municipal.art69, [.hecho "municipioSolicitaElServicio"], .permite, "gobiernoCentralPrestarServiciosLocales"⟩,
  ⟨Municipal.art77, [.hecho "concesionLesivaALosInteresesDelMunicipio"], .permite, "revocarLaConcesionDeServicioPublicoMunicipal"⟩,
  ⟨Municipal.art77, [.hecho "violacionDeDisposicionesDeOrdenPublicoOInteresSocial"], .permite, "revocarLaConcesionDeServicioPublicoMunicipal"⟩,
  ⟨Municipal.art77, [.hecho "revocatoriaDeConcesionDeServicioPublicoMunicipal"], .prohibe, "acudirALaViaContenciosoAdministrativa"⟩,
  ⟨Municipal.art109, [.hecho "tierrasComunitariasAdministradasPorElGobiernoMunicipal", .hecho "consultaPreviaConAutoridadesComunitarias"], .obliga, "garantizarUsoConservacionYAdministracionALosMiembrosDeLaComunidad"⟩,
  ⟨Municipal.art116, [.hecho "municipalidadQueSolicitaFondosEnFideicomiso", .hecho "estudiosTecnicosEconomicosYFinancieros"], .permite, "obtenerFondosCorrientesEnFideicomisoDelOrganismoEjecutivo"⟩,
  ⟨Municipal.art118, [.hecho "asignacionConstitucionalDelArticulo257", .maximo "diaDelMesParaDepositar" 14], .obliga, "ministerioDeFinanzasDepositarDirectamenteALasMunicipalidades"⟩,
  ⟨Municipal.art126, [.hecho "presupuestoMunicipal"], .requiere, "unSoloPresupuestoConIngresosEstimadosYGastosAutorizados"⟩,
  ⟨Municipal.art126, [.hecho "empresaMunicipal"], .afirma, "presupuestoPropioAprobadoPorElConcejoMunicipal"⟩,
  ⟨Municipal.art130, [.hecho "inversionMunicipal"], .prohibe, "asignarFondosAObjetivosAjenosALosFinesDelMunicipio"⟩,
  ⟨Municipal.art137, [.hecho "funcionarioOEmpleadoMunicipalQueAdministraFondos"], .requiere, "fianzaDeFidelidad"⟩,
  ⟨Municipal.art141, [.hecho "plazosApremiosYNotificaciones"], .afirma, "seAplicanLasLeyesAdministrativasYProcesales"⟩,
  ⟨Municipal.art150, [.hecho "faltaConsignadaEnOrdenanzaReglamentoOAcuerdoMunicipal"], .afirma, "sancionable"⟩,
  ⟨Municipal.art153, [.hecho "obraEjecutadaPorLaMunicipalidadEnSustitucionDelParticularRemiso"], .afirma, "costoCobradoPorProcedimientoEconomicoCoactivo"⟩,
  ⟨Municipal.art159, [.hecho "resolucionDeEntidadPublicaSinAutoridadAdministrativaSuperior"], .permite, "municipalidadInterponerProcesoContenciosoAdministrativo"⟩,
  ⟨Municipal.art160, [.hecho "medioDeImpugnacionMunicipal"], .afirma, "regidoPorLaLeyDeLoContenciosoAdministrativo"⟩,
  ⟨Municipal.art161, [.hecho "municipalidadConRecursosYNecesidades"], .permite, "crearJuzgadosDeAsuntosMunicipales"⟩,
  ⟨Municipal.art166, [.hecho "procedimientoAnteElJuzgadoDeAsuntosMunicipales"], .afirma, "oralPublicoSencilloEImpulsadoDeOficio"⟩,
  ⟨Municipal.art172, [.hecho "alcaldeSindicoConcejalAlcaldeAuxiliarOAlguacil"], .afirma, "cumpleElDeberDelArticulo135LiteralGDeLaConstitucion"⟩
]

end Guatemala
