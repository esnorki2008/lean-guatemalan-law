import Guatemala.Textos.PropiedadIndustrial

namespace Guatemala

/- Lote 119: Ley de Propiedad Industrial (Decreto 57-2000), arts. 121–215: patentes (solicitud, alcance,
   licencias, nulidad), modelos de utilidad, diseños industriales, tasas, competencia desleal, acciones
   civiles y medidas cautelares, medida en frontera, caducidad de acciones y acción penal. Plazos en años o días. -/
def reglasLote119 : List Regla := [
  ⟨PropiedadIndustrial.art121, [.hecho "solicitudQueNoSeAjustaAlArticuloCientoSiete"], .permite, "dividirlaARequerimientoDelRegistro"⟩,
  ⟨PropiedadIndustrial.art122, [.hecho "modificacionOCorreccionDeLaSolicitudDePatente", .hecho "ampliaLasReivindicacionesIniciales"], .prohibe, "admitirla"⟩,
  ⟨PropiedadIndustrial.art123, [.hecho "solicitanteDePatenteDeInvencion", .hecho "naturalezaDeLaInvencionLoPermite"], .permite, "pedirConversionASolicitudDeModeloDeUtilidad"⟩,
  ⟨PropiedadIndustrial.art124, [.hecho "titularDePatente"], .permite, "pedirCorregirErrorMaterialOOmisionDelCertificado"⟩,
  ⟨PropiedadIndustrial.art127, [.hecho "patente"], .afirma, "alcanceDeLaProteccionDeterminadoPorLasReivindicaciones"⟩,
  ⟨PropiedadIndustrial.art128, [.hecho "titularDePatente"], .derecho, "impedirQueTercerosExplotenLaInvencionPatentada"⟩,
  ⟨PropiedadIndustrial.art130, [.hecho "actosPrivadosSinFinesComerciales"], .niega, "titularImpedirlos"⟩,
  ⟨PropiedadIndustrial.art130, [.hecho "actosExclusivamenteConFinesDeExperimentacion"], .niega, "titularImpedirlos"⟩,
  ⟨PropiedadIndustrial.art131, [.hecho "productoIntroducidoEnElComercioPorElTitularOConsentimientoSuyo"], .niega, "titularImpedirNegociosMercantilesSobreEseProducto"⟩,
  ⟨PropiedadIndustrial.art134, [.hecho "interesPublicoEmergenciaNacionalSaludPublicaOSeguridadNacional", .hecho "audienciaAlInteresado"], .permite, "registroConcederLicenciaObligatoria"⟩,
  ⟨PropiedadIndustrial.art136, [.hecho "licenciaObligatoria"], .afirma, "seConcedePrincipalmenteParaAbastecerElMercadoInterno"⟩,
  ⟨PropiedadIndustrial.art138, [.hecho "licenciatarioQueIncumpleSusObligaciones"], .permite, "registroRevocarTotalOParcialmenteLaLicenciaObligatoria"⟩,
  ⟨PropiedadIndustrial.art139, [.hecho "invencionQueNoSeAjustaALosRequisitosDePatentabilidad"], .afirma, "patenteNula"⟩,
  ⟨PropiedadIndustrial.art141, [.hecho "titularDePatente"], .permite, "renunciarAReivindicacionesOALaPatenteEnCualquierTiempoPorEscritoLegalizado"⟩,
  ⟨PropiedadIndustrial.art142, [.hecho "patentesDeModeloDeUtilidad"], .afirma, "seLeAplicanLasNormasDeLasPatentesDeInvencion"⟩,
  ⟨PropiedadIndustrial.art144, [.hecho "modeloDeUtilidad", .hecho "aplicacionIndustrial", .hecho "novedad"], .afirma, "patentable"⟩,
  ⟨PropiedadIndustrial.art145, [.hecho "solicitudDeModeloDeUtilidad"], .requiere, "unSoloObjetoOUnidadFuncional"⟩,
  ⟨PropiedadIndustrial.art148, [.hecho "proteccionDeDisenoIndustrial"], .niega, "excluirOAfectarLaProteccionDeMarcasODerechoDeAutor"⟩,
  ⟨PropiedadIndustrial.art150, [.hecho "disenoIndustrial"], .afirma, "elDerechoAlRegistroPerteneceAlDisenador"⟩,
  ⟨PropiedadIndustrial.art152, [.hecho "disenoIndustrial", .hecho "nuevo"], .afirma, "protegido"⟩,
  ⟨PropiedadIndustrial.art155, [.hecho "disenosIndustrialesDeProductosDeLaMismaClase"], .permite, "solicitarSuRegistroEnUnaMismaSolicitud"⟩,
  ⟨PropiedadIndustrial.art164, [.hecho "clasificacionDeProductosYServiciosParaMarcas"], .afirma, "seAplicaLaClasificacionInternacionalDeNiza"⟩,
  ⟨PropiedadIndustrial.art165, [.hecho "clasificacionDePatentes"], .afirma, "seAplicaLaClasificacionInternacionalDePatentes"⟩,
  ⟨PropiedadIndustrial.art168, [.hecho "tasasDeLaLey"], .afirma, "fijadasPorElOrganismoEjecutivoPorAcuerdoGubernativoMedianteMinisterioDeEconomia"⟩,
  ⟨PropiedadIndustrial.art169, [.hecho "inventorODisenadorSinContratoDeObraServicioOTrabajo", .hecho "situacionEconomicaQueNoPermiteSufragarTasas"], .afirma, "pagaUnaDecimaParteDeLaTasa"⟩,
  ⟨PropiedadIndustrial.art172, [.hecho "actoContrarioALosUsosYPracticasHonestasDelComercio"], .afirma, "actoDesleal"⟩,
  ⟨PropiedadIndustrial.art176, [.hecho "adquisicionPorIncumplimientoDeContratoAbusoDeConfianzaOSoborno"], .afirma, "secretoEmpresarialAdquiridoDeslealmente"⟩,
  ⟨PropiedadIndustrial.art179, [.hecho "licenciatarioExclusivo", .negativo "estipulacionContractualEnContrario"], .permite, "promoverLasAccionesJudicialesParaProtegerSusDerechos"⟩,
  ⟨PropiedadIndustrial.art180, [.hecho "cotitularDeUnDerecho", .negativo "acuerdoOPactoEnContrario"], .permite, "promoverLaAccionSinConsentimientoDeLosDemas"⟩,
  ⟨PropiedadIndustrial.art181, [.hecho "accionesCivilesOMercantilesDeEstaLey", .negativo "juzgadoEspecializadoEstablecido"], .afirma, "competentesLosJuzgadosDelRamoCivil"⟩,
  ⟨PropiedadIndustrial.art182, [.hecho "procesosCivilesOMercantilesDeEstaLey"], .afirma, "seTramitanPorElJuicioOral"⟩,
  ⟨PropiedadIndustrial.art183, [.hecho "procesoRegulado", .hecho "derechosInscritosRelacionadosConElDerechoInfringidoOImpugnado"], .obliga, "emplazarComoTercerosATodasEsasPersonas"⟩,
  ⟨PropiedadIndustrial.art188, [.hecho "medidaCautelarQueAseguraLaPretensionRestauradora"], .niega, "dejarlaSinEfectoMedianteCaucion"⟩,
  ⟨PropiedadIndustrial.art190, [.hecho "titularDeMarcaOSuLicenciatario", .hecho "indiciosSuficientesDeImportacionOExportacionInfractora"], .permite, "pedirAlJuezOrdenarALaAduanaSuspenderElDespacho"⟩,
  ⟨PropiedadIndustrial.art191, [.hecho "solicitudDeMedidaEnFrontera"], .afirma, "competenteElJuezDePrimeraInstanciaDelTerritorioDeLaAduana"⟩,
  ⟨PropiedadIndustrial.art193, [.hecho "suspensionDeImportacionesOExportaciones", .intervalo "diasDeVigenciaDeLaSuspension" 10 20], .afirma, "vigenciaDeDiezDiasProrrogableUnaSolaVezPorDiezDiasMas"⟩,
  ⟨PropiedadIndustrial.art195, [.hecho "solicitanteDeLaMedidaEnFrontera", .negativo "demandaPresentadaEnQuinceDias"], .afirma, "responsableDeDanosYPerjuiciosAlImportadorYPropietario"⟩,
  ⟨PropiedadIndustrial.art196, [.hecho "titularDeDerechoProtegidoPorLaLey"], .permite, "entablarAccionJudicialContraQuienInfrinjaOAmeceInfringir"⟩,
  ⟨PropiedadIndustrial.art197, [.hecho "patenteORegistroObtenidoPorQuienNoTeniaDerechoAElla"], .permite, "afectadoPedirQueSeTransfieranLaSolicitudOElDerechoConcedido"⟩,
  ⟨PropiedadIndustrial.art199, [.hecho "patenteDeProcedimientoParaProductoNuevo", .hecho "productoProducidoPorTerceroSinConsentimiento"], .afirma, "sePresumeObtenidoPorElProcedimientoPatentado"⟩,
  ⟨PropiedadIndustrial.art200, [.hecho "accionCivilPorInfraccion", .minimo "aniosDesdeElConocimientoDeLaInfraccion" 2], .afirma, "caducaLaAccion"⟩,
  ⟨PropiedadIndustrial.art200, [.hecho "accionDeReivindicacionDelDerecho", .minimo "aniosDesdeLaInscripcionDeLaPatenteORegistro" 5], .afirma, "caducaLaAccion"⟩,
  ⟨PropiedadIndustrial.art202, [.hecho "nulidadOAnulacionDeUnDerechoProtegido"], .permite, "plantearseComoAccionExcepcionPerentoriaOReconvencion"⟩,
  ⟨PropiedadIndustrial.art203, [.hecho "accionDeNulidadAbsolutaDeRegistroOPatente"], .afirma, "noCaduca"⟩,
  ⟨PropiedadIndustrial.art203, [.hecho "accionDeAnulacionDeRegistroOPatente", .minimo "aniosDesdeElRegistroOElOtorgamiento" 5], .afirma, "caduca"⟩,
  ⟨PropiedadIndustrial.art205, [.hecho "accionPorCompetenciaDesleal", .minimo "aniosDesdeElConocimientoDelActo" 2], .afirma, "caduca"⟩,
  ⟨PropiedadIndustrial.art206, [.hecho "delitosYFaltasDePropiedadIndustrialTipificados"], .afirma, "laAccionPenalCorrespondeAlMinisterioPublico"⟩
]

end Guatemala
