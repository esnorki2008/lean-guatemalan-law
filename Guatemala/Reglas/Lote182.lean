import Guatemala.Textos.PropiedadIndustrial

namespace Guatemala

/- Lote 182: Ley de Propiedad Industrial (Decreto 57-2000), artículos restantes con reglas
   explícitas: objeto, marcas, nombres comerciales, patentes, licencias, diseños, competencia
   desleal, secretos empresariales, acciones y reformas penales. -/
def reglasLote182 : List Regla := [
  ⟨PropiedadIndustrial.art1, [.hecho "leyDePropiedadIndustrial"], .afirma, "protegeSignosDistintivosPatentesModelosDeUtilidadDisenosYSecretosEmpresariales"⟩,
  ⟨PropiedadIndustrial.art16, [.hecho "palabraLetraCifraFiguraOCombinacionConAptitudDistintiva"], .permite, "constituirMarca"⟩,
  ⟨PropiedadIndustrial.art20, [.hecho "signoSinAptitudDistintiva"], .prohibe, "registrarloComoMarca"⟩,
  ⟨PropiedadIndustrial.art22, [.hecho "solicitudDeRegistroDeMarca"], .requiere, "datosDelSolicitanteLugarDeConstitucionYLaMarca"⟩,
  ⟨PropiedadIndustrial.art38, [.hecho "marcaComplejaConElementosDeUsoComunONecesario"], .afirma, "laProteccionNoSeExtiendeAEsosElementos"⟩,
  ⟨PropiedadIndustrial.art55, [.hecho "marcaDeCertificacion"], .afirma, "aplicablesLasNormasGeneralesDeMarcas"⟩,
  ⟨PropiedadIndustrial.art67, [.hecho "registroObtenidoEnContravencionDeLosArticulos20Y21"], .permite, "accionDeNulidadOAnulabilidad"⟩,
  ⟨PropiedadIndustrial.art72, [.hecho "nombreComercialIndistinguibleDeOtroUsadoAnteriormenteEnElMismoGiro"], .afirma, "inadmisibleParaRegistro"⟩,
  ⟨PropiedadIndustrial.art73, [.hecho "titularDeNombreComercial"], .derecho, "actuarContraTercerosQueLoUsenSinConsentimiento"⟩,
  ⟨PropiedadIndustrial.art79, [.hecho "indicacionGeograficaQueCausaErrorOConfusion"], .prohibe, "usarlaEnPublicidadODocumentacionComercial"⟩,
  ⟨PropiedadIndustrial.art83, [.hecho "usoIlegalDeDenominacionDeOrigen"], .afirma, "daLugarAAccionesAunConExpresionesComoTipoOImitacion"⟩,
  ⟨PropiedadIndustrial.art91, [.hecho "simpleDescubrimientoOTeoriaCientifica"], .afirma, "noConstituyeInvencion"⟩,
  ⟨PropiedadIndustrial.art91, [.hecho "programaDeOrdenadorAisladamenteConsiderado"], .afirma, "noConstituyeInvencion"⟩,
  ⟨PropiedadIndustrial.art105, [.hecho "solicitudDePatente"], .requiere, "comprobanteDePagoDescripcionYReivindicacionesPorDuplicado"⟩,
  ⟨PropiedadIndustrial.art106, [.hecho "solicitudDePatente"], .obliga, "registroAnotarFechaHoraYNumeroDeExpedienteYEntregarRecibo"⟩,
  ⟨PropiedadIndustrial.art119, [.hecho "solicitudDePatenteRechazada"], .requiere, "resolucionConLosMotivosDelRechazo"⟩,
  ⟨PropiedadIndustrial.art133, [.hecho "licenciaDePatenteSinEstipulacionEnContrario", .hecho "licenciaNoExclusiva"], .permite, "licenciantOtorgarOtrasLicenciasYExplotarPorSiMismo"⟩,
  ⟨PropiedadIndustrial.art133, [.hecho "licenciaDePatenteSinEstipulacionEnContrario"], .prohibe, "licenciatarioTransferirLaLicenciaOSublicenciar"⟩,
  ⟨PropiedadIndustrial.art137, [.hecho "licenciaObligatoriaPorDependenciaDePatentes", .hecho "avanceTecnicoRelevanteDeImportanciaEconomicaConsiderable"], .requiere, "segundaPatenteConAvanceTecnicoRelevante"⟩,
  ⟨PropiedadIndustrial.art149, [.hecho "elementoDeDisenoDeterminadoEnteramentePorFuncionTecnica", .negativo "aporteNovedosoDelDisenador"], .exime, "proteccionDelDisenoIndustrial"⟩,
  ⟨PropiedadIndustrial.art151, [.hecho "primeraDivulgacionPublicaDelDisenoIndustrial"], .afirma, "adquiereElDerechoALaProteccionLegal"⟩,
  ⟨PropiedadIndustrial.art151, [.hecho "registroDelDisenoIndustrial"], .afirma, "adquiereElDerechoALaProteccionLegal"⟩,
  ⟨PropiedadIndustrial.art154, [.hecho "titularDeDisenoIndustrial"], .derecho, "impedirQueTercerosFabriquenVendanImportenOExploten"⟩,
  ⟨PropiedadIndustrial.art166, [.hecho "clasificacionDeDisenosIndustriales"], .afirma, "ClasificacionInternacionalDeDibujosYModelosIndustriales"⟩,
  ⟨PropiedadIndustrial.art173, [.hecho "actoQueOriginaConfusionORiesgoDeAsociacionConSignoAjeno"], .afirma, "competenciaDesleal"⟩,
  ⟨PropiedadIndustrial.art173, [.hecho "indicacionesFalsasQueDesacreditanProductosOEmpresaAjenos"], .afirma, "competenciaDesleal"⟩,
  ⟨PropiedadIndustrial.art174, [.hecho "informacionConValorComercialMantenidaEnReserva", .hecho "noGeneralmenteConocida", .hecho "medidasRazonablesDeSecreto"], .afirma, "secretoEmpresarial"⟩,
  ⟨PropiedadIndustrial.art175, [.hecho "explotarSecretoEmpresarialSinAutorizacion"], .afirma, "competenciaDesleal"⟩,
  ⟨PropiedadIndustrial.art184, [.hecho "indemnizacionDeDanosYPerjuicios"], .afirma, "calculadaPorLucroCesanteBeneficiosDelInfractorOPrecioDeLicenciaContractual"⟩,
  ⟨PropiedadIndustrial.art201, [.hecho "nulidadDelRegistroDeSignoDistintivoOPatente", .hecho "afectaInteresesDelEstado"], .permite, "procuradorGeneralDeLaNacionPlantearLaAccion"⟩,
  ⟨PropiedadIndustrial.art201, [.hecho "nulidadDelRegistroDeSignoDistintivoOPatente", .hecho "personaAfectada"], .permite, "plantearLaAccionDeNulidad"⟩
]

end Guatemala
