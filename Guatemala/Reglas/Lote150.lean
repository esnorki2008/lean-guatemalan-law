import Guatemala.Textos.Mineria

namespace Guatemala

/- Lote 150: Ley de Minería (Decreto 48-97), arts. 1–93 seleccionados: licencias, áreas de interés
   minero, caducidad, sanciones en unidades, regalías, servidumbres y exoneraciones. -/
def reglasLote150 : List Regla := [
  ⟨Mineria.art2, [.hecho "ministerioDeEnergiaYMinas"], .afirma, "formulaYCoordinaPoliticasDelSectorMinero"⟩,
  ⟨Mineria.art4, [.hecho "petroleoYCarburosDeHidrogeno"], .exime, "aplicacionDeLaLeyDeMineria"⟩,
  ⟨Mineria.art7, [.hecho "operacionesMineras"], .afirma, "utilidadYNecesidadPublica"⟩,
  ⟨Mineria.art8, [.hecho "yacimientoEnElTerritorioNacional"], .afirma, "bienDelEstadoInalienableEImprescriptible"⟩,
  ⟨Mineria.art9, [.hecho "personaNacionalOExtranjera", .hecho "cumplimientoDeLaLey"], .permite, "serTitularDeDerechosMineros"⟩,
  ⟨Mineria.art13, [.hecho "areaDeDerechoMinero"], .afirma, "seMideEnKilometrosCuadrados"⟩,
  ⟨Mineria.art21, [.hecho "licenciaDeReconocimiento", .intervalo "kilometrosCuadradosDeArea" 500 3000], .afirma, "poligonoCerradoDelAreaDeReconocimiento"⟩,
  ⟨Mineria.art24, [.hecho "licenciaDeExploracion", .maximo "kilometrosCuadradosDeArea" 100], .afirma, "poligonoCerradoDelAreaDeExploracion"⟩,
  ⟨Mineria.art27, [.hecho "licenciaDeExplotacion"], .afirma, "facultadExclusivaDeExplotarLosYacimientosOtorgados"⟩,
  ⟨Mineria.art32, [.hecho "zonaConPotencialMinero", .hecho "dictamenPrevioDeLaDireccion"], .permite, "ministerioDeclararAreaEspecialDeInteresMinero"⟩,
  ⟨Mineria.art37, [.hecho "convocatoriaDesierta"], .permite, "ministerioRealizarTrabajosDeEvaluacionPorHastaTresAnos"⟩,
  ⟨Mineria.art37, [.hecho "convocatoriaDesierta", .maximo "mesesParaIniciarTrabajos" 12], .obliga, "iniciarTrabajosDeEvaluacion"⟩,
  ⟨Mineria.art40, [.hecho "cuestionesAdministrativasDeOperacionesMineras"], .afirma, "lasResuelveElMinisterioYLaDireccion"⟩,
  ⟨Mineria.art46, [.hecho "personaPerjudicadaPorSolicitudDeDerechoMinero"], .permite, "oponerseAntesDeLaResolucionDeOtorgamiento"⟩,
  ⟨Mineria.art50, [.hecho "derechoMineroOtorgadoSinLlenarRequisitos"], .afirma, "insubsistente"⟩,
  ⟨Mineria.art52, [.hecho "solicitudDeSuspensionPorTitularDeExplotacion", .maximo "anosDeSuspension" 2], .permite, "autorizarElPermisoDeSuspension"⟩,
  ⟨Mineria.art53, [.hecho "licenciaDeReconocimientoSinTrabajosDeCampo", .minimo "diasSinIniciarTrabajos" 31], .afirma, "caducidadDelDerechoMinero"⟩,
  ⟨Mineria.art53, [.hecho "licenciaDeExploracionSinTrabajosDeCampo", .minimo "diasSinIniciarTrabajos" 91], .afirma, "caducidadDelDerechoMinero"⟩,
  ⟨Mineria.art53, [.hecho "licenciaDeExplotacionSinIniciarTrabajos", .minimo "mesesSinIniciarTrabajos" 13], .afirma, "caducidadDelDerechoMinero"⟩,
  ⟨Mineria.art53, [.hecho "licenciaDeExplotacionConMineralesDispuestosSinAutorizacion"], .afirma, "caducidadDelDerechoMinero"⟩,
  ⟨Mineria.art53, [.hecho "licenciaDeExplotacionConActividadesSuspendidas", .minimo "anosDeSuspension" 3], .afirma, "caducidadDelDerechoMinero"⟩,
  ⟨Mineria.art55, [.hecho "declaracionDeInsubsistenciaCaducidadOExtincion"], .afirma, "sinPerjuicioDeResponsabilidadesYConCancelacionDeRegistros"⟩,
  ⟨Mineria.art56, [.hecho "direccionGeneralDeMineria"], .afirma, "supervisaInspeccionaEImponeSanciones"⟩,
  ⟨Mineria.art57, [.hecho "presentacionExtemporaneaDeInformes", .intervalo "unidadesDeMulta" 3 3], .afirma, "multaDeTresUnidades"⟩,
  ⟨Mineria.art57, [.hecho "omisionDeInformes", .intervalo "unidadesDeMulta" 6 6], .afirma, "multaDeSeisUnidades"⟩,
  ⟨Mineria.art57, [.hecho "presentacionIncompletaDeInformes", .intervalo "unidadesDeMulta" 3 3], .afirma, "multaDeTresUnidades"⟩,
  ⟨Mineria.art57, [.hecho "comercializacionOCompraDeMineralesDeExplotacionesIlegales", .intervalo "unidadesDeMulta" 100 1000], .afirma, "multaDeCienAMilUnidades"⟩,
  ⟨Mineria.art57, [.hecho "otraInfraccionNoContemplada", .intervalo "unidadesDeMulta" 5 100], .afirma, "multaDeCincoACienUnidades"⟩,
  ⟨Mineria.art59, [.hecho "resolucionDelMinisterioODeLaDireccion"], .permite, "recursosDeLaLeyDeLoContenciosoAdministrativo"⟩,
  ⟨Mineria.art60, [.hecho "canonesYMultasDeLaLey"], .afirma, "fondosPrivativosDeLaDireccion"⟩,
  ⟨Mineria.art61, [.hecho "titularDeLicenciaDeExplotacion"], .obliga, "pagarRegaliasAlEstadoYALasMunicipalidades"⟩,
  ⟨Mineria.art62, [.hecho "regalias"], .afirma, "seDeterminanPorDeclaracionJuradaDelVolumenComercializado"⟩,
  ⟨Mineria.art65, [.hecho "incumplimientoDeObligacionesDeLaLey"], .afirma, "cobroEjecutivoSinPerjuicioDeResponsabilidadesPenales"⟩,
  ⟨Mineria.art67, [.hecho "valorDeLaUnidad", .intervalo "quetzalesPorUnidad" 100 1000], .afirma, "valorDeLaUnidadFijadoPorAcuerdoMinisterial"⟩,
  ⟨Mineria.art71, [.hecho "titularDeDerechoMinero", .negativo "afectaOtrosDerechosPermanentes"], .permite, "usarYAprovecharRacionalmenteLasAguas"⟩,
  ⟨Mineria.art73, [.hecho "servidumbreEnPredioDeDominioPublico"], .requiere, "convenioConLasAutoridadesCorrespondientes"⟩,
  ⟨Mineria.art78, [.hecho "propietarioNoAceptaLaServidumbre"], .requiere, "actaNotarialYAcudirAJuezCivil"⟩,
  ⟨Mineria.art79, [.hecho "resolucionQueDeclaraServidumbre", .maximo "diasParaOtorgarEscritura" 5], .obliga, "propietarioOtorgarLaEscrituraPublica"⟩,
  ⟨Mineria.art81, [.hecho "operacionesMineras"], .obliga, "evitarElDesperdicioYLasPracticasRuinosas"⟩,
  ⟨Mineria.art84, [.hecho "areaQueAfectaAPersonasYBienes"], .prohibe, "operacionesMineras"⟩,
  ⟨Mineria.art86, [.hecho "titularDeDerechoMinero"], .exime, "tasasYDerechosArancelariosDeImportacionDeInsumosYMaquinaria"⟩,
  ⟨Mineria.art87, [.hecho "solicitudDeExoneracion", .maximo "diasParaResolver" 45], .obliga, "ministerioDeFinanzasResolver"⟩,
  ⟨Mineria.art90, [.hecho "derechoMineroAnterior"], .afirma, "noSePierdenLosDerechosAdquiridos"⟩,
  ⟨Mineria.art93, [.hecho "reglamentoDeLaLeyDeMineria", .maximo "diasDePlazo" 60], .obliga, "organismoEjecutivoEmitirElReglamento"⟩
]

end Guatemala
