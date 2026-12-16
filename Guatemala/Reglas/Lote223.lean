import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 223: Código Civil (Decreto Ley 106), libros II a IV: derechos reales, hipoteca,
   sucesión, Registro de la Propiedad y obligaciones: artículos restantes con reglas
   explícitas. Se omiten los artículos finales (2178 a 2180). -/
def reglasLote223 : List Regla := [
  ⟨Civil.art701, [.hecho "malaFeEnMezclaOConfusion"], .afirma, "seCalificaConLosArticulos665Y666"⟩,
  ⟨Civil.art767, [.hecho "servidumbreForzosaDeAcueducto"], .obliga, "fijarLaAnchuraDeLaAcequiaYSusMargenesSegunElCaudal"⟩,
  ⟨Civil.art770, [.hecho "duenoDeAcueductoQueSolicitaAumentarSuCapacidad"], .afirma, "seUsanLasMismasReglasQueParaSuEstablecimiento"⟩,
  ⟨Civil.art780, [.hecho "regantePrecisaCompuertasOPartidorSinGravamenParaLosDemas", .hecho "abonoDeDanosYPerjuicios"], .derecho, "exigirQueSePermitaLaConstruccion"⟩,
  ⟨Civil.art819, [.hecho "propietarioContraQuienNoPuedeCorrerLaPrescripcion"], .afirma, "laPrescripcionNoCorreContraLosDemasPropietarios"⟩,
  ⟨Civil.art834, [.hecho "bienesDeLaFincaConPrendaAgraria", .negativo "libresDeGravamenAlEjecutarse"], .afirma, "noQuedanIncluidosEnLaHipoteca"⟩,
  ⟨Civil.art869, [.hecho "creditoHipotecarioConInteresesNoDescontados"], .requiere, "agregarCuponesPorCadaPeriodoDePagoDeIntereses"⟩,
  ⟨Civil.art870, [.hecho "cuponHipotecario"], .requiere, "denominacionNumeroSerieValorLugarFechaFirmaYSelloDelRegistro"⟩,
  ⟨Civil.art870, [.hecho "cuponHipotecario"], .requiere, "redactarseEnEspanol"⟩,
  ⟨Civil.art903, [.hecho "montesDePiedadYEstablecimientosQuePrestanSobrePrendas"], .afirma, "seRigenPorSusLeyesYSupletoriamentePorElCapitulo"⟩,
  ⟨Civil.art966, [.hecho "testamentoMilitarOtorgado"], .obliga, "remitirloALaBrevedadAlCuartelGeneralYAlMinisterioDeLaDefensa"⟩,
  ⟨Civil.art968, [.hecho "testamentoDelContadorDeBuqueDeGuerraODelCapitanDelMercante"], .afirma, "autorizadoPorQuienDebaSustituirloEnElCargo"⟩,
  ⟨Civil.art1001, [.hecho "bienesYFrutosDeLaHerenciaPendiente"], .afirma, "pertenecenAlHerederoInstituidoOALosLegales"⟩,
  ⟨Civil.art1025, [.hecho "legadoADosOMasPersonas"], .afirma, "seAplicanLasReglasDeLaHerenciaADosOMasHerederos"⟩,
  ⟨Civil.art1064, [.hecho "herenciaDesdeDiaCiertoODesdeCumplirseLosEncargos"], .derecho, "herederosExigirQueElAlbaceaAseguraLaDevolucionDeLosBienes"⟩,
  ⟨Civil.art1097, [.hecho "particionDeLosBienesDeUnAusenteConMuertePresuntaDeclarada"], .afirma, "seProcedeConformeAlCapituloDeLaParticion"⟩,
  ⟨Civil.art1135, [.hecho "inscripcionDeActoTraslativoDeDominioConPrecio"], .requiere, "expresarElPrecioSiFueAlContadoOAPlazosYLaFormaDePago"⟩,
  ⟨Civil.art1150, [.hecho "anotacionDeOrdenJudicialEnLosCasosDeLosIncisosUnoDosCuatroYSeis"], .afirma, "elRegistradorLaHaceAlRecibirElDespacho"⟩,
  ⟨Civil.art1150, [.hecho "anotacionDeDerechoHereditarioConSeisMesesDesdeLaMuerteDelCausante", .minimo "mesesDesdeLaMuerteDelCausante" 6], .afirma, "elRegistradorSoloLaHaceDeOrdenJudicial"⟩,
  ⟨Civil.art1155, [.hecho "acreedorConAnotacionDeEmbargoSobreLosBienes"], .afirma, "preferidoSoloAlosCreditosPosterioresALaAnotacion"⟩,
  ⟨Civil.art1158, [.hecho "anotacionIneficazParaGarantizarElCreditoOLegadoAntesDeExpirar"], .permite, "acreedorOLegatarioPedirQueSeAnotenOtrosBienes"⟩,
  ⟨Civil.art1162, [.hecho "anotacionPreventivaConvertidaEnInscripcionDefinitiva"], .afirma, "surteEfectosDesdeLaFechaDeLaAnotacion"⟩,
  ⟨Civil.art1174, [.hecho "cancelacionRegistral"], .requiere, "claseYFechaDelDocumentoJuezONotarioInteresadosEInscripcionCancelada"⟩,
  ⟨Civil.art1182, [.hecho "registradorDudaDeLaValidezDeUnaCancelacion"], .obliga, "insertarAmbosAsientosEnLaCertificacionExpresandoLosMotivos"⟩,
  ⟨Civil.art1196, [.hecho "planoDeEdificioEnPropiedadHorizontal"], .requiere, "situacionDimensionesColindanciasYDescripcionDeCadaPisoOUnidad"⟩,
  ⟨Civil.art1200, [.hecho "inscripcionDeEdificioEnPropiedadHorizontal"], .requiere, "expresarLosElementosComunesYSuProporcion"⟩,
  ⟨Civil.art1209, [.hecho "inscripcionDeObraPublicaDuranteSuConstruccion", .hecho "certificacionDeRecepcionDeLaObra"], .permite, "adicionarORectificarLaInscripcion"⟩,
  ⟨Civil.art1213, [.hecho "dominioUtilDeHidrocarburosCarbonesMineralesYMinas"], .afirma, "seInscribeAFavorDeLosConcesionariosEnEscrituraPublica"⟩,
  ⟨Civil.art1221, [.hecho "registradorDeLaPropiedad"], .permite, "innovarElSistemaConMicrofilmacionYComputarizacion"⟩,
  ⟨Civil.art1266, [.hecho "calificacionDeLaViolenciaOIntimidacion"], .requiere, "atenderALaEdadElSexoYLaCondicionDeLaPersona"⟩,
  ⟨Civil.art1405, [.hecho "deudorAceptaReciboQueImputaElPagoAUnaDeudaEspecial", .negativo "causaQueInvalideLaImputacion"], .prohibe, "pedirQueSeApliqueAOtraDeuda"⟩,
  ⟨Civil.art1474, [.hecho "corredorOIntermediarioConSumasParaComprarObjetosDeterminados"], .prohibe, "compensarlasConLasCantidadesQueLeDebanLosComitentes"⟩,
  ⟨Civil.art1499, [.hecho "acreedorEsUnoDeVariosDeudoresSimplementeMancomunados"], .afirma, "losDemasQuedanLibresSoloEnLaParteDelCodeudor"⟩,
  ⟨Civil.art1500, [.hecho "herederoNoInstituidoATituloUniversal"], .afirma, "susCreditosYDeudasNoSeConfundenConLosHereditarios"⟩,
  ⟨Civil.art1566, [.hecho "adquisicionDeParejaYuntaOJuegoDeCosas"], .afirma, "presuncionDeQueNoSeAceptaraUnaSolaPieza"⟩,
  ⟨Civil.art1609, [.hecho "gestionDeNegocios"], .afirma, "juezApreciaLasCircunstanciasQueIndujeronAlGestorParaFijarLaResponsabilidad"⟩,
  ⟨Civil.art1920, [.hecho "arrendatarioAutorizadoParaGastarEnMejoras"], .permite, "gastarHastaLaCantidadEstipulada"⟩,
  ⟨Civil.art2023, [.hecho "piezasQueSoloSonUtilesFormandoUnTodo"], .exime, "lasReglasDeLosDosArticulosAnteriores"⟩
]

end Guatemala
