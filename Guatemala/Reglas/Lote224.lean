import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 224: Código de Comercio (Decreto 2-70), artículos restantes con reglas explícitas:
   sociedades, agentes de comercio, Registro Mercantil, títulos de crédito, contratos y
   seguros. Se omiten los derogados (834, 855). -/
def reglasLote224 : List Regla := [
  ⟨Comercio.art10, [.hecho "sociedadOrganizadaBajoFormaMercantil"], .afirma, "colectivaComanditaSimpleResponsabilidadLimitadaAnonimaOComanditaPorAcciones"⟩,
  ⟨Comercio.art69, [.hecho "razonSocialDeComanditaSimple"], .requiere, "agregarLaLeyendaYCompaniaSociedadEnComandita"⟩,
  ⟨Comercio.art98, [.hecho "bonoOCertificadoDeFundador"], .afirma, "nominativoOAlPortador"⟩,
  ⟨Comercio.art121, [.hecho "accionConCuponesAdheridos"], .permite, "cuponesAlPortadorAunConTituloNominativo"⟩,
  ⟨Comercio.art163, [.hecho "facultadesDeLosAdministradores"], .afirma, "seRigenPorLaEscrituraSocialYSusLimitacionesDebenExpresarseEnElNombramiento"⟩,
  ⟨Comercio.art197, [.hecho "razonSocialDeComanditaPorAcciones"], .requiere, "agregarLaLeyendaYCompaniaSociedadEnComanditaPorAcciones"⟩,
  ⟨Comercio.art215, [.hecho "sociedadExtranjeraQueDeseaEstablecerseEnElPais"], .requiere, "comprobarSuConstitucionConformeALasLeyesDeSuPais"⟩,
  ⟨Comercio.art215, [.hecho "sociedadExtranjeraQueDeseaEstablecerseEnElPais"], .requiere, "copiaCertificadaDeLaEscrituraConstitutivaYEstatutos"⟩,
  ⟨Comercio.art244, [.hecho "liquidacionDeSociedad"], .afirma, "seRigePorLaEscrituraSocialSiNoContrariaLosArticulos248_249Y251"⟩,
  ⟨Comercio.art281, [.hecho "agenteDeComercio", .negativo "pactoEnContrario"], .permite, "dedicarseAOtrasActividadesYActuarPorCuentaDeOtrosPrincipalesNoCompetidores"⟩,
  ⟨Comercio.art283, [.hecho "principalSinContratoDeExclusividadDeZona"], .permite, "valerseDeVariosAgentesEnLaMismaZonaYRamo"⟩,
  ⟨Comercio.art285, [.hecho "agenteQueRecibeQuejasYReclamaciones"], .obliga, "transmitirlasAlPrincipalConLaMayorBrevedad"⟩,
  ⟨Comercio.art288, [.hecho "agenteSinPactoExpresoDeRemuneracion"], .derecho, "comisionSobreLaCuantiaDelNegocioRealizadoPorSuIntervencion"⟩,
  ⟨Comercio.art288, [.hecho "agenteExclusivoConZonaReservadaPorContrato"], .derecho, "comisionPorNegociosConcluidosDirectamenteElPrincipalEnLaZona"⟩,
  ⟨Comercio.art291, [.hecho "desacuerdoSobreLaIndemnizacionTrasLaTerminacionDelContratoDeAgencia", .negativo "viaSumariaExpresamentePactada"], .afirma, "seEntiendeOptadoElArbitraje"⟩,
  ⟨Comercio.art338, [.hecho "nombramientoDeAdministradorOMandatoParaOperacionesDeLaEmpresa"], .obliga, "registrarloEnElRegistroMercantil"⟩,
  ⟨Comercio.art350, [.hecho "oposicionALaInscripcionDeSociedadMercantil", .negativo "oposicionSobreRazonDenominacionONombreComercial"], .afirma, "seVentilaPorIncidentesAnteJuezDePrimeraInstanciaDelDomicilio"⟩,
  ⟨Comercio.art352, [.hecho "sociedadExtranjeraQueDeseaEstablecerseOTenerSucursales"], .obliga, "solicitarAutorizacionAlRegistroMercantilConLaDocumentacionDelArticulo215"⟩,
  ⟨Comercio.art407, [.hecho "derechosYObligacionesDelActoQueCreoOTransmitioElTitulo", .negativo "ejercitablesSeparadamenteDelTitulo"], .afirma, "seRigenPorElCodigoDeComercio"⟩,
  ⟨Comercio.art455, [.hecho "letraPagaderaEnElDomicilioDelLibrado", .negativo "direccionDistintaSenaladaPorElLibrador"], .permite, "libradoIndicarDireccionDeLaMismaPlazaAlAceptar"⟩,
  ⟨Comercio.art489, [.hecho "remitenteDelOriginalParaAceptacionODeposito"], .obliga, "mencionarEnLasCopiasElNombreYDomicilioDeQuienTieneElOriginal"⟩,
  ⟨Comercio.art548, [.hecho "tituloDeObligacionesODebenture"], .requiere, "denominacionNombreObjetoDomicilioCapitalImporteDeLaEmision"⟩,
  ⟨Comercio.art589, [.hecho "cartaDePorteOConocimientoDeEmbarque"], .requiere, "nombreYDomicilioDelTransportadorYDelCargador"⟩,
  ⟨Comercio.art590, [.hecho "lapsoEntreElReciboDeMercaderiasYSuEmbarque"], .requiere, "mencionDeReciboParaEmbarqueLugarDeGuardaYPlazoDeEmbarque"⟩,
  ⟨Comercio.art613, [.hecho "certificadoFiduciario"], .requiere, "mencionDeSerCertificadoFiduciarioYDescripcionDeLosBienesFideicometidos"⟩,
  ⟨Comercio.art622, [.hecho "ultimoTenedorDelTituloProtestadoOObligadoDeRegresoQueLoPago"], .permite, "cobrarALosDemasSignatariosElImporteMasGastosYCostas"⟩,
  ⟨Comercio.art637, [.hecho "solicitudDeCancelacionYReposicionDeTitulo"], .requiere, "datosEsencialesDelTituloParaIdentificarlo"⟩,
  ⟨Comercio.art826, [.hecho "contratoDeEdicion"], .requiere, "proporcionDeBeneficiosOCantidadFijaPlazoDePublicacionYNumeroDeEjemplares"⟩,
  ⟨Comercio.art855, [.hecho "contratoDeDifusionSinPlazoPactado", .maximo "mesesParaIniciarLaDifusion" 6], .afirma, "difusionIniciadaEnPlazoLegal"⟩,
  ⟨Comercio.art934, [.hecho "valorPactadoDeLasCosasAseguradas", .maximo "porcentajeDeExcesoSobreElValorReal" 20], .afirma, "aseguradorResponsableHastaElValorPactado"⟩,
  ⟨Comercio.art934, [.hecho "valorPactadoDeLasCosasAseguradas", .minimo "porcentajeDeExcesoSobreElValorReal" 21], .afirma, "aseguradorResponsableSoloHastaElValorReal"⟩,
  ⟨Comercio.art947, [.hecho "seguroContraIncendio", .negativo "desaparicionPorHurtoORobo"], .afirma, "aseguradorRespondeDeMedidasDeSalvamentoYDesaparicionDuranteElIncendio"⟩,
  ⟨Comercio.art955, [.hecho "aseguradoConocedorDeLaNoticiaDelSiniestroAlContratar"], .afirma, "aseguradorConservaElDerechoALaPrima"⟩,
  ⟨Comercio.art959, [.hecho "omisionInvoluntariaEnPolizaDeDeclaracionesPeriodicas", .hecho "polizaCubreTodosLosEmbarquesSimilares"], .afirma, "noLiberaAlAseguradorDeLaCoberturaDeLaPartidaOmitida"⟩,
  ⟨Comercio.art960, [.hecho "danoMecanicoNoProducidoPorAccidenteCubierto"], .exime, "responsabilidadDelAseguradorDeMediosDeTransporte"⟩,
  ⟨Comercio.art961, [.hecho "danoPorViciosOcultosDelMedioDeTransporte", .negativo "aseguradoConocioOPudoConocerLosVicios"], .afirma, "aseguradorResponde"⟩,
  ⟨Comercio.art990, [.hecho "seguroDeAutomovil"], .afirma, "aseguradorIndemnizaDanosAlVehiculoYATercerosPorSuUso"⟩
]

end Guatemala
