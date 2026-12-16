import Guatemala.Textos.MercadoValores

namespace Guatemala

/- Lote 131: Ley del Mercado de Valores y Mercancías (Decreto 34-96), arts. 5–106 seleccionados:
   denominaciones, Registro, bolsas, agentes, anotaciones en cuenta, contratos de bolsa,
   suspensión, información privilegiada y multas (unidades de multa). -/
def reglasLote131 : List Regla := [
  ⟨MercadoValores.art5, [.hecho "personaSinAutorizacionConformeALaLey"], .prohibe, "usarLasExpresionesBolsaAgenteDeBolsaOCasaDeBolsa"⟩,
  ⟨MercadoValores.art6, [.hecho "bolsaDeComercio"], .afirma, "institucionDeDerechoMercantilParaFacilitarOperacionesBursatiles"⟩,
  ⟨MercadoValores.art8, [.hecho "registroDelMercadoDeValoresYMercancias"], .afirma, "organoDelMinisterioDeEconomiaDeCaracterTecnico"⟩,
  ⟨MercadoValores.art10, [.hecho "registrador"], .requiere, "profesionalUniversitarioDeReconocidaHonorabilidadYCompetenciaJuridicoEconomica"⟩,
  ⟨MercadoValores.art12, [.hecho "registrador", .negativo "acuerdoDelPresidenteEnConsejoDeMinistrosPorCausaLegal"], .prohibe, "removerlo"⟩,
  ⟨MercadoValores.art13, [.hecho "subregistrador"], .afirma, "nombradoPorElPresidenteAPropuestaDelRegistrador"⟩,
  ⟨MercadoValores.art19, [.hecho "bolsaQueInscribeOfertaPublicaDeValores", .negativo "ofertaDeEntidadesPublicas"], .requiere, "queLosEmisoresSolicitenLaInscripcionYLosValoresEstenInscritosEnElRegistro"⟩,
  ⟨MercadoValores.art20, [.hecho "certificacionDeBolsaSobreObligacionExigibleDeOperacionEnBolsa"], .afirma, "tituloEjecutivo"⟩,
  ⟨MercadoValores.art24, [.hecho "reglamentoInternoDeLaBolsa"], .requiere, "aprobacionDeLaAsambleaDeAccionistas"⟩,
  ⟨MercadoValores.art28, [.hecho "ofertaDeterminadaPorElRegistro"], .afirma, "resolucionMotivadaSobreSiEsOfertaPublica"⟩,
  ⟨MercadoValores.art31, [.hecho "ofertaPublicaEfectuada"], .obliga, "cumplirLoOfrecido"⟩,
  ⟨MercadoValores.art32, [.hecho "emisorConSolicitudDeInscripcionEnTramite"], .permite, "renunciarALaSolicitudEnCualquierMomento"⟩,
  ⟨MercadoValores.art34, [.hecho "ofertaPublicaDelBancoDeGuatemala"], .exime, "requisitosDeLaLeyDelMercadoDeValores"⟩,
  ⟨MercadoValores.art35, [.hecho "ofertaPublicaDelEstadoSusEntidadesOMunicipalidades"], .exime, "requisitosDeLaLeyDelMercadoDeValores"⟩,
  ⟨MercadoValores.art36, [.hecho "ofertaPublicaDeInstitucionFiscalizadaPorLaSuperintendenciaDeBancos"], .exime, "requisitosDeLaLeyDelMercadoDeValores"⟩,
  ⟨MercadoValores.art44, [.hecho "agente"], .prohibe, "anteponerOrdenesPropiasALasDeSusClientes"⟩,
  ⟨MercadoValores.art44, [.hecho "agenteConClienteComoContraparte", .negativo "autorizacionPreviaPorEscritoDelCliente"], .prohibe, "ejecutarLaOrden"⟩,
  ⟨MercadoValores.art45, [.hecho "agente"], .afirma, "responsableDeLaAutenticidadEIntegridadDeLosValoresQueNegocia"⟩,
  ⟨MercadoValores.art47, [.hecho "administradorGerenteORepresentanteLegalDeAgente", .negativo "antecedentesPenales"], .requiere, "carecerDeAntecedentesPenalesYNoSerDeudorMorosoNiInsolvente"⟩,
  ⟨MercadoValores.art54, [.hecho "valorRepresentadoPorAnotacionEnCuenta"], .afirma, "secreaPorElAsientoEnLosLibrosDeContabilidadDelEmisor"⟩,
  ⟨MercadoValores.art55, [.hecho "transmisionDeValoresPorAnotacionEnCuenta"], .afirma, "tieneLugarPorAsientoDePartidaContableEnLosLibrosDelEmisor"⟩,
  ⟨MercadoValores.art56, [.hecho "personaInscritaEnLosLibrosContablesDelEmisor"], .afirma, "sePresumeTitularLegitimo"⟩,
  ⟨MercadoValores.art57, [.hecho "emisorDeValoresPorAnotacionEnCuenta"], .obliga, "tenerCopiaAutenticadaDelInstrumentoDeEmisionParaConsultaDeInteresados"⟩,
  ⟨MercadoValores.art60, [.hecho "adquirenteDeValoresPorAnotacionDeQuienApareceInscrito", .negativo "malaFe"], .afirma, "laAnotacionNoSeInvalidaFrenteATerceros"⟩,
  ⟨MercadoValores.art62, [.hecho "gravamenSobreValoresPorAnotacionEnCuenta"], .afirma, "oponibleATercerosDesdeElAsientoContable"⟩,
  ⟨MercadoValores.art65, [.hecho "enajenacionOGravamenEnLosAsientosContables", .negativo "disponenteLegitimadoEnLosRegistros"], .prohibe, "operarla"⟩,
  ⟨MercadoValores.art66, [.hecho "emisorYAgentesDeValoresPorAnotacionEnCuenta"], .afirma, "solidariamenteResponsablesDeLosDanosYPerjuicios"⟩,
  ⟨MercadoValores.art68, [.hecho "contratoDeBolsa"], .afirma, "noRequiereFormalidadesEspecialesParaSuExistenciaYValidez"⟩,
  ⟨MercadoValores.art69, [.hecho "conflictoDerivadoDeContratoDeBolsa", .negativo "pactoEnContrario"], .afirma, "seResuelvePorArbitrajeDeEquidad"⟩,
  ⟨MercadoValores.art71, [.hecho "contratoDeBolsaAPlazo"], .afirma, "prestacionesFirmesAlCierreYExigiblesEnLaFechaEstipulada"⟩,
  ⟨MercadoValores.art75, [.hecho "dineroRecibidoPorElAgenteEnFondoDeInversion"], .prohibe, "mezclarloConSuPatrimonio"⟩,
  ⟨MercadoValores.art80, [.hecho "actosYContratosDeBolsasAgentesEInstitucionesAuxiliares"], .afirma, "controlDeJuridicidadCorrespondeAlRegistro"⟩,
  ⟨MercadoValores.art82, [.hecho "infraccionesDeMenorMagnitud"], .permite, "registroApercibirAlInfractorParaSubsanarEnPlazoFijado"⟩,
  ⟨MercadoValores.art84, [.hecho "suspensionPreventivaDeInscripcionONegociacion", .maximo "diasDeSuspension" 3], .permite, "registroSuspenderlaSinAudienciaPrevia"⟩,
  ⟨MercadoValores.art84, [.hecho "suspensionPreventivaDecretada", .minimo "horasDeAudienciaAlEmisor" 48], .obliga, "registroConcederAudienciaAlEmisor"⟩,
  ⟨MercadoValores.art94, [.hecho "funcionarioDelRegistroQueDivulgaInformacionConfidencial", .intervalo "unidadesDeMulta" 5000 50000], .afirma, "multaPersonalYRemocionInmediata"⟩,
  ⟨MercadoValores.art95, [.hecho "personaConAccesoAInformacionPrivilegiadaNoDivulgada"], .prohibe, "operarConValoresMercanciasOContratosEnBeneficioPropioODeTerceros"⟩,
  ⟨MercadoValores.art98, [.hecho "multasCobradasPorLaLey"], .afirma, "fondosPrivativosDelRegistro"⟩,
  ⟨MercadoValores.art98, [.hecho "multasCobradasPorLaLey", .minimo "porcentajeParaCulturaFinanciera" 50], .obliga, "destinarloAProgramasDeFormacionYCapacitacionEnCulturaFinanciera"⟩
]

end Guatemala
