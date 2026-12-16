import Guatemala.Textos.Penal

namespace Guatemala

/- Lote 209: Código Penal (Decreto 17-73), artículos restantes con reglas explícitas.
   Se omiten los artículos derogados o declarados inconstitucionales por la Corte de
   Constitucionalidad (arts. 200, 232-235, 411-413) y el art. 255 Bis. -/
def reglasLote209 : List Regla := [
  ⟨Penal.art10, [.hecho "hechoConsecuenciaDeAccionUOmisionNormalmenteIdoneaParaProducirlo"], .afirma, "atribuibleAlImputado"⟩,
  ⟨Penal.art20, [.hecho "delitoEjecutadoEnTodoOEnParteEnUnLugar"], .afirma, "realizadoEnEseLugar"⟩,
  ⟨Penal.art20, [.hecho "delitoDeOmision"], .afirma, "realizadoDondeDebioCumplirseLaAccionOmitida"⟩,
  ⟨Penal.art28, [.hecho "funcionarioOEmpleadoPublicoQueAbusaDelCargoParaCometerDelito"], .afirma, "penaAumentadaEnUnaCuartaParte"⟩,
  ⟨Penal.art90, [.hecho "condenadoPeligrosoConInimputabilidadCumplidaLaPena"], .permite, "tribunalOrdenarInternamientoEnEstablecimientoEducativoOEspecial"⟩,
  ⟨Penal.art143, [.hecho "circunstanciasDeTentativaDeDelitoConPenaMayor"], .exime, "aplicacionDeLosDosArticulosAnteriores"⟩,
  ⟨Penal.art152, [.hecho "resultadoDanosoCausadoDePropositoEnDeporteConInfraccionDeReglas"], .afirma, "responsableAPorDolo"⟩,
  ⟨Penal.art152, [.hecho "resultadoDanosoSinPropositoPeroConInfraccionDeReglasEnDeporte"], .afirma, "responsableATituloDeCulpa"⟩,
  ⟨Penal.art167, [.hecho "calumniaInjuriaODifamacionPorAlegoriasDibujosCaricaturasOFotografias"], .afirma, "delitoConsumado"⟩,
  ⟨Penal.art195Quater, [.hecho "facilitarOrganizarOPromoverExplotacionSexualDeMenoresPorActividadesTuristicas", .intervalo "anosDePrision" 6 10], .afirma, "utilizacionDeActividadesTuristicasParaExplotacionSexualDeMenores"⟩,
  ⟨Penal.art195Quater, [.hecho "facilitarOrganizarOPromoverExplotacionSexualDeMenoresPorActividadesTuristicas", .intervalo "quetzalesDeMulta" 100000 500000], .afirma, "utilizacionDeActividadesTuristicasParaExplotacionSexualDeMenores"⟩,
  ⟨Penal.art231, [.hecho "tutorOProtutorQueSeCasaOConsienteElMatrimonioConElPupiloAntesDeAprobarCuentas", .negativo "autorizacionDelPadreDelPupilo", .intervalo "quetzalesDeMulta" 200 2000], .afirma, "responsabilidadDeRepresentantes"⟩,
  ⟨Penal.art264, [.hecho "defraudacionConNombreFingidoOPoderSupuesto"], .afirma, "casoEspecialDeEstafa"⟩,
  ⟨Penal.art264, [.hecho "defraudacionConPesasOMedidasFalsas"], .afirma, "casoEspecialDeEstafa"⟩,
  ⟨Penal.art273, [.hecho "tomarDineroOBienMuebleEncontradoPerdidoQueNoLePertenece", .intervalo "mesesDePrision" 2 24], .afirma, "apropiacionIrregular"⟩,
  ⟨Penal.art273, [.hecho "tomarCosaAjenaLlegadaPorErrorOCasoFortuito", .intervalo "quetzalesDeMulta" 50 2000], .afirma, "apropiacionIrregular"⟩,
  ⟨Penal.art277, [.hecho "adquirirTransferirOHacerValerCreditoUsurarioASabiendas"], .afirma, "negociacionUsuraria"⟩,
  ⟨Penal.art277, [.hecho "exigirAlDeudorGarantiasDeCaracterExtorsivo"], .afirma, "negociacionUsuraria"⟩,
  ⟨Penal.art297, [.hecho "sustraerOcultarOInutilizarMediosDeDefensaOSalvamentoEnUnDesastre"], .afirma, "penaIgualALaDelDelitoDeQueSeTrate"⟩,
  ⟨Penal.art303Quinquies, [.hecho "explotarLaboratorioOEstablecimientoSinAutorizacionSanitariaParaMedicamentos", .intervalo "anosDePrision" 6 10], .afirma, "establecimientoOLaboratorioClandestino"⟩,
  ⟨Penal.art303Quinquies, [.hecho "explotarLaboratorioOEstablecimientoSinAutorizacionSanitariaParaMedicamentos", .intervalo "quetzalesDeMulta" 50000 500000], .afirma, "establecimientoOLaboratorioClandestino"⟩,
  ⟨Penal.art334, [.hecho "directivoDeBancoQueAutorizaEmisionIndebidaDeMonedaOTitulos", .intervalo "anosDePrision" 1 6], .afirma, "emisionIndebida"⟩,
  ⟨Penal.art341, [.hecho "acaparamientoDeArticulosDePrimeraNecesidadParaAlzarPrecios", .intervalo "mesesDePrision" 6 36], .afirma, "actoDeMonopolio"⟩,
  ⟨Penal.art341, [.hecho "ventaPorDebajoDelCostoParaImpedirLibreConcurrencia", .intervalo "quetzalesDeMulta" 200 5000], .afirma, "actoDeMonopolio"⟩,
  ⟨Penal.art346, [.hecho "explotarRecursosNaturalesSinLicenciaOExcederseDeLaMisma", .negativo "pescaOCazaOcasionalPorDeporteOAlimentoFamiliar", .intervalo "anosDePrision" 2 5], .afirma, "explotacionIlegalDeRecursosNaturales"⟩,
  ⟨Penal.art346, [.hecho "delitoEnBeneficioDePersonaJuridica", .intervalo "quetzalesDeMultaALaEmpresa" 5000 25000], .afirma, "multaALaPersonaJuridica"⟩,
  ⟨Penal.art346, [.hecho "reincidenciaDeLaPersonaJuridica"], .afirma, "cancelacionDefinitivaDeLaEmpresa"⟩,
  ⟨Penal.art438Bis, [.hecho "policiaConUniformeOArmaQueIngiereBebidasAlcoholicas", .intervalo "anosDePrision" 1 3], .afirma, "consumoIlicitoDeBebidasAlcoholicas"⟩,
  ⟨Penal.art442Ter, [.hecho "funcionarioDeOtroEstadoQueSolicitaOAceptaBeneficioParaActuarOOmitir"], .afirma, "cohechoPasivoTransnacional"⟩,
  ⟨Penal.art448Quater, [.hecho "prestarNombreORazonSocialParaColaborarEnDelitosDelTituloTrece", .intervalo "anosDePrision" 5 10], .afirma, "testaferrato"⟩,
  ⟨Penal.art448Quater, [.hecho "prestarNombreORazonSocialParaColaborarEnDelitosDelTituloTrece", .intervalo "quetzalesDeMulta" 50000 500000], .afirma, "testaferrato"⟩,
  ⟨Penal.art455, [.hecho "acusacionODenunciaFalsaDeDelitoPrivadoPorQuienTieneDerechoAFormularla"], .afirma, "seAplicanLasReglasDeLaFalsaAcusacion"⟩,
  ⟨Penal.art467, [.hecho "funcionarioDelMpDigepOJudicialQueRepresentaAParteEnAsuntoEnQueIntervino", .intervalo "anosDePrision" 2 5], .afirma, "representacionIlegal"⟩,
  ⟨Penal.art469, [.hecho "funcionarioQueDesviaLaInvestigacionOOcultaEvidenciaMaliciosamente", .intervalo "anosDePrision" 3 8], .afirma, "denegacionDeJusticia"⟩,
  ⟨Penal.art499, [.hecho "propagandaElectoralPegandoOPintandoEnEfigiesParedesOMonumentos", .negativo "propiedadPrivada", .intervalo "diasDeArresto" 20 60], .afirma, "faltaElectoral"⟩,
  ⟨Penal.art499, [.hecho "expenderLicoresDesdeLasDoceHorasDelDiaAnteriorALasElecciones", .intervalo "diasDeArresto" 20 60], .afirma, "faltaElectoral"⟩
]

end Guatemala
