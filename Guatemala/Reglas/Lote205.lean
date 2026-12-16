import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 205: Código Civil (Decreto Ley 106), albaceazgo, partición, Registro de la Propiedad,
   vicios del consentimiento, simulación, fraude de acreedores y obligaciones. -/
def reglasLote205 : List Regla := [
  ⟨Civil.art1040, [.hecho "sucesorPorRenunciaDelHeredero", .hecho "pagoDeLosCreditosDeLosAcreedoresDelRenunciante"], .permite, "oponerseAQueLosAcreedoresAcepten"⟩,
  ⟨Civil.art1046, [.hecho "disposicionDelTestadorSinCumplir", .hecho "fueraDelAlbaceazgoOFaltaDeAlbacea"], .obliga, "herederosEjecutarLasDisposicionesDelTestador"⟩,
  ⟨Civil.art1050, [.hecho "albacea"], .obliga, "pagarFuneralesHacerInventarioPagarDeudasYLegadosYAdministrarLosBienes"⟩,
  ⟨Civil.art1053, [.hecho "inventarioPracticado"], .obliga, "albaceaEntregarLegadosEspecificosYAsegurarElPagoDeLosDemas"⟩,
  ⟨Civil.art1056, [.hecho "albaceaQueDaPoderesEspeciales"], .afirma, "personalmenteResponsablePorLosActosDelMandatario"⟩,
  ⟨Civil.art1091, [.hecho "coherederosDelHerederoCondicional", .hecho "aseguramientoDelDerechoDelCondicional"], .permite, "pedirLaParticion"⟩,
  ⟨Civil.art1091, [.hecho "particionConHerederoCondicionalPendiente"], .afirma, "particionProvisional"⟩,
  ⟨Civil.art1094, [.hecho "acreedorConEmbargoYSentenciaDeRemate", .negativo "pagoPosibleConOtrosBienes"], .permite, "pedirLaParticion"⟩,
  ⟨Civil.art1100, [.hecho "herederoAusenteSinRepresentanteLegitimo"], .obliga, "juezNombrarleRepresentanteAPeticionDeCapazOMinisterioPublico"⟩,
  ⟨Civil.art1100, [.hecho "particionConAusentesMenoresOIncapacitados"], .requiere, "aprobacionJudicial"⟩,
  ⟨Civil.art1142, [.hecho "ordenJudicialYEscrituraPresentadasElMismoDia"], .afirma, "seAtiendeALaHoraDeEntregaDeLosDocumentos"⟩,
  ⟨Civil.art1143, [.hecho "tituloRevelaDerechoRealNoInscrito"], .obliga, "registradorInscribirloSeparadamenteYSurteEfectoContraTercero"⟩,
  ⟨Civil.art1166, [.hecho "anotacionRegistralQueOmiteAlgunRequisito"], .afirma, "ineficaz"⟩,
  ⟨Civil.art1171, [.hecho "anotacionJudicialDeLosIncisosUnoDosCuatroYSeis"], .permite, "cancelarseEnCualquierTiempoConElDespachoJudicial"⟩,
  ⟨Civil.art1171, [.hecho "cancelacionPorEscrituraPublica", .hecho "consentimientoDelBeneficiarioOSuCausahabiente"], .permite, "cancelarLaInscripcionOAnotacion"⟩,
  ⟨Civil.art1204, [.hecho "adicionDeNuevosPisosOAdquisicionDeTerrenoColindanteEfectuadaPorTodosLosTitulares"], .requiere, "inscripcionEnLaFincaMatrizYUnificacion"⟩,
  ⟨Civil.art1205, [.hecho "cancelacionDeGravamenesDelEdificioEnGeneral"], .requiere, "practicarseEnLaFincaMatrizConAnotacionMarginalEnFilialesDeLaPropiedadHorizontal"⟩,
  ⟨Civil.art1219, [.hecho "faltaDeFormalidadDelRegistradorNotadaPorElJuez"], .obliga, "juezDictarDisposicionesParaCorregirlaYSancionarSiProcede"⟩,
  ⟨Civil.art1247, [.hecho "registradorOInteresadoEnUnAsiento", .hecho "conceptoSupuestamenteEquivocadoConformeAlTitulo"], .permite, "oponerseALaRectificacionPorErrorDeConcepto"⟩,
  ⟨Civil.art1265, [.hecho "violenciaOIntimidacionQueCausaImpresionProfundaEnPersonaRazonable"], .afirma, "vicioDelConsentimiento"⟩,
  ⟨Civil.art1265, [.hecho "violenciaContraPersonasDistintasDeLasEnumeradas"], .permite, "juezDeclararLaNulidadSegunLasCircunstancias"⟩,
  ⟨Civil.art1269, [.hecho "negocioJuridicoCondicional"], .afirma, "adquisicionOPerdidaDeDerechosDependeDelAcontecimientoQueConstituyeLaCondicion"⟩,
  ⟨Civil.art1284, [.hecho "encubrimientoDelCaracterJuridicoDelNegocio"], .afirma, "simulacion"⟩,
  ⟨Civil.art1284, [.hecho "partesDeclaranFalsamenteLoQueNoHaPasado"], .afirma, "simulacion"⟩,
  ⟨Civil.art1284, [.hecho "derechosTransmitidosAPersonasInterpuestasParaOcultarALosInteresados"], .afirma, "simulacion"⟩,
  ⟨Civil.art1289, [.hecho "favorecidoPorSimulacionQueTransfiereATituloGratuito"], .permite, "accionContraElTercero"⟩,
  ⟨Civil.art1289, [.hecho "favorecidoPorSimulacionQueTransfiereATituloOneroso", .hecho "subadquirenteDeMalaFe"], .permite, "revocacionDelNegocio"⟩,
  ⟨Civil.art1293, [.hecho "deudorQueEnajenaBienesOQueRenunciaDerechosNoExclusivamentePersonales"], .permite, "revocacionDelNegocioEnFraudeDeAcreedores"⟩,
  ⟨Civil.art1296, [.hecho "negocioFraudulentoDelDeudorRevocado"], .obliga, "adquirenteDeMalaFeDevolverLosBienesConSusFrutos"⟩,
  ⟨Civil.art1305, [.hecho "revalidacionExpresa"], .requiere, "losMismosRequisitosDeLaCelebracionDelNegocio"⟩,
  ⟨Civil.art1328, [.hecho "contravencionIrreparableDeObligacionDeNoHacer"], .derecho, "acreedorExigirDanosYPerjuicios"⟩,
  ⟨Civil.art1342, [.hecho "obligacionFacultativa"], .afirma, "naturalezaDeterminadaSoloPorLaPrestacionPrincipal"⟩,
  ⟨Civil.art1367, [.hecho "acreedorSolidarioLiberaSoloAUnDeudorSolidario"], .afirma, "noAlteraLosDerechosDeLosDemasAcreedoresNiLasObligacionesDeLosDemasDeudores"⟩,
  ⟨Civil.art1370, [.hecho "acreedorRenunciaSolidaridadRespectoAUnCodeudor", .hecho "otroCodeudorInsolvente"], .afirma, "parteDelInsolventeRepartidaProporcionalmenteEntreTodos"⟩,
  ⟨Civil.art1378, [.hecho "obligacionIndivisibleConClausulaDeIndemnizacion", .hecho "culpaDeUnDeudor"], .afirma, "codeudoresNoCulpablesPuedenExigirReintegroAlCulpable"⟩,
  ⟨Civil.art1395, [.hecho "pagoEnMonedaNacional", .hecho "obligacionExigible"], .obliga, "entregarIgualCantidadNumericaSegunValorNominalAlRequerimiento"⟩
]

end Guatemala
