import Guatemala.Textos.Penal

namespace Guatemala

/- Lote 33: Código Penal, arts. 101–125: extinción de la responsabilidad penal y de la pena,
   prescripción, responsabilidad civil y primeros delitos contra la vida. -/
def reglasLote33 : List Regla := [
  ⟨Penal.art101, [.hecho "muerteDelProcesadoODelCondenado"], .afirma, "responsabilidadPenalExtinguida"⟩,
  ⟨Penal.art101, [.hecho "amnistia"], .afirma, "responsabilidadPenalExtinguida"⟩,
  ⟨Penal.art101, [.hecho "perdonDelOfendidoPermitidoPorLaLey"], .afirma, "responsabilidadPenalExtinguida"⟩,
  ⟨Penal.art101, [.hecho "prescripcionDeLaAccionPenal"], .afirma, "responsabilidadPenalExtinguida"⟩,
  ⟨Penal.art101, [.hecho "cumplimientoDeLaPena"], .afirma, "responsabilidadPenalExtinguida"⟩,
  ⟨Penal.art102, [.hecho "indulto"], .afirma, "penaExtinguida"⟩,
  ⟨Penal.art102, [.hecho "prescripcionDeLaPena"], .afirma, "penaExtinguida"⟩,
  ⟨Penal.art103, [.hecho "muerteDelCondenado"], .afirma, "penaPecuniariaPendienteExtinguida"⟩,
  ⟨Penal.art104, [.hecho "amnistia"], .afirma, "extingueLaPenaYTodosSusEfectos"⟩,
  ⟨Penal.art105, [.hecho "indulto"], .afirma, "extingueSoloLaPenaPrincipal"⟩,
  ⟨Penal.art106, [.hecho "perdonDelOfendido", .hecho "delitoPerseguibleSoloPorDenunciaOQuerella"], .afirma, "extingueLaResponsabilidadPenalYLaPena"⟩,
  ⟨Penal.art106, [.hecho "perdonOtorgadoPorRepresentantesDeMenorOIncapacitado"], .permite, "tribunalRechazarLaEficaciaDelPerdon"⟩,
  ⟨Penal.art107, [.hecho "delitoConPenaDeMuerte"], .afirma, "prescribeAlosVeinticincoAnios"⟩,
  ⟨Penal.art107, [.hecho "delitoPenadoConMulta"], .afirma, "prescribeACincoAnios"⟩,
  ⟨Penal.art107, [.hecho "falta"], .afirma, "prescribeASeisMeses"⟩,
  ⟨Penal.art107, [.hecho "delitoConPenaDePrision"], .afirma, "prescribeAlMaximoDeLaPenaMasUnaTerceraConTopeDeVeinteAniosYMinimoDeTres"⟩,
  ⟨Penal.art108, [.hecho "delitoConsumado"], .afirma, "prescripcionDesdeElDiaDeLaConsumacion"⟩,
  ⟨Penal.art108, [.hecho "tentativa"], .afirma, "prescripcionDesdeElDiaQueSeSuspendioLaEjecucion"⟩,
  ⟨Penal.art108, [.hecho "delitoContinuado"], .afirma, "prescripcionDesdeElUltimoHecho"⟩,
  ⟨Penal.art108, [.hecho "delitoPermanente"], .afirma, "prescripcionDesdeQueCesaronSusEfectos"⟩,
  ⟨Penal.art109, [.hecho "inicioDeProcesoContraElImputado"], .afirma, "prescripcionInterrumpida"⟩,
  ⟨Penal.art109, [.hecho "imputadoCometeOtroDelito"], .afirma, "prescripcionInterrumpida"⟩,
  ⟨Penal.art110, [.hecho "penaImpuestaPorSentenciaFirme"], .afirma, "prescribeAlDobleDeLaPenaConTopeDeTreintaAnios"⟩,
  ⟨Penal.art111, [.hecho "prescripcionDeLaPena", .hecho "nuevoDelito"], .afirma, "prescripcionInterrumpidaSinEfectoElTiempoTranscurrido"⟩,
  ⟨Penal.art111, [.hecho "prescripcionDeLaPena", .hecho "reoSePresentaOEsHabido"], .afirma, "prescripcionInterrumpidaSinEfectoElTiempoTranscurrido"⟩,
  ⟨Penal.art112, [.hecho "responsablePenalmenteDeDelitoOFalta"], .afirma, "responsableTambienCivilmente"⟩,
  ⟨Penal.art113, [.hecho "dosOMasResponsablesCiviles"], .requiere, "tribunalSenalaCuotaPorCadaUno"⟩,
  ⟨Penal.art113, [.hecho "autoresYComplices"], .afirma, "responsablesSolidariamenteEntreSi"⟩,
  ⟨Penal.art114, [.hecho "beneficioEconomicoDeLosEfectosDeUnDelito", .negativo "participeEnLaEjecucion"], .afirma, "respondeCivilmenteHastaElTantoQueLucro"⟩,
  ⟨Penal.art115, [.hecho "responsabilidadCivilDerivadaDeDelito"], .afirma, "transmisibleALosHerederosDelResponsable"⟩,
  ⟨Penal.art115, [.hecho "accionCivilDerivadaDeDelito"], .afirma, "transmisibleALosHerederosDelPerjudicado"⟩,
  ⟨Penal.art116, [.hecho "inimputableQueCausaDanios"], .obliga, "responderConSusBienes"⟩,
  ⟨Penal.art116, [.hecho "inimputableInsolvente", .negativo "demuestraQueNoHuboDescuidoNiNegligenciaEnLaVigilancia"], .afirma, "respondeSubsidiariamenteQuienTieneLaGuarda"⟩,
  ⟨Penal.art117, [.hecho "estadoDeNecesidad"], .afirma, "responsabilidadCivilDistribuidaEntreLosBeneficiados"⟩,
  ⟨Penal.art118, [.hecho "inculpabilidadPorMiedoOFuerza"], .afirma, "responsablesCivilmenteQuienesProdujeronElMiedoOLaFuerza"⟩,
  ⟨Penal.art119, [.hecho "responsabilidadCivilPorDelito"], .afirma, "comprendeRestitucionReparacionEIndemnizacion"⟩,
  ⟨Penal.art120, [.hecho "restitucionDeLaCosa", .hecho "cosaEnPoderDeTerceroQueLaAdquirioLegalmente"], .afirma, "restitucionAunEnPoderDelTerceroSalvoRepetir"⟩,
  ⟨Penal.art120, [.hecho "cosaIrreivindicableDePoderDelTercero"], .niega, "restitucionDeLaMismaCosa"⟩,
  ⟨Penal.art122, [.hecho "materiaNoPrevistaEnElTituloDeResponsabilidadCivil"], .afirma, "seAplicaElCodigoCivilYElProcesalCivil"⟩,
  ⟨Penal.art123, [.hecho "homicidio"], .afirma, "prisionDeQuinceACuarentaAnios"⟩,
  ⟨Penal.art124, [.hecho "homicidioEnEstadoDeEmocionViolenta"], .afirma, "prisionDeDosAOchoAnios"⟩,
  ⟨Penal.art125, [.hecho "rinaTumultuariaConMuerte", .hecho "constanLosAutoresDeLesionesGraves"], .afirma, "prisionDeSeisADoceAnios"⟩,
  ⟨Penal.art125, [.hecho "rinaTumultuariaConMuerte", .negativo "constanLosAutoresDeLesionesGraves"], .afirma, "prisionDeDosASeisAniosATodosLosParticipes"⟩
]

end Guatemala
