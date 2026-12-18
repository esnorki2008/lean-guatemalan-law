import Guatemala.Textos.Almacenes

namespace Guatemala

/- Lote 247. Almacenes Generales de Depósito. Supuestos seleccionados del régimen
   general, separado del Crédito Hipotecario Nacional. -/
def reglasLote247 : List Regla := [
  ⟨Almacenes.art2, [.hecho "almacenGeneralRegimen1746", .minimo "capitalQuetzales" 250000], .afirma, "cumpleCapitalMinimo"⟩,
  ⟨Almacenes.art2, [.hecho "almacenGeneralRegimen1746", .maximo "capitalQuetzales" 249999], .niega, "cumpleCapitalMinimo"⟩,
  ⟨Almacenes.art3, [.hecho "almacenGeneralRegimen1746", .hecho "emisionDeTitulosSobreMercanciaEnTransformacion"], .obliga, "expresarTransformacionYPrecisarProducto"⟩,
  ⟨Almacenes.art4, [.hecho "almacenGeneralRegimen1746", .hecho "mercanciaDepositada", .negativo "excepcionDeResponsabilidadArticulo4"], .afirma, "responsabilidadDeCustodiaConservacionYRestitucion"⟩,
  ⟨Almacenes.art5, [.hecho "almacenGeneralRegimen1746"], .permite, "arrendarBienesNecesariosParaSusFines"⟩,
  ⟨Almacenes.art6, [.hecho "solicitudDeDepositoRegimen1746"], .requiere, "descripcionDeMercanciasPorSolicitante"⟩,
  ⟨Almacenes.art7, [.hecho "certificadoDeDepositoRegimen1746"], .afirma, "tituloRepresentativoDePropiedadDeMercancias"⟩,
  ⟨Almacenes.art8, [.hecho "bonoDePrendaRegimen1746"], .afirma, "representaMutuoEntreDuenoYPrestamista"⟩,
  ⟨Almacenes.art9, [.hecho "emisionDeCertificadoOBonoRegimen1746"], .requiere, "nombreCompletoYDomicilioDelDepositante"⟩,
  ⟨Almacenes.art10, [.hecho "almacenGeneralRegimen1746"], .obliga, "llevarAlMenosDosRegistrosEspecialesAutorizadosPreviamentePorSIB"⟩,
  ⟨Almacenes.art11, [.hecho "tenedorLegalDelBonoDePrenda", .hecho "bonoEmitidoConformeALeyYReglamentos1746"], .afirma, "tituloEjecutivoParaExigirPago"⟩,
  ⟨Almacenes.art12, [.hecho "depositoRegimen1746", .negativo "pagoDeObligacionesRespaldadasFrenteAAlmacenYTenedores"], .niega, "procedenciaRetiroTotal"⟩,
  ⟨Almacenes.art13, [.hecho "bienesGenericosComodamenteDivisibles", .hecho "solicitudDeInteresadosAlAlmacen", .negativo "tituloUnicoYaEmitido"], .permite, "emitirTitulosMultiplesPorPartesAlicuotas"⟩,
  ⟨Almacenes.art14, [.hecho "certificadoDeDepositoRegimen1746", .intervalo "mesesDePlazoInicial" 1 12], .afirma, "plazoDentroDelTopeInicial"⟩,
  ⟨Almacenes.art15, [.hecho "siniestroEnAlmacenRegimen1746"], .obliga, "avisarATodosPorTelegramaOCartaCertificada"⟩,
  ⟨Almacenes.art16, [.hecho "mercanciaDepositadaRegimen1746", .negativo "derechoDelTerceroRegistradoSobreTitulo"], .prohibe, "embargoPorTercero"⟩,
  ⟨Almacenes.art17, [.hecho "tenedorDeBonoDePrendaVencidoRegimen1746"], .obliga, "cobrarEnAlmacenEmisor"⟩,
  ⟨Almacenes.art18, [.hecho "almacenGeneralRegimen1746", .hecho "deudaConAlmacenImpagaTrasCincoDiasHabilesDelAvisoTelegraficoATenedores"], .obliga, "procederARemateDirecto"⟩,
  ⟨Almacenes.art19, [.hecho "remateRegimen1746"], .requiere, "avisoEnDiarioOficialYOtroEnPrivadoDeMayorCirculacionConTresDiasHabilesMinimos"⟩,
  ⟨Almacenes.art20, [.hecho "remateRegimen1746"], .obliga, "exponerMercanciasEnAlmacenDesdePrimeraPublicacion"⟩,
  ⟨Almacenes.art21, [.hecho "distribucionDeVentaORemateRegimen1746"], .afirma, "creditoDelAlmacenYGastosAntesDeBonos"⟩,
  ⟨Almacenes.art22, [.hecho "productoInsuficienteParaIncisosAyBArticulo21Regimen1746"], .afirma, "responsabilidadSolidariaDeTenedorYEndosantesPorSaldosInsolutos"⟩,
  ⟨Almacenes.art23, [.hecho "tenedorDeBonoDePrendaRegimen1746"], .exime, "ingresarAEjecucionColectivaContraTenedorDeCertificado"⟩,
  ⟨Almacenes.art24, [.hecho "accionDerivadaDeCertificadoOBonoRegimen1746", .negativo "accionDeDepositanteParaRecogerRemanente"], .afirma, "plazoDePrescripcionUnAnioDesdeVencimiento"⟩,
  ⟨Almacenes.art24, [.hecho "accionDeDepositanteParaRecogerRemanente", .hecho "remanenteArticulo21CRegimen1746"], .afirma, "plazoDePrescripcionDosAnios"⟩,
  ⟨Almacenes.art25, [.hecho "bonoDePrendaRegimen1746", .hecho "modalidadCompatibleConElBono", .negativo "oposicionAlDecreto1746"], .permite, "avalDeBonoDePrenda"⟩,
  ⟨Almacenes.art26, [.hecho "reposicionPorDeterioroDeCertificadoOBonoRegimen1746"], .requiere, "presentarOriginalAlAlmacen"⟩,
  ⟨Almacenes.art27, [.hecho "operacionDeAlmacenGeneralRegimen1746"], .afirma, "aplicacionDeExoneracionesDeOperacionesBancarias"⟩,
  ⟨Almacenes.art28, [.hecho "bonoEmitidoConformeALey1746"], .exime, "timbreYPapelSellado"⟩,
  ⟨Almacenes.art29, [.hecho "alteracionDolosaDelCertificadoDeDepositoRegimen1746"], .afirma, "remisionAPenasMaximasDeEstafaYFalsedad"⟩,
  ⟨Almacenes.art30, [.hecho "almacenGeneralDelCreditoHipotecarioNacional"], .afirma, "regimenExclusivoDeLeyEspecial"⟩,
  ⟨Almacenes.art31, [.hecho "tituloDeAlmacenRadicadoYAutorizadoEnOtroPaisDelMercadoComunCentroamericano", .hecho "legislacionEquivalente", .hecho "reciprocidadParaTitulosGuatemaltecos"], .afirma, "validezEnGuatemala"⟩,
  ⟨Almacenes.art32, [.hecho "reglamentosDelDecreto1746"], .obliga, "emitirYPublicarEnDiarioOficialALaMayorBrevedad"⟩
]

end Guatemala
