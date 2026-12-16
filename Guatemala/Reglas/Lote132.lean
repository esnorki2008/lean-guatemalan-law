import Guatemala.Textos.Tributario

namespace Guatemala

/- Lote 132: Código Tributario (Decreto 6-91), arts. 2–184 seleccionados: fuentes, tributos,
   sujetos, determinación, notificaciones, impugnación, medidas cautelares y proceso económico coactivo.
   Plazos en días hábiles y horas; porcentajes en puntos. -/
def reglasLote132 : List Regla := [
  ⟨Tributario.art6, [.hecho "conflictoEntreLeyesTributariasYLasDeOtraIndole"], .afirma, "predominanLasNormasDelCodigoTributarioOLasLeyesTributariasEspecificas"⟩,
  ⟨Tributario.art9, [.hecho "prestacionEnDineroExigidaPorElEstadoPorSuPoderTributario"], .afirma, "tributo"⟩,
  ⟨Tributario.art10, [.hecho "tributo"], .afirma, "puedeSerImpuestoArbitrioContribucionEspecialOContribucionPorMejoras"⟩,
  ⟨Tributario.art12, [.hecho "impuestoDecretadoAFavorDeUnaOVariasMunicipalidades"], .afirma, "arbitrio"⟩,
  ⟨Tributario.art14, [.hecho "obligacionTributaria"], .afirma, "vinculoJuridicoPersonalEntreLaAdministracionTributariaYElSujetoPasivo"⟩,
  ⟨Tributario.art17, [.hecho "estadoOEntePublicoAcreedorDelTributo"], .afirma, "sujetoActivoDeLaObligacionTributaria"⟩,
  ⟨Tributario.art18, [.hecho "obligadoAlCumplimientoDeLasPrestacionesTributarias"], .afirma, "sujetoPasivoContribuyenteOResponsable"⟩,
  ⟨Tributario.art26, [.hecho "representanteConDolo"], .afirma, "respondeConSuPropioPatrimonio"⟩,
  ⟨Tributario.art37, [.hecho "pagoDeLaDeudaTributariaPorUnTercero"], .permite, "realizarloConConsentimientoExpresoOTacitoDelContribuyente"⟩,
  ⟨Tributario.art45, [.hecho "reunionEnElSujetoActivoDeLasCalidadesDeAcreedorYDeudor"], .afirma, "seExtingueLaObligacionTributaria"⟩,
  ⟨Tributario.art63, [.hecho "leyQueEstableceExenciones"], .requiere, "especificarCondicionesRequisitosTributosAlcanceYPlazo"⟩,
  ⟨Tributario.art67, [.hecho "infraccionesYSancionesEnMateriaTributaria"], .afirma, "seAplicaElCodigoTributarioSalvoNormasEspecialesDeCadaTributo"⟩,
  ⟨Tributario.art91, [.hecho "agenteQueNoEnteraImpuestosRetenidosOPercibidosONiIVAEnElPlazo"], .afirma, "multaDeCientoPorCientoDelImpuesto"⟩,
  ⟨Tributario.art91, [.hecho "agenteQueNoEnteraImpuestosRetenidosOPercibidosONiIVAEnElPlazo", .hecho "pagoAntesDeSerRequerido"], .afirma, "sancionReducidaEnCincuentaPorCiento"⟩,
  ⟨Tributario.art99, [.hecho "saldoLiquidoYExigibleAFavorDeLaAdministracionTributaria", .maximo "diasParaPagarTrasLaNotificacion" 5], .obliga, "contribuyentePagarAdministrativamenteLoAdeudado"⟩,
  ⟨Tributario.art99, [.hecho "saldoLiquidoYExigibleAFavorDeLaAdministracionTributaria", .negativo "pagoDentroDelPlazo"], .afirma, "seProcedeAlCobroPorLaViaEconomicoCoactiva"⟩,
  ⟨Tributario.art103, [.hecho "determinacionDeLaObligacionTributaria"], .afirma, "actoQueDeclaraLaExistenciaDeLaObligacionYCalculaLaBaseImponibleYSuCuantia"⟩,
  ⟨Tributario.art108, [.hecho "contribuyenteQueNoPresentaDeclaracionesNiInformacionRequerida"], .afirma, "determinacionDeOficioSobreBaseCierta"⟩,
  ⟨Tributario.art108, [.hecho "determinacionDeOficioSobreBaseCierta"], .permite, "pruebaEnContrarioYTodosLosRecursos"⟩,
  ⟨Tributario.art109, [.hecho "negativaAProporcionarInformacionDocumentosLibrosORegistros"], .afirma, "determinacionSobreBasePresunta"⟩,
  ⟨Tributario.art110, [.hecho "determinacionSobreBasePresuntaSeguidaDeBaseCierta", .maximo "mesesDesdeLaDeterminacionPresunta" 12], .afirma, "subsisteLaResponsabilidadDelSujetoPasivo"⟩,
  ⟨Tributario.art112, [.hecho "contribuyenteOResponsable"], .obliga, "conservarLibrosYDocumentosMientrasNoTranscurraElPlazoDePrescripcion"⟩,
  ⟨Tributario.art121, [.hecho "procesoAnteLaAdministracionTributaria"], .afirma, "impulsadoDeOficioYSusResolucionesFinalesSonImpugnables"⟩,
  ⟨Tributario.art124, [.hecho "actuacionesAnteLaAdministracionTributaria"], .exime, "impuestoDePapelSelladoYTimbresFiscales"⟩,
  ⟨Tributario.art127, [.hecho "audienciaOpinionDictamenOResolucionSinNotificar"], .afirma, "noObligaNiAfectaLosDerechosDeLosInteresados"⟩,
  ⟨Tributario.art128, [.hecho "notificacionASolicitantesContribuyentesOResponsables"], .afirma, "seHaceEnElLugarSenaladoEnLaPrimeraSolicitud"⟩,
  ⟨Tributario.art129, [.hecho "notificacion"], .afirma, "seHacePersonalmenteOPorOtroProcedimientoIdoneo"⟩,
  ⟨Tributario.art131, [.hecho "notificacionHecha"], .obliga, "entregarCopiaDeLaResolucionYDeLosDocumentosQueLaFundamentan"⟩,
  ⟨Tributario.art144, [.hecho "diligenciasParaMejorResolver", .maximo "diasHabilesDeDiligencias" 15], .permite, "administracionTributariaAcordarlas"⟩,
  ⟨Tributario.art147, [.hecho "contribuyenteQueNoEvacuaLaAudiencia"], .afirma, "seDictaResolucionQueDeterminaTributoInteresesRecargosYMultas"⟩,
  ⟨Tributario.art163, [.hecho "recursoContenciosoAdministrativoEnTramite"], .permite, "administracionTributariaSolicitarMedidasCautelaresALaSala"⟩,
  ⟨Tributario.art164, [.hecho "variosRecursosContenciososContraUnaMismaResolucion"], .afirma, "laSalaLosAcumulaYLosResuelveEnUnaSolaSentencia"⟩,
  ⟨Tributario.art166, [.hecho "impugnacionDeResolucionesAdministrativasTributarias"], .prohibe, "exigirPagoPrevioOGarantia"⟩,
  ⟨Tributario.art169, [.hecho "resolucionOAutoQuePoneFinAlProceso"], .afirma, "cabeRecursoDeCasacion"⟩,
  ⟨Tributario.art171, [.hecho "procedimientoEconomicoCoactivo"], .afirma, "cobroEjecutivoDeAdeudosTributariosConBrevedadOficiosidadYEspecialidad"⟩,
  ⟨Tributario.art174, [.hecho "demandaEconomicaCoactivaRecibida", .maximo "horasParaResolverMedidas" 48], .obliga, "juezResolverSobreLasMedidasPrecautorias"⟩,
  ⟨Tributario.art175, [.hecho "ejecutadoQueNoComparece"], .afirma, "elJuezDictaSentenciaYOrdenaElRemateOElPago"⟩,
  ⟨Tributario.art176, [.hecho "oposicionDelEjecutado", .minimo "diasHabilesDeAudienciaALaAdministracion" 5], .obliga, "juezOirALaAdministracionTributaria"⟩,
  ⟨Tributario.art176, [.hecho "pruebaEnOposicionDelEjecutado", .maximo "diasHabilesDePrueba" 10], .afirma, "plazoDePruebaComunSinPlazoExtraordinario"⟩,
  ⟨Tributario.art177, [.hecho "excepcionDePagoTransaccionFiniquitoPrescripcionOCaducidad"], .permite, "oponerlaEnCualquierEstadoDelProceso"⟩,
  ⟨Tributario.art179, [.hecho "terceriaEnJuicioEconomicoCoactivo"], .afirma, "soloExcluyenteDeDominioOPreferenteDePagoTramitadaComoIncidente"⟩,
  ⟨Tributario.art181, [.hecho "terceriaExcluyenteDeDominioInterpuesta"], .afirma, "seSuspendeElTramiteHastaQueSeDecida"⟩,
  ⟨Tributario.art184, [.hecho "apelacionEnEconomicoCoactivo"], .afirma, "conoceElTribunalDeSegundaInstanciaDeCuentas"⟩,
  ⟨Tributario.art184, [.hecho "tribunalConApelacionElevada", .maximo "diasParaSenalarVista" 5], .obliga, "senalarDiaParaLaVista"⟩,
  ⟨Tributario.art186, [.hecho "epigrafesDeLosArticulos"], .niega, "validezInterpretativa"⟩
]

end Guatemala
