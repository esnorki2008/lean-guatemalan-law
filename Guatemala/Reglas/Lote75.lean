import Guatemala.Textos.Trabajo

namespace Guatemala

/- Lote 75: Código de Trabajo, arts. 381–431: conciliación y arbitraje en conflictos colectivos,
   calificación de huelga y paro, sentencia arbitral, ejecución, faltas de trabajo, recurso de
   responsabilidad. Multas en quetzales; plazos en la unidad de la clave. -/
def reglasLote75 : List Regla := [
  ⟨Trabajo.art382, [.hecho "pliegoDePeticionesRecibidoPorElJuez", .maximo "horasParaFormarElTribunalDeConciliacion" 12], .obliga, "juezFormarElTribunalDeConciliacion"⟩,
  ⟨Trabajo.art382, [.hecho "partesEmplazadasPorElJuez", .maximo "horasParaNombrarSuDelegacion" 24], .obliga, "nombrarDelegacionAnaloga"⟩,
  ⟨Trabajo.art384, [.hecho "tribunalDeConciliacionConstituido", .maximo "horasParaLaPrimeraComparecencia" 36], .obliga, "convocarAAmbasDelegaciones"⟩,
  ⟨Trabajo.art385, [.hecho "delegadosDeCadaParte"], .obliga, "responderConPrecisionYAmplitudAlTribunalDeConciliacion"⟩,
  ⟨Trabajo.art386, [.hecho "arregloEnConciliacion"], .afirma, "terminaLaControversiaYLasPartesQuedanObligadasAFirmarYCumplir"⟩,
  ⟨Trabajo.art386, [.hecho "patronoRebeldeACumplirElConvenio", .intervalo "multaEnQuetzalesAlPatronoPorIncumplirConvenio" 500 1000], .afirma, "multa"⟩,
  ⟨Trabajo.art386, [.hecho "trabajadorRebeldeACumplirElConvenio", .intervalo "multaEnQuetzalesAlTrabajadorPorIncumplirConvenio" 10 50], .afirma, "multa"⟩,
  ⟨Trabajo.art386, [.hecho "convenioDeConciliacion", .negativo "plazoEstipulado"], .afirma, "obligatorioPorUnAnio"⟩,
  ⟨Trabajo.art388, [.hecho "delegadoCitadoQueNoAsiste"], .afirma, "tribunalLoHaceTraerPorLaPolicia"⟩,
  ⟨Trabajo.art389, [.hecho "conciliacionAgotadaSinAcuerdoNiArbitraje"], .obliga, "tribunalLevantarInformeYRemitirCopiaALaInspeccionGeneralDeTrabajo"⟩,
  ⟨Trabajo.art390, [.hecho "informeODeConvenioDelTribunalDeConciliacion"], .requiere, "firmaDeTodosLosMiembrosYDelSecretario"⟩,
  ⟨Trabajo.art391, [.hecho "delegadosConvienenArbitraje"], .afirma, "lasActuacionesDeConciliacionSirvenDeBaseAlJuicioArbitral"⟩,
  ⟨Trabajo.art392, [.hecho "tribunalDeConciliacionLegalmenteConstituido"], .prohibe, "anularSusActuacionesPorIncompetenciaNiAdmitirRecusacionesOExcepciones"⟩,
  ⟨Trabajo.art393, [.hecho "procedimientoDeConciliacion", .minimo "diasDesdeLaRecepcionDelPliego" 16], .prohibe, "prolongarse"⟩,
  ⟨Trabajo.art394, [.hecho "fracasoDeLaConciliacionSinArbitraje", .maximo "horasParaPedirLaCalificacionDelMovimiento" 24], .permite, "pedirAlJuezPronunciarseSobreLaLegalidadDelMovimiento"⟩,
  ⟨Trabajo.art394, [.hecho "autoDeCalificacionDeLegalidad"], .obliga, "consultarseALaSalaDeApelacionesQueResuelveEnCuarentaYOchoHoras"⟩,
  ⟨Trabajo.art395, [.hecho "trabajadoresConHuelgaCalificadaLegal", .maximo "diasParaDeclararLaHuelga" 20], .permite, "declararLaHuelga"⟩,
  ⟨Trabajo.art395, [.hecho "trabajadoresQueNoDeclaranLaHuelgaEnVeinteDias", .minimo "diasTranscurridosSinDeclararHuelga" 21], .obliga, "acudirAlArbitrajeObligatorio"⟩,
  ⟨Trabajo.art395, [.hecho "patronosConParoCalificadoLegal", .maximo "diasParaDeclararElParo" 3], .permite, "declararElParo"⟩,
  ⟨Trabajo.art397, [.hecho "partesAcuerdanArbitrajeAntesODespuesDeLaConciliacion"], .afirma, "arbitrajePotestativo"⟩,
  ⟨Trabajo.art397, [.hecho "huelgaOParoCalificadosLegalesSinRealizarseEnElTermino"], .afirma, "arbitrajeObligatorio"⟩,
  ⟨Trabajo.art398, [.hecho "arbitrajePotestativo"], .requiere, "someterPorEscritoLosMotivosDeLaDivergenciaYDesignarTresDelegadosPorParte"⟩,
  ⟨Trabajo.art399, [.hecho "tramitesDeArbitrajeLlenados", .maximo "horasParaIntegrarElTribunalDeArbitraje" 24], .obliga, "juezIntegrarElTribunal"⟩,
  ⟨Trabajo.art401, [.hecho "tribunalDeArbitrajeConImpedimentosResueltos", .maximo "diasParaDictarSentenciaArbitral" 15], .obliga, "dictarSentencia"⟩,
  ⟨Trabajo.art401, [.hecho "tribunalDeArbitrajeDuranteElLapsoParaSentenciar"], .niega, "admitirRecursosContraSusAutosOProvidencias"⟩,
  ⟨Trabajo.art404, [.hecho "apelacionDeFalloArbitral", .maximo "diasDesdeLaNotificacionDelFallo" 3], .permite, "interponerse"⟩,
  ⟨Trabajo.art404, [.hecho "apelacionDeFalloArbitralElevadaALaSala", .maximo "diasParaLaSentenciaDefinitivaDeLaSala" 7], .obliga, "salaDictarSentenciaDefinitiva"⟩,
  ⟨Trabajo.art405, [.hecho "sentenciaArbitral", .minimo "aniosDeObligatoriedadDelFallo" 1], .afirma, "obligatoriaParaLasPartesPorElPlazoQueDeterminaNoInferiorAUnAnio"⟩,
  ⟨Trabajo.art406, [.hecho "patronoQueIncumpleElFalloArbitral", .intervalo "multaEnQuetzalesAlPatronoPorIncumplirElLaudo" 500 2000], .afirma, "multa"⟩,
  ⟨Trabajo.art406, [.hecho "trabajadorQueIncumpleElFalloArbitral", .intervalo "multaEnQuetzalesAlTrabajadorPorIncumplirElLaudo" 25 100], .afirma, "multa"⟩,
  ⟨Trabajo.art407, [.hecho "falloArbitralSinIncumplimiento"], .prohibe, "plantearConflictosColectivosSobreLasMateriasQueLoOriginaron"⟩,
  ⟨Trabajo.art408, [.hecho "falloArbitral"], .obliga, "enviarCopiaAutorizadaALaInspeccionGeneralDeTrabajo"⟩,
  ⟨Trabajo.art412, [.hecho "tribunalDeConciliacionYArbitraje"], .afirma, "apreciaLasPruebasSegunSuLealSaberYEntenderSinReglasDelDerechoComun"⟩,
  ⟨Trabajo.art414, [.hecho "igssNiegaFormalmenteYEnDefinitivaUnBeneficio"], .afirma, "seDemandaPorElProcedimientoDelJuicioOrdinarioDeTrabajo"⟩,
  ⟨Trabajo.art415, [.hecho "inspeccionGeneralDeTrabajo"], .afirma, "accionDirectaParaPromoverYResolverAccionesContraLasFaltas"⟩,
  ⟨Trabajo.art416, [.hecho "autoridadJudicialPoliticaODeTrabajoQueConoceUnaInfraccion"], .obliga, "denunciarlaSinIncurrirEnResponsabilidad"⟩,
  ⟨Trabajo.art423, [.hecho "sancionPorFaltaDeTrabajo", .hecho "insolvenciaDelSancionado"], .afirma, "seConvierteEnPrisionSimple"⟩,
  ⟨Trabajo.art424, [.hecho "sentenciaFirmeEnMateriaDeFaltas"], .prohibe, "darlePublicidadEnElOrganoDeLosTribunalesDeTrabajo"⟩,
  ⟨Trabajo.art425, [.hecho "sentenciaDeLosTribunalesDeTrabajo"], .afirma, "laEjecutaElJuezQueLaDictoEnPrimeraInstancia"⟩,
  ⟨Trabajo.art426, [.hecho "prestacionesReconocidasEnJuicioOSentenciaFirme", .maximo "diasDesdeLaNotificacionDeLaEjecutoria" 3], .obliga, "juezPracticarDeOficioLaLiquidacion"⟩,
  ⟨Trabajo.art426, [.hecho "liquidacionConErrorDeCalculo", .maximo "horasDesdeLaNotificacionDeLaLiquidacion" 24], .permite, "interponerRecursoDeRectificacion"⟩,
  ⟨Trabajo.art427, [.hecho "obligadoQueEnajenaSusBienesQuedandoInsolventeParaLaEjecucion"], .afirma, "autorDelDelitoDeAlzamiento"⟩,
  ⟨Trabajo.art428, [.hecho "casoNoPrevistoEnElCapituloDeEjecucion"], .afirma, "juezSigueAnalogicamenteElProcedimientoEjecutivo"⟩,
  ⟨Trabajo.art429, [.hecho "juezOMagistradoQueRetrasaSinMotivoSuficienteLaAdministracionDeJusticia"], .afirma, "procedeElRecursoDeResponsabilidad"⟩
]

end Guatemala
