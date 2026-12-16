import Guatemala.Textos.Constitucion

namespace Guatemala

/- Lote 216: Constitución Política de la República, derechos sociales mínimos del trabajo
   (art. 102), nacionalidad y organización del Estado: Congreso, Ejecutivo y Judicial
   (arts. 102 y 144 a 209). Solo plazos, cantidades y mandatos expresos. -/
def reglasLote216 : List Regla := [
  ⟨Constitucion.art102, [.hecho "trabajoDiurno", .maximo "horasDiariasDeJornadaOrdinaria" 8, .maximo "horasSemanalesDeJornadaOrdinaria" 44], .afirma, "jornadaOrdinariaDiurnaConforme"⟩,
  ⟨Constitucion.art102, [.hecho "trabajoNocturno", .maximo "horasDiariasDeJornadaOrdinaria" 6, .maximo "horasSemanalesDeJornadaOrdinaria" 36], .afirma, "jornadaOrdinariaNocturnaConforme"⟩,
  ⟨Constitucion.art102, [.hecho "trabajadorConJornadaMenorALaOrdinariaPorLeyCostumbreOAcuerdo"], .derecho, "percibirIntegroElSalarioSemanal"⟩,
  ⟨Constitucion.art102, [.hecho "semanaOrdinariaDeTrabajoOSeisDiasConsecutivos"], .derecho, "unDiaDeDescansoRemunerado"⟩,
  ⟨Constitucion.art102, [.hecho "anoDeServiciosContinuos", .negativo "empresaAgropecuaria"], .derecho, "quinceDiasHabilesDeVacacionesPagadas"⟩,
  ⟨Constitucion.art102, [.hecho "anoDeServiciosContinuosEnEmpresaAgropecuaria"], .derecho, "diezDiasHabilesDeVacacionesPagadas"⟩,
  ⟨Constitucion.art102, [.hecho "trabajadorConAnoDeServiciosInterrumpidoAnteriorAlOtorgamiento", .minimo "porcentajeDelSalarioMensualDeAguinaldo" 100], .afirma, "aguinaldoConforme"⟩,
  ⟨Constitucion.art102, [.hecho "trabajadorConMenosDeUnAnoDeServicios"], .derecho, "aguinaldoProporcionalAlTiempoLaborado"⟩,
  ⟨Constitucion.art102, [.hecho "madreTrabajadora", .minimo "diasDeDescansoAntesDelParto" 30, .minimo "diasDeDescansoDespuesDelParto" 45, .minimo "porcentajeDelSalarioDuranteElDescanso" 100], .afirma, "descansoDeMaternidadConforme"⟩,
  ⟨Constitucion.art102, [.hecho "madreEnPeriodoDeLactancia"], .derecho, "dosPeriodosDeDescansoExtraordinariosDentroDeLaJornada"⟩,
  ⟨Constitucion.art102, [.hecho "menorDeCatorceAnos", .negativo "excepcionEstablecidaEnLaLey"], .prohibe, "ocuparloEnCualquierClaseDeTrabajo"⟩,
  ⟨Constitucion.art102, [.hecho "mujerTrabajadora"], .prohibe, "establecerDiferenciasEntreCasadasYSolteras"⟩,
  ⟨Constitucion.art144, [.hecho "nacidoEnElTerritorioNavesOAeronavesGuatemaltecas"], .afirma, "guatemaltecoDeOrigen"⟩,
  ⟨Constitucion.art144, [.hecho "hijoDePadreOMadreGuatemaltecosNacidoEnElExtranjero"], .afirma, "guatemaltecoDeOrigen"⟩,
  ⟨Constitucion.art144, [.hecho "guatemaltecoDeOrigen"], .prohibe, "privarloDeSuNacionalidad"⟩,
  ⟨Constitucion.art147, [.hecho "guatemaltecoMayorDeDieciochoAnos"], .afirma, "ciudadano"⟩,
  ⟨Constitucion.art152, [.hecho "personaSectorDelPuebloFuerzaArmadaOPolitica"], .prohibe, "arrogarseElEjercicioDelPoderPublico"⟩,
  ⟨Constitucion.art154, [.hecho "funcionarioOEmpleadoPublico"], .requiere, "juramentoDeFidelidadALaConstitucionAntesDeEjercer"⟩,
  ⟨Constitucion.art155, [.hecho "funcionarioQueInfringeLaLeyEnPerjuicioDeParticulares", .maximo "anosDePrescripcionDeLaResponsabilidadCivil" 20], .afirma, "estadoSolidariamenteResponsableDeLosDanos"⟩,
  ⟨Constitucion.art156, [.hecho "ordenManifiestamenteIlegalOQueImplicaDelito"], .exime, "obligacionDeCumplirla"⟩,
  ⟨Constitucion.art157, [.hecho "congresoDeLaRepublica", .intervalo "anosDelPeriodoDeLosDiputados" 4 4], .afirma, "periodoDeCuatroAnos"⟩,
  ⟨Constitucion.art158, [.hecho "sesionesOrdinariasDelCongreso"], .afirma, "catorceDeEneroAQuinceDeMayoYPrimeroDeAgostoATreintaDeNoviembre"⟩,
  ⟨Constitucion.art159, [.hecho "resolucionDelCongreso", .negativo "leyExigeNumeroEspecial"], .requiere, "mayoriaAbsolutaDeLosMiembros"⟩,
  ⟨Constitucion.art161, [.hecho "diputadoElectoSinDeclaratoriaDeFormacionDeCausa", .negativo "flagranteDelito"], .prohibe, "detenerloOJuzgarlo"⟩,
  ⟨Constitucion.art162, [.hecho "candidatoADiputado"], .requiere, "guatemaltecoDeOrigenEnEjercicioDeSusDerechosCiudadanos"⟩,
  ⟨Constitucion.art166, [.hecho "interpelacionAMinistro", .minimo "horasDeAnticipacionDeLasPreguntasBasicas" 48], .afirma, "interpelacionConforme"⟩,
  ⟨Constitucion.art167, [.hecho "ministroInterpelado"], .prohibe, "ausentarseDelPaisOExcusarseDeResponder"⟩,
  ⟨Constitucion.art169, [.hecho "tribunalSupremoElectoralNoConvocoEnLaFechaDeLey"], .obliga, "congresoOComisionPermanenteConvocarSinDemoraAElecciones"⟩,
  ⟨Constitucion.art172, [.hecho "tratadoSobreEjercitosExtranjerosBasesMilitaresOSeguridadDelEstado", .minimo "votosDeDosTercerasPartesDelTotalDeDiputados" 1], .requiere, "aprobacionAntesDeLaRatificacion"⟩,
  ⟨Constitucion.art175, [.hecho "leyQueVioleLaConstitucion"], .afirma, "nulaIpsoJure"⟩,
  ⟨Constitucion.art176, [.hecho "proyectoDeLey", .negativo "urgenciaNacionalPorDosTerceras"], .requiere, "discusionEnTresSesionesEnDiasDistintos"⟩,
  ⟨Constitucion.art177, [.hecho "proyectoAprobado", .maximo "diasParaEnviarloAlEjecutivo" 10], .obliga, "juntaDirectivaEnviarloAlEjecutivoParaSancion"⟩,
  ⟨Constitucion.art178, [.hecho "decretoRecibidoPorElEjecutivo", .maximo "diasParaElVeto" 15], .permite, "presidenteDevolverloAlCongresoConObservaciones"⟩,
  ⟨Constitucion.art178, [.hecho "ejecutivoNoDevuelveElDecretoEnQuinceDias"], .afirma, "seTienePorSancionado"⟩,
  ⟨Constitucion.art178, [.hecho "vetoDeUnaLey"], .prohibe, "vetoParcial"⟩,
  ⟨Constitucion.art179, [.hecho "congresoRechazaElVetoPorDosTerceras"], .obliga, "ejecutivoSancionarYPromulgarEnOchoDias"⟩,
  ⟨Constitucion.art180, [.hecho "leyPublicadaEnElDiarioOficial", .negativo "leyAmpliaORestringeElPlazo"], .afirma, "empiezaARegirOchoDiasDespues"⟩,
  ⟨Constitucion.art184, [.hecho "presidenteYVicepresidenteElectos", .intervalo "anosDelPeriodoPresidencial" 4 4], .afirma, "periodoImprorrogableDeCuatroAnos"⟩,
  ⟨Constitucion.art184, [.hecho "ningunCandidatoConMayoriaAbsoluta", .intervalo "diasParaLaSegundaElecciones" 45 60], .obliga, "segundaEleccionEntrePrimerasDosMayoriasRelativas"⟩,
  ⟨Constitucion.art185, [.hecho "candidatoAPresidenteOVicepresidente", .minimo "anosDeEdad" 40], .requiere, "guatemaltecoDeOrigenCiudadanoEnEjercicio"⟩,
  ⟨Constitucion.art187, [.hecho "personaQueEjercioLaPresidenciaPorEleccionPopularOMasDeDosAnosEnSustitucion"], .prohibe, "volverADesempenarElCargo"⟩,
  ⟨Constitucion.art189, [.hecho "faltaAbsolutaDelPresidente"], .afirma, "vicepresidenteLoSustituyeHastaTerminarElPeriodo"⟩,
  ⟨Constitucion.art196, [.hecho "ministroDeEstado", .minimo "anosDeEdad" 30], .requiere, "guatemaltecoEnGoceDeDerechosCiudadanos"⟩,
  ⟨Constitucion.art198, [.hecho "memoriaAnualDeMinisterio", .maximo "diaDeFebreroParaPresentarlaAlCongreso" 10], .obliga, "ministrosPresentarLaMemoriaYEjecucionPresupuestaria"⟩,
  ⟨Constitucion.art203, [.hecho "magistradoOJuez"], .afirma, "independienteYSoloSujetoALaConstitucionYLasLeyes"⟩,
  ⟨Constitucion.art204, [.hecho "resolucionOSentenciaDeTribunalDeJusticia"], .obliga, "observarQueLaConstitucionPrevaleceSobreCualquierLeyOTratado"⟩,
  ⟨Constitucion.art207, [.hecho "magistradoOJuez"], .requiere, "guatemaltecoDeOrigenHonorableCiudadanoYAbogadoColegiado"⟩,
  ⟨Constitucion.art208, [.hecho "magistradoOJuezDePrimeraInstancia", .intervalo "anosDeFunciones" 5 5], .afirma, "periodoDeCincoAnos"⟩,
  ⟨Constitucion.art209, [.hecho "nombramientoDeJuecesSecretariosYPersonalAuxiliar"], .afirma, "correspondeALaCorteSupremaDeJusticia"⟩
]

end Guatemala
