import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 207: Código de Comercio (Decreto 2-70), artículos restantes con reglas explícitas:
   comerciantes, razón social, juntas, comandita, aportaciones, capitalización, agentes,
   comisión y registros. -/
def reglasLote207 : List Regla := [
  ⟨Comercio.art2, [.hecho "ejerceEnNombrePropioYConFinesDeLucroIndustriaIntermediacionBancaSegurosOFianzas"], .afirma, "comerciante"⟩,
  ⟨Comercio.art61, [.hecho "sociedadColectiva"], .requiere, "razonSocialConLaLeyendaYCompaniaSociedadColectiva"⟩,
  ⟨Comercio.art65, [.hecho "juntaGeneralDeSociosDeSociedadColectiva"], .requiere, "convocatoriaPersonalEscritaConAlMenosCuarentaYOchoHorasDeAnticipacion"⟩,
  ⟨Comercio.art75, [.hecho "muerteOIncapacidadDelAdministradorSinFormaDeSustituirlo", .hecho "faltaDeOtroComanditado", .maximo "mesesDeInterinato" 1], .permite, "socioComanditarioDesempenarActosUrgentesOdeMeraAdministracion"⟩,
  ⟨Comercio.art80, [.hecho "sociedadDeResponsabilidadLimitada", .negativo "leyendaLimitadaEnLaRazonOLaDenominacion"], .afirma, "sociosRespondenSubsidiariaIlimitadaYSolidariamente"⟩,
  ⟨Comercio.art94, [.hecho "aportacionNoDinerariaDePatentesEstudiosOCostosDeCreacion"], .prohibe, "estipularBeneficiosQueMenoscabenElCapital"⟩,
  ⟨Comercio.art179, [.hecho "remocionParcialDeAdministradores"], .requiere, "votacionPorCadaUnoYMenosVotosEnContraQueLosRequeridosParaElegirlo"⟩,
  ⟨Comercio.art187, [.hecho "eleccionDeComisarios"], .afirma, "puedenSerONoAccionistas"⟩,
  ⟨Comercio.art208, [.hecho "capitalizacionDeReservasOUtilidades"], .afirma, "nuevasAccionesGratuitasEnProporcionALasAccionesQueTenian"⟩,
  ⟨Comercio.art289, [.hecho "negocioNoRealizadoPorDoloOCulpaDelPrincipal"], .derecho, "agenteConservarIntegraSuComision"⟩,
  ⟨Comercio.art289, [.hecho "negocioNoRealizadoPorConvenioDelPrincipalYElTercero", .negativo "pactoEnContrario"], .derecho, "agenteComisionPorLaParteRealizada"⟩,
  ⟨Comercio.art290, [.hecho "terminacionDeContratoDeAgenciaPorMutuoConsentimientoEscrito"], .permite, "terminarElContrato"⟩,
  ⟨Comercio.art290, [.hecho "decisionDelAgente", .minimo "mesesDeAvisoAlPrincipal" 3], .permite, "terminarElContratoDeAgencia"⟩,
  ⟨Comercio.art310, [.hecho "valorPresuntoDeLosEfectosNoCubreGastosDeTransporteAlmacenamientoYRecibo"], .permite, "comisionistaVenderLosEfectosPorCorredorORemate"⟩,
  ⟨Comercio.art310, [.hecho "ventaDeEfectosConsignadosPorElComisionista"], .obliga, "depositarElProductoLiquidoEnBancoAlaDisposicionDelComitente"⟩,
  ⟨Comercio.art318, [.hecho "comisionistaConOrdenDeAsegurarYProvisionDeFondos"], .obliga, "asegurarLosEfectosExpedidos"⟩,
  ⟨Comercio.art325, [.hecho "comisionistaConCreditosContraUnaMismaPersonaDeVariosComitentes"], .obliga, "anotarEnCadaEntregaElNombreDelInteresadoPorCuyaCuentaRecibe"⟩,
  ⟨Comercio.art325, [.hecho "entregaSinExpresarLaAplicacionEnRecibosYLibros"], .afirma, "aplicacionAProrrataDeLoQueImportaCadaCredito"⟩,
  ⟨Comercio.art345, [.hecho "inscripcionDeActosDistintosAlEstablecimientoOConstitucion"], .requiere, "firmasLegalizadasDeLosOtorgantesDeDocumentosPrivados"⟩,
  ⟨Comercio.art377, [.hecho "libroDeEstadosFinancieros"], .requiere, "balanceGeneralDeAberturaYEstadosDePerdidasYGanancias"⟩
]

end Guatemala
