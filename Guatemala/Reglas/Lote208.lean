import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 208: Código de Comercio (Decreto 2-70), títulos de crédito, contratos mercantiles
   (formularios, reporto, transporte, edición, seguros) con reglas explícitas. -/
def reglasLote208 : List Regla := [
  ⟨Comercio.art409, [.hecho "accionCambiariaContraElCreadorExtinguida", .hecho "tenedorSinAccionCausalNiCambiariaContraLosDemas"], .permite, "exigirAlCreadorLaSumaDelEnriquecimiento"⟩,
  ⟨Comercio.art409, [.hecho "accionDeEnriquecimientoIndebido", .maximo "anosDesdeLaExtincionDeLaAccionCambiaria" 1], .afirma, "accionVigente"⟩,
  ⟨Comercio.art422, [.hecho "endosoSinFirma"], .afirma, "seConsideraInexistente"⟩,
  ⟨Comercio.art422, [.hecho "endosoSinIndicarLaClase"], .afirma, "seTransmitioEnPropiedad"⟩,
  ⟨Comercio.art434, [.hecho "transmisionDeTituloPorReciboDelImporte"], .afirma, "produceEfectosDeEndosoSinResponsabilidad"⟩,
  ⟨Comercio.art450, [.hecho "letraConClausulaDocumentosContraAceptacionOPago"], .prohibe, "tenedorEntregarLosDocumentosSinAceptacionOPago"⟩,
  ⟨Comercio.art454, [.hecho "lugarDePagoDistintoAlDomicilioDelLibrado", .negativo "indicacionDePersonaQuePagaraAlAceptar"], .afirma, "aceptanteQuedaObligadoAPagarEnElLugarDesignado"⟩,
  ⟨Comercio.art487, [.hecho "variosTenedoresPresentadosSimultaneamente"], .afirma, "preferenciaAlEjemplarConElNumeroOrdinalMasBajo"⟩,
  ⟨Comercio.art516, [.hecho "chequeExtendidoEnFormularioDadoOAprobadoPorElLibrado", .negativo "alteracionONotoriaDeFalsificacion", .negativo "avisoOportunoAlLibrado"], .prohibe, "libradorObjetarElPago"⟩,
  ⟨Comercio.art594, [.hecho "facturaCambiariaSinAlgunRequisitoDeLosIncisosUnoACuatro"], .afirma, "pierdeSuCalidadDeTituloDeCreditoSinAfectarElNegocioOriginario"⟩,
  ⟨Comercio.art595, [.hecho "pagoEnAbonosDeLaFacturaCambiaria"], .requiere, "numeroDeAbonosFechasDeVencimientoYMontoDeCadaUno"⟩,
  ⟨Comercio.art603, [.hecho "protestoPorFaltaDeAceptacionDeFacturaCambiaria"], .requiere, "levantarseEnLaPropiaFacturaOHojaAdherida"⟩,
  ⟨Comercio.art620, [.hecho "demandadoOponeNoSerSuyaLaFirma", .hecho "declaracionBajoJuramentoAnteElJuez"], .afirma, "juezLevantaElEmbargo"⟩,
  ⟨Comercio.art620, [.hecho "actorOfreceFianzaSuficienteParaDanosYPerjuicios"], .permite, "impedirQueSeLevanteElEmbargo"⟩,
  ⟨Comercio.art635, [.hecho "tenedorConTituloPerdidoODestruido"], .obliga, "noticiarAutenticamenteAlLibradoOAceptanteYDarAvisoAlLibradorYUltimoEndosante"⟩,
  ⟨Comercio.art654, [.hecho "accionReivindicatoria"], .afirma, "procedeContraElPrimerAdquirenteYQuienesConocianLosViciosDeLaPosesion"⟩,
  ⟨Comercio.art672, [.hecho "contratoEnFormularioConDuda"], .afirma, "seInterpretaEnElSentidoMenosFavorableParaQuienPreparoElFormulario"⟩,
  ⟨Comercio.art672, [.hecho "renunciaDeDerechoEnFormulario", .negativo "subrayadaOEnCaracteresMasGrandesODiferentes"], .afirma, "renunciaInvalida"⟩,
  ⟨Comercio.art672, [.hecho "clausulaAdicionalEnContratoDeFormulario"], .afirma, "prevaleceSobreLasDelFormulario"⟩,
  ⟨Comercio.art673, [.hecho "polizaOFacturaQueNoConcuerdaConLaSolicitud", .negativo "rectificacionSolicitadaPorEscrito", .minimo "diasDesdeLaRecepcion" 16], .afirma, "seConsideranAceptadasLasEstipulaciones"⟩,
  ⟨Comercio.art673, [.hecho "solicitudDeRectificacionEscrita", .maximo "diasDesdeLaRecepcion" 15], .permite, "pedirLaRectificacionDelDocumento"⟩,
  ⟨Comercio.art686, [.hecho "cosaRetenidaEmbargada"], .derecho, "retenedorConservarlaComoDepositarioJudicial"⟩,
  ⟨Comercio.art731, [.hecho "creditoAbiertoEnLibrosDeComerciantesDescontado"], .requiere, "creditoExigibleAPlazoPruebaEscritaYDescuentoPorEscrito"⟩,
  ⟨Comercio.art747, [.hecho "titulosEnReporto", .negativo "pactoEnContrario"], .afirma, "derechoDeVotoCorrespondeAlReportador"⟩,
  ⟨Comercio.art764, [.hecho "cartaDeCreditoParaGarantizarPagoDeEfectosRepresentadosPorDocumentos"], .afirma, "operacionIndependienteDelContratoDeCompraventa"⟩,
  ⟨Comercio.art820, [.hecho "cosasTransportadasEnVehiculosDescubiertosConConformidadEscritaDelRemitente"], .afirma, "presuncionDeFaltaDeResponsabilidadDelPorteador"⟩,
  ⟨Comercio.art820, [.hecho "transporteDeExplosivosSustanciasInflamablesOCorrosivas"], .afirma, "presuncionDeFaltaDeResponsabilidadDelPorteador"⟩,
  ⟨Comercio.art838, [.hecho "editorQueNoPoneAVentaNuevaEdicionRequerida", .minimo "mesesSinPonerloAVenta" 7], .permite, "rescindirElContratoConResarcimientoDeDanos"⟩,
  ⟨Comercio.art841, [.hecho "reproduccionPorMediosDistintosConResultadosDiferentes", .negativo "disminucionNotoriaDeVentasDeLaObraContratada"], .permite, "titularDeLosDerechosDeAutorEjercitarlaPeseAlContratoDeEdicion"⟩,
  ⟨Comercio.art890, [.hecho "polizaALaOrdenOAlPortadorExtraviadaODestruida"], .permite, "publicarAvisoEnElDiarioOficialYOtroDeMayorCirculacion"⟩,
  ⟨Comercio.art898, [.hecho "acontecimientoConElCaracterDelRiesgoAsegurado", .negativo "excluidoClaramentePorElContrato"], .obliga, "aseguradorResponder"⟩,
  ⟨Comercio.art899, [.hecho "modificacionDeCondicionesGeneralesEnBeneficioDeAsegurados", .negativo "contraprestacionMasElevada"], .afirma, "seAplicanALosContratosEnVigor"⟩,
  ⟨Comercio.art912, [.hecho "agravacionDelRiesgoSinAviso"], .afirma, "sumaAseguradaReducida"⟩,
  ⟨Comercio.art918, [.hecho "nombramientoDeExpertosPorElSiniestroOReclamacionAlAsegurador"], .afirma, "interrumpeLaPrescripcion"⟩
]

end Guatemala
