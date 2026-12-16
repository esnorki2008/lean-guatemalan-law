import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 170: Código Civil, obligaciones (mora, cesión, novación), contratos (oferta, saneamiento,
   sociedad, compraventa, arrendamiento, depósito, transacción) y hechos ilícitos (arts. 1431–2168). -/
def reglasLote170 : List Regla := [
  ⟨Civil.art1434, [.hecho "danosYPerjuiciosPorContravencion"], .requiere, "consecuenciaInmediataYDirectaDeLaContravencion"⟩,
  ⟨Civil.art1447, [.hecho "cesionParcialDelDerechoConTituloEnPoderDelCedente"], .obliga, "cedenteExhibirElTituloYHacerloConstar"⟩,
  ⟨Civil.art1457, [.hecho "pagadorDeDeudaComun"], .derecho, "ejercerLosDerechosYAccionesDelAcreedorPorSubrogacion"⟩,
  ⟨Civil.art1467, [.hecho "deudorSustituto"], .permite, "oponerExcepcionesDeLaNaturalezaDeLaDeudaYPersonales"⟩,
  ⟨Civil.art1467, [.hecho "deudorSustituto"], .prohibe, "oponerExcepcionesPersonalesDelDeudorPrimitivo"⟩,
  ⟨Civil.art1493, [.hecho "deudorInsolventeConFiadorPerdonado"], .afirma, "elAcreedorCobraDeLosDemasFiadoresRebajadaLaParteDelPerdonado"⟩,
  ⟨Civil.art1520, [.hecho "contratoDeAdhesionConCondicionesDelOferente"], .afirma, "quedaPerfectoCuandoElUsuarioAcepta"⟩,
  ⟨Civil.art1523, [.hecho "ofertaAPersonaAusente", .hecho "respuestaRecibidaDentroDelPlazo"], .afirma, "contratoFormadoAlRecibirseLaContestacion"⟩,
  ⟨Civil.art1523, [.hecho "ofertaAPersonaAusenteSinPlazo"], .afirma, "oferenteLigadoElTiempoSuficienteParaQueLlegueLaContestacion"⟩,
  ⟨Civil.art1536, [.hecho "cumplimientoImposibleDespuesDeLaDemanda"], .permite, "pedirLaResolucionDelContrato"⟩,
  ⟨Civil.art1538, [.hecho "cosaQueSeEsperaQueExista", .hecho "determinadaAlMenosEnSuGenero"], .permite, "serObjetoDeContrato"⟩,
  ⟨Civil.art1540, [.hecho "contratoBilateral", .hecho "disminucionDelPatrimonioQueComprometeLaPrestacion"], .permite, "rehusarEjecucionHastaQueLaOtraParteCumplaODeGarantias"⟩,
  ⟨Civil.art1547, [.hecho "saneamientoSuperiorALaMitadDelPrecioRecibido"], .permite, "enajenanteRescindirPagandoElValorActualMasGastosYPerjuicios"⟩,
  ⟨Civil.art1552, [.hecho "enajenanteSeAllanaAlSaneamiento"], .permite, "adquirenteContinuarElProcedimiento"⟩,
  ⟨Civil.art1596, [.hecho "clausulaDeSentidosContrarios"], .afirma, "seEntiendeEnElSentidoQueProduzcaEfecto"⟩,
  ⟨Civil.art1650, [.hecho "actividadConMecanismosOSustanciasPeligrosas", .negativo "doloDeLaVictima"], .obliga, "responderDelDanoOPerjuicio"⟩,
  ⟨Civil.art1650, [.hecho "actividadConMecanismosOSustanciasPeligrosas", .hecho "doloDeLaVictima"], .exime, "responderDelDanoOPerjuicio"⟩,
  ⟨Civil.art1670, [.hecho "amenazaDeDanoPorEdificioArbolesOInstalacionesAjenas"], .derecho, "exigirAlPropietarioMedidasParaEvitarElPeligro"⟩,
  ⟨Civil.art1737, [.hecho "contratoDeSociedadConBienesComunes", .negativo "consentimientoDelOtroConyuge"], .prohibe, "celebrarloOAportarLosBienes"⟩,
  ⟨Civil.art1754, [.hecho "socioQueSoloAportoIndustria"], .afirma, "gananciaIgualALaDelSocioQueMasCapitalAporto"⟩,
  ⟨Civil.art1778, [.hecho "liquidacionDeLaSociedad"], .afirma, "formaYPersonasSegunElContratoSocial"⟩,
  ⟨Civil.art1812, [.hecho "transmisionDelConocimientoCertificadoDeDepositoOCartaDePorte"], .afirma, "entregaDeLaCosaVendida"⟩,
  ⟨Civil.art1827, [.hecho "pagoParcialDelPrecioSinPlazoParaElResto", .hecho "compradorNoPagaEnElPlazoJudicial"], .permite, "vendedorPedirLaRescisionDevolviendoLoPagadoMenosGastos"⟩,
  ⟨Civil.art1829, [.hecho "ventaAPlazos"], .afirma, "retencionComienzaPorElUltimoVencimiento"⟩,
  ⟨Civil.art1839, [.hecho "vendedorRecuperaLaCosa"], .obliga, "abonarElValorDeLasMejorasNoSeparables"⟩,
  ⟨Civil.art1921, [.hecho "arrendatarioPusoMejorasParaGozarlasDuranteElArrendamiento"], .afirma, "lasDejaABeneficioDeLaFincaSinResponsabilidadDelDueno"⟩,
  ⟨Civil.art1955, [.hecho "prestamoEnDinero"], .afirma, "restitucionSegunLosArticulos1395Y1396"⟩,
  ⟨Civil.art1962, [.hecho "comodante"], .obliga, "avisarDeLosViciosOcultosDeLaCosaPrestada"⟩,
  ⟨Civil.art1980, [.hecho "rupturaDeCerraduraOSelloPorCulpaDelDepositario", .negativo "contenidoDeclaradoAlRecibirse"], .afirma, "seTieneComoCiertaLaDeclaracionJuradaDelDepositante"⟩,
  ⟨Civil.art2025, [.hecho "contratistaPagadoDeLoQueLeCorresponde"], .afirma, "duenoLibreParaContinuarLaObraConOtrasPersonas"⟩,
  ⟨Civil.art2132, [.hecho "muerteDelRentistaEnElPeriodo"], .afirma, "rentaPagadaEnProporcionALosDiasVividos"⟩,
  ⟨Civil.art2156, [.hecho "cosaTransigidaResultaAjena"], .afirma, "sePierdeParaTodosLosQueTransigieron"⟩,
  ⟨Civil.art2162, [.hecho "asociacionQueTransige", .negativo "disposicionEnSuLeyDeCreacionOEstatutos"], .requiere, "autorizacionJudicial"⟩,
  ⟨Civil.art2163, [.hecho "tutorQueTransigeConElExPupilo", .negativo "cuentasAprobadasJudicialmente"], .prohibe, "transigir"⟩,
  ⟨Civil.art2168, [.hecho "penaAdicionalEnLaTransaccion", .maximo "porcentajeDelValorDeLaCosa" 20], .permite, "convenirla"⟩,
  ⟨Civil.art2177, [.hecho "compromisoArbitral"], .afirma, "reguladoPorElCodigoProcesalCivilYMercantil"⟩
]

end Guatemala
