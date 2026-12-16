import Guatemala.Textos.Narcoactividad

namespace Guatemala

/- Lote 192: Ley contra la Narcoactividad (Decreto 48-92), artículos restantes con reglas
   explícitas: uso legal, autoría y complicidad, revocación, responsabilidad civil, procedimiento,
   improcedencia de beneficios, asistencia mutua, extradición y Comisión contra las Adicciones. -/
def reglasLote192 : List Regla := [
  ⟨Narcoactividad.art3, [.hecho "personaLegalmenteFacultada", .hecho "tratamientoMedicoAnalisisOInvestigacionCientifica"], .permite, "importarProducirPoseerYUsarDrogasEnCantidadesEstrictamenteNecesarias"⟩,
  ⟨Narcoactividad.art3, [.hecho "ventaDeDrogaEnCentroDeComercializacionParaParticulares"], .requiere, "recetaMedica"⟩,
  ⟨Narcoactividad.art5, [.hecho "estado"], .obliga, "procurarRecursosParaLaRehabilitacionDeLosAdictos"⟩,
  ⟨Narcoactividad.art9, [.hecho "personaFisicaQueTomaParteEnLaEjecucionDelHecho"], .afirma, "autorDelDelitoDeNarcoactividad"⟩,
  ⟨Narcoactividad.art9, [.hecho "superiorJerarquicoQueDeterminaASubordinadoConOrdenesGenericasProhibidas"], .afirma, "autorDelDelitoDeNarcoactividad"⟩,
  ⟨Narcoactividad.art10, [.hecho "actoDeOrganoRegularDePersonaJuridica", .hecho "dentroDelGiroNormalOAparenteDeSusNegocios"], .afirma, "delitoImputableALaPersonaJuridica"⟩,
  ⟨Narcoactividad.art11, [.hecho "auxilioVoluntarioQueNoReuneCaracteristicasDeAutor"], .afirma, "complice"⟩,
  ⟨Narcoactividad.art17, [.hecho "condenadoSeApartaInjustificadamenteDeLasReglasDeConducta"], .afirma, "seRevocaLaSuspensionYCumpleElRestoDeLaPena"⟩,
  ⟨Narcoactividad.art17, [.hecho "condenadoCometeDelitoDolosoEnElPlazoDePrueba"], .afirma, "seRevocaLaSuspensionYCumpleElRestoDeLaPena"⟩,
  ⟨Narcoactividad.art27, [.hecho "personaConBeneficiosEconomicosDelDelito", .negativo "notoriaBuenaFe"], .afirma, "respondeCivilmenteHastaElMontoLucrado"⟩,
  ⟨Narcoactividad.art28, [.hecho "reparacionDelDanoCausadoALaSociedad"], .afirma, "preferenciaSobreCualquierOtraDeudaYSobreLaMulta"⟩,
  ⟨Narcoactividad.art30, [.hecho "responsabilidadCivilDelDelito"], .afirma, "seTransmiteALosHerederosHastaElMontoDeLaHerencia"⟩,
  ⟨Narcoactividad.art31, [.hecho "ministerioPublico"], .obliga, "ejercerLaAccionCivilConjuntamenteConLaPenal"⟩,
  ⟨Narcoactividad.art32, [.hecho "accionPenalExtinguidaPorMuerteOInimputabilidad"], .obliga, "ministerioPublicoContinuarLaAccionCivil"⟩,
  ⟨Narcoactividad.art53, [.hecho "hechoQueConsumaOtrasFigurasDelictivas"], .afirma, "seAplicanLasReglasDelConcursoDeDelitos"⟩,
  ⟨Narcoactividad.art54, [.hecho "enjuiciamientoDeDelitosDeNarcoactividad"], .afirma, "seAplicaElProcedimientoDelCodigoProcesalPenal"⟩,
  ⟨Narcoactividad.art59, [.hecho "testigoEnPeligro"], .permite, "eximirloDeIndicarSuDomicilioYEnCasosEspecialesSusDatosPersonales"⟩,
  ⟨Narcoactividad.art60, [.hecho "declaracionDeCoautorOComplice", .hecho "concuerdaConLasOtrasPruebasSegunSanaCritica"], .afirma, "validaYApreciadaComoPrueba"⟩,
  ⟨Narcoactividad.art61, [.hecho "imputadoComoAutorOCompliceDeNarcoactividad"], .prohibe, "excarcelacionBajoFianza"⟩,
  ⟨Narcoactividad.art61, [.hecho "sentenciadoPorNarcoactividad"], .prohibe, "otorgarleIndulto"⟩,
  ⟨Narcoactividad.art62, [.hecho "responsabilidadCivilFirmeSinPago", .minimo "diasSinPagar" 4], .afirma, "ejecucionConRemateDeLosBienesEmbargados"⟩,
  ⟨Narcoactividad.art65, [.hecho "detencionProvisionalDePersonaBuscadaPorOtroEstado", .maximo "diasSinSolicitudDeExtradicion" 60], .afirma, "laDetencionProvisionalSigueVigente"⟩,
  ⟨Narcoactividad.art65, [.hecho "detencionProvisionalDePersonaBuscadaPorOtroEstado", .minimo "diasSinSolicitudDeExtradicion" 61], .afirma, "debeConcluirLaDetencionProvisional"⟩,
  ⟨Narcoactividad.art67, [.hecho "estadoRequirenteDeAsistencia"], .obliga, "cubrirLosCostosDeLaEjecucion"⟩,
  ⟨Narcoactividad.art69, [.hecho "personaReclamadaConsienteAnteAutoridadJudicial"], .permite, "entregarlaSinProcedimientoFormalDeExtradicion"⟩,
  ⟨Narcoactividad.art70, [.hecho "comisionContraLasAdiccionesYElTraficoIlicitoDeDrogas"], .afirma, "adscritaALaVicepresidenciaDeLaRepublica"⟩,
  ⟨Narcoactividad.art78, [.hecho "leyContraLaNarcoactividad"], .afirma, "supletoriosElCodigoPenalDeSaludProcesalPenalYLeyesDeLosOrganismosJudicialYEjecutivo"⟩
]

end Guatemala
