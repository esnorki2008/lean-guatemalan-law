import Guatemala.Textos.Trabajo

namespace Guatemala

/- Lote 71: Código de Trabajo, arts. 98–125 no cubiertos antes: protección del salario, privilegio de
   créditos laborales, comisiones paritarias de salarios mínimos y jornada de trabajo. No se modelan
   las escalas monetarias del art. 96. Plazos en la unidad de la clave. -/
def reglasLote71 : List Regla := [
  ⟨Trabajo.art98, [.hecho "instrumentosHerramientasOUtilesIndispensablesParaElOficioDelTrabajador", .negativo "deudaPorSuAdquisicionACredito"], .afirma, "inembargables"⟩,
  ⟨Trabajo.art99, [.hecho "anticipoDelPatronoPorCuentaDeSalarios"], .prohibe, "devengarIntereses"⟩,
  ⟨Trabajo.art99, [.hecho "deudaDelTrabajadorPorAnticiposPagosEnExcesoOResponsabilidadesCiviles", .negativo "pagoVoluntarioEnPlazoMasCorto"], .afirma, "seAmortizaEnMinimoDeCincoPeriodosDePago"⟩,
  ⟨Trabajo.art99, [.hecho "terminacionDelContratoDeTrabajo"], .permite, "patronoHacerLaLiquidacionDefinitiva"⟩,
  ⟨Trabajo.art100, [.hecho "salarioQueNoExcedeDeCienQuetzalesAlMes"], .prohibe, "cederVenderCompensarOGravarloAFavorDeTerceros"⟩,
  ⟨Trabajo.art101, [.hecho "creditoPorSalariosNoPagadosOIndemnizacionPorTerminacionReconocidoPorTribunales"], .afirma, "puedeCobrarseEnLaViaEspecialDelArticulo426"⟩,
  ⟨Trabajo.art101, [.hecho "creditoPorSalariosNoPagadosOIndemnizacionPorTerminacionReconocidoPorTribunales"], .afirma, "creditoDePrimeraClaseEnJuiciosUniversales"⟩,
  ⟨Trabajo.art104, [.hecho "trabajadorQueSirveAlEstadoConRemuneracionDeterminadaEnPresupuestoPublico"], .exime, "sistemaDeSalariosMinimosDelCapitulo"⟩,
  ⟨Trabajo.art105, [.hecho "comisionNacionalDelSalario"], .afirma, "organismoTecnicoYConsultivoAdscritoAlMinisterioDeTrabajo"⟩,
  ⟨Trabajo.art105, [.hecho "comisionParitariaDeSalariosMinimos"], .afirma, "integradaPorDosPatronosIgualNumeroDeTrabajadoresYUnInspectorDeTrabajoQuePreside"⟩,
  ⟨Trabajo.art106, [.hecho "miembroDeComisionParitariaDeSalarioMinimo"], .requiere, "guatemaltecoNaturalYCiudadanoEnEjercicio"⟩,
  ⟨Trabajo.art106, [.hecho "miembroDeComisionParitariaDeSalarioMinimo", .minimo "edadEnAnios" 22], .requiere, "masDeVeintiunAniosDeEdad"⟩,
  ⟨Trabajo.art106, [.hecho "miembroDeComisionParitariaDeSalarioMinimo"], .requiere, "saberLeerYEscribir"⟩,
  ⟨Trabajo.art107, [.hecho "miembroDeComisionParitariaDeSalariosMinimos"], .afirma, "duraDosAniosEnElCargoYPuedeSerReelecto"⟩,
  ⟨Trabajo.art107, [.hecho "miembroDeComisionParitariaDeSalariosMinimos", .minimo "edadEnAniosParaExcusarse" 61], .exime, "desempenarElCargoObligatoriamente"⟩,
  ⟨Trabajo.art107, [.hecho "miembroDeComisionParitariaDeSalariosMinimos"], .derecho, "salarioMensualODietaPorSesion"⟩,
  ⟨Trabajo.art108, [.hecho "nombramientoDeLosIntegrantesDeComisionesParitarias", .maximo "diaDeEneroDelNombramiento" 20], .afirma, "nombramientoEnTiempoPorElMinisterioDeTrabajo"⟩,
  ⟨Trabajo.art108, [.hecho "eleccionDeIntegrantesDeComisionParitaria", .minimo "diasDePublicacionPreviaDeLaFechaDeEleccion" 8], .afirma, "publicacionConAnticipacionSuficiente"⟩,
  ⟨Trabajo.art109, [.hecho "comisionParitariaDeSalariosMinimos", .hecho "mitadMasUnoDeSusMiembros"], .afirma, "quorumLegal"⟩,
  ⟨Trabajo.art109, [.hecho "convocatoriaAComisionParitaria", .minimo "diasDeAnticipacionDeLaConvocatoria" 3], .requiere, "hacerseLaConvocatoriaPorEscritoPorElPresidente"⟩,
  ⟨Trabajo.art110, [.hecho "comisionParitariaDeSalariosMinimos"], .obliga, "recomendarRazonadamenteLosSalariosMinimosAlaComisionNacionalDelSalario"⟩,
  ⟨Trabajo.art112, [.hecho "informesDeTodasLasComisionesRecibidosPorLaComisionNacional", .maximo "diasParaRendirElDictamenRazonado" 15], .obliga, "comisionNacionalDelSalarioRendirDictamenAlMinisterio"⟩,
  ⟨Trabajo.art113, [.hecho "informesYDictamenesRecibidos"], .obliga, "organismoEjecutivoFijarAnualmenteLosSalariosMinimosPorAcuerdo"⟩,
  ⟨Trabajo.art114, [.hecho "solicitudDeFijacionDelInciso110c", .maximo "diasParaElevarElInformeALaComisionNacional" 30], .obliga, "comisionesElevarSusInformes"⟩,
  ⟨Trabajo.art118, [.hecho "jornadaOrdinariaEnTrabajoNiInsalubreNiPeligroso", .hecho "acuerdoEntrePatronoYTrabajadores", .maximo "horasDiariasDeAumentoDeLaJornada" 2], .permite, "aumentarLaJornadaOrdinaria"⟩,
  ⟨Trabajo.art118, [.hecho "aumentoDeLaJornadaOrdinaria", .hecho "excedeLosLimitesSemanalesDeLaJornada"], .prohibe, "hacerlo"⟩,
  ⟨Trabajo.art120, [.hecho "trabajadorPermanenteQueLaboraMenosDeLaJornadaSemanalPorLeyOAcuerdo"], .derecho, "salarioIntegroDeLaSemanaOrdinariaDiurna"⟩,
  ⟨Trabajo.art124, [.hecho "representanteDelPatronoOTrabajadorSinFiscalizacionOEnPuestoDeVigilancia"], .exime, "limitacionesDeLaJornadaDeTrabajo"⟩,
  ⟨Trabajo.art124, [.hecho "trabajadorExentoDeLasLimitacionesDeLaJornada", .minimo "horasDiariasDeTrabajoExigidas" 13], .prohibe, "obligarloATrabajar"⟩,
  ⟨Trabajo.art124, [.hecho "trabajadorExentoDeLasLimitacionesDeLaJornada", .hecho "horasQueExcedenElLimiteDeDoceHorasDiarias"], .obliga, "patronoPagarHorasExtraordinarias"⟩,
  ⟨Trabajo.art125, [.hecho "empresaDeTransportesComunicacionesOTrabajoContinuo"], .afirma, "organismoEjecutivoPrecisaLaAplicacionDelCapituloDeJornadaPorAcuerdo"⟩
]

end Guatemala
