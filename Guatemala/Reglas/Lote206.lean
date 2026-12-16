import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 206: Código Civil (Decreto Ley 106), obligaciones y contratos: mora, compensación,
   novación, oferta y aceptación, saneamiento, gestión de negocios, pago de lo indebido,
   responsabilidad civil, mandato, sociedad, donación, arrendamiento, obra y transacción. -/
def reglasLote206 : List Regla := [
  ⟨Civil.art1431, [.hecho "leyOPactoLoDeclaraExpresamente"], .exime, "requerimientoParaConstituirEnMora"⟩,
  ⟨Civil.art1431, [.hecho "cumplimientoImposibilitadoPorCulpaDelDeudorOSuNegativa"], .exime, "requerimientoParaConstituirEnMora"⟩,
  ⟨Civil.art1431, [.hecho "obligacionQueProcedeDeActoOHechoIlicito"], .exime, "requerimientoParaConstituirEnMora"⟩,
  ⟨Civil.art1441, [.hecho "clausulaDeIndemnizacionParaObligacionNoExigibleJudicialmente", .negativo "casoExpresoDeLaLey"], .afirma, "insubsistente"⟩,
  ⟨Civil.art1477, [.hecho "variasDeudasCompensablesDeLaMismaPersona"], .afirma, "seObservanLasReglasDeImputacionDePagos"⟩,
  ⟨Civil.art1477, [.hecho "pagoDeDeudaCompensableSinOponerCompensacion"], .prohibe, "aprovecharseDeLasGarantiasDelCreditoEnPerjuicioDeTercero"⟩,
  ⟨Civil.art1483, [.hecho "novacionQueSoloAnadeOQuitaEspecieGeneroOCantidad"], .afirma, "codeudoresNoObligadosPorElExceso"⟩,
  ⟨Civil.art1484, [.hecho "novacionQueSenalaIndemnizacionYAmbasExigibles"], .afirma, "garantiasSubsistenHastaLaDeudaPrincipalSinLaIndemnizacion"⟩,
  ⟨Civil.art1484, [.hecho "novacionQueSenalaIndemnizacionSoloEstaExigible"], .afirma, "garantiasExtinguidasYCodeudoresExonerados"⟩,
  ⟨Civil.art1526, [.hecho "negocioSinAceptacionExpresaOAceptacionDispensada", .negativo "ofertaRehusadaSinDilacion"], .afirma, "contratoConcluido"⟩,
  ⟨Civil.art1532, [.hecho "terceroFavorecidoConDerechoDeReclamarLaEjecucion"], .prohibe, "estipulanteExonerarAlDeudor"⟩,
  ⟨Civil.art1553, [.hecho "saneamientoPorPerdidaDeLaCosa", .hecho "enajenanteDeMalaFe", .hecho "precioActualMenorAlDeAdquisicion"], .afirma, "puedeExigirseElPrecioDeAlTiempoDeLaEnajenacion"⟩,
  ⟨Civil.art1570, [.hecho "inmuebleGravadoConServidumbresNoAparentesNoInformadas", .maximo "mesesDesdeElConocimiento" 3], .permite, "accionDeReduccionDelPrecio"⟩,
  ⟨Civil.art1597, [.hecho "clausulasContradictoriasImposiblesDeCoexistir"], .afirma, "prevalecenLasMasConformesConLaNaturalezaDelContratoYLaIntencionDeLasPartes"⟩,
  ⟨Civil.art1615, [.hecho "gastosFunerariosSuministradosSinObligacion"], .afirma, "seSatisfacenConLosBienesDelCausante"⟩,
  ⟨Civil.art1615, [.hecho "gastosFunerariosSuministradosSinObligacion", .hecho "bienesDelCausanteInsuficientes"], .afirma, "respondenLosObligadosAAlimentarlo"⟩,
  ⟨Civil.art1622, [.hecho "cosaIndebidamentePagadaPerdidaTotalOParcialmente", .hecho "receptorDeBuenaFe", .hecho "culpaDelReceptorEnLaPerdida"], .obliga, "satisfacerlaTotalOParcialmente"⟩,
  ⟨Civil.art1622, [.hecho "cosaIndebidamentePagadaPerdida", .hecho "receptorDeMalaFe"], .obliga, "restituirSuValorEnTodoCasoMasIntereses"⟩,
  ⟨Civil.art1636, [.hecho "personaDesignadaParaCalificarLosTrabajosDelConcurso"], .obliga, "decidirAQuienEntregarElPremioOSiNingunaObraLoMerece"⟩,
  ⟨Civil.art1644, [.hecho "tituloDeterioradoConCaracteresReconocibles", .hecho "aprobacionDelJuezDePrimeraInstancia"], .obliga, "emisorReponerloACostaDelInteresado"⟩,
  ⟨Civil.art1672, [.hecho "propietarioOArrendatarioOPoseedor", .hecho "cosasQueCaenODanoPorHumoOEmanacionesOHumedadORuido"], .obliga, "responderPorLosDanosYPerjuicios"⟩,
  ⟨Civil.art1682, [.hecho "plazoNoFijadoConvencionalmente"], .afirma, "seAplicaElPlazoLegalSenaladoEnElArticuloAnterior"⟩,
  ⟨Civil.art1697, [.hecho "personaJuridicaQueEjerceMandato"], .requiere, "operacionesDentroDelCursoDeSusNegociosOFacultadDeGerentesPorEstatutos"⟩,
  ⟨Civil.art1748, [.hecho "cosaCiertaNoFungibleAportadaSoloParaUso"], .afirma, "riesgoDelSocioPropietario"⟩,
  ⟨Civil.art1748, [.hecho "cosaFungibleOAportadaParaVenderOJustipreciada"], .afirma, "riesgoDeLaSociedad"⟩,
  ⟨Civil.art1758, [.hecho "faltaDeConveniosEspecialesSobreAdministracion"], .afirma, "cadaSocioEsAdministradorSinPerjuicioDeOposicionDeLosOtros"⟩,
  ⟨Civil.art1758, [.hecho "socioQueQuiereInnovarInmueblesSocialesSinConsentimientoDeLosDemas"], .prohibe, "hacerInnovacionesAunVentajosas"⟩,
  ⟨Civil.art1769, [.hecho "causalDeDisolucionDeLosIncisosCuatroASieteQuedandoDosOMasSocios", .hecho "acuerdoMutuoDeContinuar"], .afirma, "sociedadNoSeEntiendeDisuelta"⟩,
  ⟨Civil.art1771, [.hecho "cosaAportadaEquivalenteAlObjetoFundamentalPerdidaAntesDeLaEntrega"], .afirma, "seDisuelveElContratoRespectoDeTodosLosSocios"⟩,
  ⟨Civil.art1865, [.hecho "donacionOnerosa"], .obliga, "donatarioSoloPorLaParteQueConstituyeDonacionDeducidasLasObligaciones"⟩,
  ⟨Civil.art1925, [.hecho "mejorasAbonablesAlArrendatario", .negativo "acuerdoSobreElModoDePago"], .afirma, "sePaganConLaRentaDelUltimoAnoDelArrendamiento"⟩,
  ⟨Civil.art1927, [.hecho "arrendatarioQueSoloPusoParteDeLasMejorasObligadas"], .permite, "juezResolverSobreLaRescisionSegunLasCircunstancias"⟩,
  ⟨Civil.art2018, [.hecho "contratistaQueRecibeAnticiposYNoIniciaLaObraOLaAtrasaOUsaMaterialesNoConformes"], .obliga, "responderAlDuenoPorLosDanosYPerjuicios"⟩,
  ⟨Civil.art2133, [.hecho "rentaGratuitaPagadaDesdeLaMuerteDelInstituyente", .hecho "beneficiarioFallecidoSinSustituto"], .afirma, "rentaCorrespondeALosHerederosDelInstituyente"⟩,
  ⟨Civil.art2134, [.hecho "rentistaQueNoAceptaLaPension"], .afirma, "pasaALosHerederosDelInstituyenteExcluyendoAlBeneficiarioSiEsHeredero"⟩,
  ⟨Civil.art2166, [.hecho "transaccionCelebradaConVistaDeUnTituloNuloSinHacerMeritoDeLaNulidad"], .afirma, "nulaLaTransaccion"⟩,
  ⟨Civil.art2166, [.hecho "transaccionSobreAsuntoConSentenciaDefinitivaIgnoradaPorLasPartes"], .afirma, "nulaLaTransaccion"⟩,
  ⟨Civil.art2166, [.hecho "transaccionEnVirtudDeDocumentosDespuesDeclaradosFalsos"], .afirma, "nulaLaTransaccion"⟩
]

end Guatemala
