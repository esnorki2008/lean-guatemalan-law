import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 171: Código de Comercio (Decreto 2-70), sociedades, agentes, Registro Mercantil, títulos de
   crédito y contratos mercantiles: artículos restantes con reglas explícitas. -/
def reglasLote171 : List Regla := [
  ⟨Comercio.art23, [.hecho "representanteLegalDeMenorIncapazOAusente", .hecho "accionesTotalmentePagadas"], .permite, "adquirirAccionesDeAnonimasOEnComandita"⟩,
  ⟨Comercio.art33, [.hecho "repartoDeUtilidadesOPerdidas", .negativo "pactoEnContrario"], .afirma, "sociosCapitalistasProporcionalmenteAlCapitalAportado"⟩,
  ⟨Comercio.art83, [.hecho "sociedadSinConsejoDeVigilancia"], .derecho, "socioObtenerInformeYConsultarLosLibros"⟩,
  ⟨Comercio.art83, [.hecho "pactoQueNiegaElDerechoDeVigilancia"], .afirma, "nulo"⟩,
  ⟨Comercio.art122, [.hecho "titulosYCertificadosProvisionales"], .permite, "ampararUnaOVariasAcciones"⟩,
  ⟨Comercio.art147, [.hecho "asambleaOrdinariaOExtraordinaria", .negativo "pactoEnContrario"], .afirma, "presididaPorElAdministradorUnicoOElPresidenteDelConsejo"⟩,
  ⟨Comercio.art166, [.hecho "consejoDeAdministracionSinEstipulacionSobreElPresidente"], .afirma, "presidenteElAdministradorPrimeramenteNombrado"⟩,
  ⟨Comercio.art176, [.hecho "actosLesivosDeLosAdministradores"], .afirma, "quedanASalvoLasAccionesDeIndemnizacion"⟩,
  ⟨Comercio.art212, [.hecho "aumentoODisminucionDelCapitalDeSociedadAccionada", .minimo "quintosDelCapitalPagado" 3], .requiere, "resolucionDeJuntaGeneralYAprobacionDelMinisterioDeEconomia"⟩,
  ⟨Comercio.art229, [.hecho "socioDeSociedadNoAccionada"], .permite, "obtenerSuSeparacionPorLasCausasLegales"⟩,
  ⟨Comercio.art235, [.hecho "herederosDeSocioFallecidoEnSociedadNoAccionada", .maximo "mesesDesdeLaMuerte" 3], .derecho, "decidirDeConsunoSiEntranALaSociedad"⟩,
  ⟨Comercio.art235, [.hecho "herederosResuelvenNoEntrarOVenceElTermino"], .afirma, "disolucionParcialYLiquidacionDeLaParteDelCausante"⟩,
  ⟨Comercio.art252, [.hecho "balanceGeneralAprobado"], .obliga, "liquidadoresPagarAAccionistasContraEntregaDeTitulosCancelados"⟩,
  ⟨Comercio.art268, [.hecho "factorActuaPorInstruccionesDelPrincipal"], .afirma, "principalRespondeAunqueNoSeaDeLaActividadNormal"⟩,
  ⟨Comercio.art295, [.hecho "corredor"], .obliga, "responderDeLaIdentidadYCapacidadLegalDeLosContratantes"⟩,
  ⟨Comercio.art313, [.hecho "devolucionDeFondosSobrantesDelComisionista"], .afirma, "riesgosPorCuentaDelComitenteSalvoModoConvenido"⟩,
  ⟨Comercio.art333, [.hecho "librosDelRegistroMercantil"], .permite, "reemplazarseEnCualquierMomentoPorOtrosSistemasMasModernos"⟩,
  ⟨Comercio.art341, [.hecho "solicitudDeInscripcionDeSociedadOModificacion"], .afirma, "registradorProcedeConVistaDelTestimonio"⟩,
  ⟨Comercio.art354, [.hecho "sociedadConAutorizacionEspecial"], .requiere, "avisoEnElDiarioOficialYEnOtroDeMayorCirculacion"⟩,
  ⟨Comercio.art391, [.hecho "reivindicacionOGravamenSobreTituloDeCredito", .negativo "anotacionEnElTitulo"], .afirma, "noSurteEfecto"⟩,
  ⟨Comercio.art429, [.hecho "endosoPosteriorAlVencimiento"], .afirma, "mismosEfectosQueUnEndosoAnterior"⟩,
  ⟨Comercio.art429, [.hecho "endosoPosteriorAProtestoPorFaltaDePago"], .afirma, "efectosDeCesionOrdinaria"⟩,
  ⟨Comercio.art444, [.hecho "letraDeCambioAMesesFechaOVista", .negativo "elMesTieneDiaCorrespondiente"], .afirma, "vencePorElUltimoDiaDelMes"⟩,
  ⟨Comercio.art471, [.hecho "protestoEstipuladoPorElCreadorDeLaLetra"], .prohibe, "suplirloPorOtroActo"⟩,
  ⟨Comercio.art530, [.hecho "chequeConProvisionGarantizada"], .prohibe, "emitirloAlPortador"⟩,
  ⟨Comercio.art537, [.hecho "chequeDeViajeroEntregadoAlBeneficiario"], .obliga, "beneficiarioEstamparSuFirmaEnElTitulo"⟩,
  ⟨Comercio.art549, [.hecho "amortizacionPorSorteoConPrimasOSumaSuperiorAlValorNominal", .maximo "porcentajeAnualDeInteres" 6], .prohibe, "establecerlaEnLosTitulos"⟩,
  ⟨Comercio.art549, [.hecho "creacionDeTitulosEnContravencion"], .afirma, "nulaYCualquierTenedorPuedeExigirLaNulidad"⟩,
  ⟨Comercio.art580, [.hecho "obligacionesConvertibles"], .requiere, "plazoDentroDelCualSeEjerceElDerechoDeConversion"⟩,
  ⟨Comercio.art652, [.hecho "reposicionDeAccionesAlPortador"], .afirma, "seEfectuaSegunElArticulo129"⟩,
  ⟨Comercio.art657, [.hecho "contratoSobreEmpresaMercantilSinExpresarElementos"], .afirma, "comprendeEstablecimientosClienteliaYFamaMercantil"⟩,
  ⟨Comercio.art666, [.hecho "cambioDeLocalConDisminucionNotableYPermanente"], .permite, "acreedoresDarPorVencidosSusCreditos"⟩,
  ⟨Comercio.art666, [.hecho "accionPorCambioDeLocal", .maximo "diasDesdeLaInscripcion" 90], .permite, "intentarla"⟩,
  ⟨Comercio.art667, [.hecho "clausuraDeEstablecimiento"], .afirma, "vencidoTodoElPasivoQueLoAfecta"⟩,
  ⟨Comercio.art696, [.hecho "cosasEnTransitoConPolizaDeSeguro", .negativo "vendedorOcultoLaPerdidaOAveria"], .afirma, "riesgosACargoDelCompradorDesdeLaEntregaAlPorteador"⟩,
  ⟨Comercio.art717, [.hecho "depositoEnEstablecimientoAbiertoAlPublicoParaGuardaDeMuebles"], .afirma, "depositoEnAlmacenGeneral"⟩,
  ⟨Comercio.art752, [.hecho "tomadorQueEntregoElImporteDeLaOrdenDeCredito"], .derecho, "accionContraElDador"⟩,
  ⟨Comercio.art758, [.hecho "creditoDocumentario"], .afirma, "acreditanteContraeObligacionEnBeneficioDeUnTerceroPorCuentaDelAcreditado"⟩,
  ⟨Comercio.art783, [.hecho "fiduciario"], .derecho, "ejercitarLasFacultadesYEfectuarLasErogacionesDelFideicomiso"⟩
]

end Guatemala
