import Guatemala.Catalogo

namespace Guatemala

/- Lecturas parciales de las transcripciones locales. Las referencias históricas
   necesitan una hipótesis de lectura explícita. Cada conclusión se limita a
   la cuestión indicada en su objeto, por ejemplo la pertenencia a un intervalo. -/
private def penalYProceso : List Regla := [
  ⟨Penal.art1, [.negativo "penaFijadaEnLeyAnterior"], .prohibe, "imponerPena"⟩,
  ⟨ProcesalPenal.art1, [.negativo "penaFijadaEnLeyAnterior"], .prohibe, "imponerPena"⟩,
  ⟨Penal1889.art2, [.lectura "historico1889", .negativo "sentenciaFirme"], .prohibe, "ejecutarPena"⟩,
  ⟨Penal.art2, [.hecho "leyPenalPosteriorMasFavorable"], .requiere, "aplicarLeyPosteriorFavorable"⟩,
  ⟨Penal.art51, [.hecho "condenaDelitoContraAdministracionPublica"], .prohibe, "conmutarPrision"⟩,
  ⟨Corrupcion.art3, [.hecho "condenaDelitoContraAdministracionPublica"], .prohibe, "conmutarPrision"⟩,
  ⟨ProcesalPenal.art494, [.hecho "errorComprobadoEnComputo"], .permite, "reformarComputoDeOficio"⟩,
  ⟨RegimenPenitenciario.art73, [.hecho "expedienteRedencionElevado"], .afirma, "competenciaJuezEjecucionRedencion"⟩,
  ⟨RegimenPenitenciario.art74, [.hecho "solicitudRedencion", .hecho "participacionEnOtrosHechosPendienteDeResolucionJudicial"], .prohibe, "resolverRedencion"⟩,
  ⟨AceptacionCargos.art2, [.hecho "aceptacionDeCargos"], .requiere, "asesoriaDelDefensor"⟩,
  ⟨AceptacionCargos.art2, [.hecho "aceptacionDeCargos"], .requiere, "consentimientoLibreConscienteVoluntarioInformado"⟩,
  ⟨AceptacionCargos.art4, [.hecho "femicidio"], .prohibe, "rebajaPorAceptacion"⟩,
  ⟨Femicidio.art6, [.hecho "femicidio"], .prohibe, "rebajaPorAceptacion"⟩,
  ⟨AceptacionCargos.art4, [.hecho "delitoLeyNarcoactividad"], .prohibe, "rebajaPorAceptacion"⟩,
  ⟨AceptacionCargos.art6, [.hecho "penaFinalAceptacion", .maximo "mesesPrision" 60,
    .lectura "conmutaLiteral491Sexies"], .permite, "conmutarPrision"⟩,
  ⟨Narcoactividad.art15, [.hecho "penaDeArticuloEnumeradoEnArt15", .maximo "mesesPrision" 60],
    .permite, "conmutarPrision"⟩,
  ⟨Antejuicio.art11, [.hecho "comisionPesquisidora"], .prohibe, "determinarCulpabilidad"⟩,
  ⟨Antejuicio.art11, [.hecho "juezPesquisidor"], .prohibe, "determinarCulpabilidad"⟩,
  ⟨Antejuicio.art19, [.hecho "juezPesquisidorAnteCSJ"], .obliga, "informeEnHasta60Dias"⟩,
  ⟨Femicidio.art5, [.hecho "delitoDecreto22_2008"], .afirma, "accionPublica"⟩,
  ⟨Femicidio.art9, [.hecho "denunciaViolenciaPrivadaContraMujer"], .obliga, "dictarMedidasArt7"⟩,
  ⟨ViolenciaIntrafamiliar.art8, [.hecho "medidaInicialArt7", .negativo "medidaLiteralC",
    .intervalo "mesesMedida" 1 6], .afirma, "dentroDeDuracionOrdinaria"⟩,
  ⟨ViolenciaIntrafamiliar.art8, [.hecho "medidaInicialArt7", .negativo "medidaLiteralC",
    .minimo "mesesMedida" 7], .niega, "dentroDeDuracionOrdinaria"⟩,
  ⟨ViolenciaIntrafamiliar.art8, [.hecho "medidaInicialArt7", .negativo "medidaLiteralC",
    .maximo "mesesMedida" 0], .niega, "dentroDeDuracionOrdinaria"⟩,
  ⟨ViolenciaSexual.art11, [.hecho "victimaDecreto9_2009"], .derecho, "privacidadIdentidadVictimaYFamilia"⟩,
  ⟨DelincuenciaOrganizada.art2, [.maximo "integrantesDelGrupo" 2], .niega, "grupoOrganizadoArt2"⟩,
  ⟨DelincuenciaOrganizada.art2, [.minimo "integrantesDelGrupo" 3], .afirma, "minimoNumericoGrupoArt2"⟩,
  ⟨Armas.art1, [.hecho "materiaArt1Decreto15_2009"], .afirma, "ambitoTerritorialNacional"⟩,
  ⟨Lavado.art27, [.lectura "historico67_2001", .hecho "personaObligada",
    .negativo "destinatarioTribunalOMinisterioPublico"], .prohibe, "revelarSolicitudDeInformacion"⟩,
  ⟨FinanciamientoTerrorismo.art1, [.lectura "historico58_2005",
    .hecho "financiamientoDelTerrorismo"], .afirma, "calificacionLesaHumanidadEnDecreto58_2005"⟩
]

/-- Solo contrasta las escalas de las copias. No decide si procede convertir la multa. -/
private def escala (a : Articulo) (desde hasta : Nat) : List Regla :=
  let supuesto := Condicion.hecho "compararEscalasConversionMulta"
  let x := "quetzalesPorDiaEnEscala"
  [⟨a, [supuesto, .intervalo "quetzalesPorDia" desde hasta], .afirma, x⟩,
   ⟨a, [supuesto, .maximo "quetzalesPorDia" (desde - 1)], .niega, x⟩,
   ⟨a, [supuesto, .minimo "quetzalesPorDia" (hasta + 1)], .niega, x⟩]

private def relacionesCiviles : List Regla := [
  ⟨Civil.art8, [.minimo "edadCumplida" 18], .afirma, "mayoriaDeEdad"⟩,
  ⟨Civil.art8, [.maximo "edadCumplida" 17], .niega, "mayoriaDeEdad"⟩,
  ⟨Ninez.art2, [.intervalo "edadCumplida" 13 17], .afirma, "adolescente"⟩,
  ⟨Ninez.art2, [.minimo "edadCumplida" 18], .niega, "adolescente"⟩,
  ⟨Ninez.art2, [.maximo "edadCumplida" 12], .niega, "adolescente"⟩,
  ⟨Ninez.art5, [.hecho "decisionSobreNinez"], .requiere, "atenderOpinionSegunEdadYMadurez"⟩,
  ⟨Adopciones.art6, [.hecho "pobrezaDeLosPadres"], .niega, "pobrezaPorSiSolaBastaParaAdopcion"⟩,
  ⟨Comercio.art1, [.hecho "negocioJuridicoMercantil", .negativo "disposicionMercantilAplicable"],
    .afirma, "aplicacionSupletoriaCivil"⟩,
  ⟨ProcesalCivilMercantil.art66, [.hecho "resolucionCivilMercantil"], .obliga, "notificarPartesEnFormaLegal"⟩,
  ⟨PropiedadIndustrial.art17, [.hecho "marca"], .requiere, "registroParaAdquirirPropiedadMarca"⟩,
  ⟨GarantiasMobiliarias.art3, [.hecho "garantiaMobiliaria"], .permite, "garantizarObligacionDeTercero"⟩,
  ⟨FirmasElectronicas.art5, [.hecho "comunicacionDentroDelAmbitoLey47_2008"],
    .prohibe, "negarEfectosSoloPorFormaElectronica"⟩,
  ⟨Migracion.art1, [.hecho "persona"], .derecho, "emigrarOInmigrar"⟩,
  ⟨Trabajo.art260, [.hecho "reclamoTrabajadorPorDespido"], .afirma, "plazoPrescripcion30DiasHabilesDesdeTerminacion"⟩,
  ⟨Trabajo.art266, [.hecho "gestionLaboralAnteAutoridadCompetente"], .afirma, "interrupcionPrescripcionLaboral"⟩,
  ⟨ServicioCivil.art80, [.hecho "impugnacionServicioCivilArt80"], .requiere, "escritoDirectorONSECEnTresDiasDesdeNotificacion"⟩,
  ⟨ServicioMunicipal.art1, [.hecho "derechoGarantizadoServicioMunicipal"], .prohibe, "renunciarGarantiaMinima"⟩,
  ⟨OrganismoJudicial.art3, [.hecho "observanciaDeLaLey"], .prohibe, "alegarIgnoranciaContraObservancia"⟩,
  ⟨CarreraJudicial.art63, [.hecho "resolucionJuntaDisciplinaJudicial"], .permite, "apelacionOralAlNotificarse"⟩,
  ⟨CarreraJudicial.art63, [.hecho "resolucionJuntaDisciplinaJudicial"], .permite, "apelacionEscritaEnTresDiasDesdeNotificacion"⟩
]

private def administracion : List Regla := [
  ⟨Municipal.art60, [.hecho "concejoMunicipal"], .obliga, "facilitarInformacionYParticipacionCiudadana"⟩,
  ⟨Municipal.art117, [.hecho "concejoMunicipal", .hecho "usoPrestamosInternosOExternos"],
    .obliga, "informarDestinoYEjecucionPrestamosEnFebrero"⟩,
  ⟨ConsejosDesarrollo.art12, [.hecho "consejoMunicipalDesarrollo"], .obliga, "facilitarPriorizacionComunitaria"⟩,
  ⟨Descentralizacion.art19, [.hecho "comunidadOrganizadaConformeALey", .hecho "participacionDirectaProgramaDescentralizacionLocal"],
    .permite, "auditoriaSocialDelPrograma"⟩,
  ⟨AccesoInformacion.art10, [.hecho "sujetoObligadoConComprasDirectas"], .obliga, "publicarListadoComprasDirectas"⟩,
  ⟨AccesoInformacion.art22, [.hecho "datosPersonalesSensibles"], .afirma, "informacionConfidencial"⟩,
  ⟨AccesoInformacion.art42, [.hecho "solicitudInformacionAdmitida", .negativo "prorrogaArt43"],
    .obliga, "resolverEnDiezDiasSiguientes"⟩,
  ⟨AccesoInformacion.art43, [.hecho "solicitudInformacionAdmitida", .hecho "volumenYExtensionJustificanProrroga"],
    .permite, "prorrogarHastaDiezDiasMas"⟩,
  ⟨AccesoInformacion.art43, [.hecho "prorrogaArt43"], .obliga, "avisarEnDosDiasAnterioresAlVencimiento"⟩,
  ⟨Probidad.art21, [.hecho "datosDeclaracionJuradaPatrimonial"], .prohibe, "divulgarDatosPatrimonialesDeclarados"⟩,
  ⟨Contraloria.art9, [.hecho "personalContraloria", .hecho "informacionObtenidaDuranteAuditoria"],
    .obliga, "guardarConfidencialidadYReserva"⟩,
  ⟨Contrataciones.art4, [.hecho "entidadPublica"], .obliga, "programarComprasAntesDeInicioEjercicio"⟩,
  ⟨ReglamentoContrataciones1992.art55, [.lectura "historico1056_92", .hecho "correspondeLicitacionOCotizacionPorMonto",
    .hecho "divisionDeliberadaParaEvadirProcedimiento"], .afirma, "fraccionamientoSegun1056_92"⟩,
  ⟨OrganismoLegislativo.art40, [.hecho "dictamenComisionLegislativa", .negativo "prorrogaArt40"],
    .obliga, "dictaminarEnHasta45DiasHabilesDesdeRecepcion"⟩,
  ⟨Presupuesto.art17Bis, [.hecho "maximaAutoridadEntidadPublica"], .obliga, "publicarPlanesEIndicadoresEnSitioWeb"⟩,
  ⟨Presupuesto.art53Bis, [.hecho "proyectoArt53Bis", .hecho "prestamoExterno"], .requiere, "informeMensual"⟩,
  ⟨Presupuesto.art53Bis, [.hecho "proyectoArt53Bis", .hecho "donacionExterna"], .requiere, "informeBimestral"⟩,
  ⟨ReglamentoPresupuesto.art55, [.hecho "proyectoArt53Bis", .hecho "donacionExterna"], .requiere, "informeBimestral"⟩,
  ⟨ReglamentoPresupuesto.art55, [.hecho "informeArt53Bis"], .requiere, "formatoDelEnteRector"⟩,
  ⟨Transito.art15, [.hecho "conducirVehiculoViaPublica"], .requiere, "habilitacionPorLicencia"⟩,
  ⟨TransitoCompilado.art186, [.lectura "reglamentoTransitoCompilado", .hecho "desacuerdoInicialArt186"],
    .afirma, "plazoCincoDiasDesdeInfraccion"⟩,
  ⟨AnimalesPeligrosos.art3, [.hecho "aplicacionDecreto22_2003"], .afirma, "competenciaGobernacionPorGobernacionesDepartamentales"⟩
]

private def economia : List Regla := [
  ⟨Tributario.art1, [.hecho "relacionTributariaAduanera"], .afirma, "aplicacionSupletoriaCodigoTributario"⟩,
  ⟨Tributario.art1, [.hecho "relacionTributariaMunicipal"], .afirma, "aplicacionSupletoriaCodigoTributario"⟩,
  ⟨ActualizacionTributaria.art36, [.hecho "inscritoRegimenUtilidadesActividadesLucrativas"],
    .afirma, "tipo25PorCientoSobreBaseImponible"⟩,
  ⟨IVA.art47, [.lectura "copiaIVA", .hecho "inscritoRegimenPequenoContribuyente"],
    .afirma, "tipo5PorCientoIngresosBrutosMensualesVentasYServicios"⟩,
  ⟨Bancos.art1, [.hecho "fusionDeBancos"], .afirma, "materiaDecreto19_2002"⟩,
  ⟨MercadoValores.art4, [.hecho "ofertaPublicaDeValoresSujetaALey"], .requiere, "inscripcionPreviaDeValores"⟩,
  ⟨Almacenes.art1, [.hecho "almacenGeneralDeposito"], .afirma, "institucionAuxiliarDeCredito"⟩,
  ⟨Almacenes.art1, [.hecho "almacenGeneralDeposito"], .requiere, "sociedadAnonimaGuatemalteca"⟩,
  ⟨SociedadesFinancieras.art1, [.hecho "sociedadFinancieraPrivada"], .afirma, "intermediarioEspecializadoBancoInversion"⟩,
  ⟨SupervisionFinanciera.art1, [.hecho "sociedadFinancieraPrivada"], .afirma, "bajoVigilanciaSIB"⟩,
  ⟨SupervisionFinanciera.art1, [.hecho "almacenGeneralDeposito"], .afirma, "bajoVigilanciaSIB"⟩,
  ⟨Microfinanzas.art3, [.hecho "enteMicrofinanzasSinFinesDeLucro"], .prohibe, "captarDepositosDeTerceros"⟩,
  ⟨Microfinanzas.art3, [.hecho "enteMicrofinanzasSinFinesDeLucro"], .prohibe, "emitirDeuda"⟩,
  ⟨Monetaria.art2, [.hecho "emisionMonedaNacional"], .requiere, "emisorBancoDeGuatemala"⟩,
  ⟨BancoGuatemala.art4, [.hecho "emisionMonedaNacional"], .requiere, "emisorBancoDeGuatemala"⟩,
  ⟨Divisas.art1, [.hecho "operacionConDivisas"], .permite, "pagarConDivisas"⟩
]

private def desarrollo : List Regla := [
  ⟨Salud.art6, [.hecho "habitante", .hecho "informacionSobreSuSalud"], .derecho, "informacionComprensible"⟩,
  ⟨Salud.art6, [.hecho "habitante", .hecho "atencionDeSuSalud"], .derecho, "intimidadYSecretoProfesional"⟩,
  ⟨Idiomas.art15, [.hecho "servicioPublicoDeSalud"], .obliga, "atenderEnIdiomaDeComunidad"⟩,
  ⟨Idiomas.art15, [.hecho "servicioPublicoDeJusticia"], .obliga, "atenderEnIdiomaDeComunidad"⟩,
  ⟨Educacion.art33, [.hecho "estadoEnMateriaEducativa"], .obliga, "garantizarLibertadEnsenanzaYCriterioDocente"⟩,
  ⟨DesarrolloSocial.art3, [.hecho "persona"], .derecho, "derechosYLibertadesConstitucionales"⟩,
  ⟨DignificacionMujer.art3, [.hecho "exclusionPorSexo", .hecho "menoscaboResultanteDerechosMujer"],
    .afirma, "discriminacionContraLaMujer"⟩,
  ⟨SeguridadAlimentaria.art2, [.hecho "discriminacionPorIdiomaEnAccesoAlimentos"],
    .prohibe, "discriminarEnAccesoAlimentos"⟩,
  ⟨Vivienda.art1, [.hecho "politicaDeViviendaDecreto9_2012"], .afirma, "finAccesoAViviendaDigna"⟩,
  ⟨FondoTierras.art2, [.hecho "fontierras"], .afirma, "institucionPublicaParaAccesoATierra"⟩,
  ⟨Catastro.art2, [.hecho "mantenimientoCatastroNacional"], .afirma, "competenciaRIC"⟩,
  ⟨MedioAmbiente.art8, [.hecho "proyectoPuedeDeteriorarAmbiente"], .requiere, "estudioImpactoAmbientalPrevio"⟩,
  ⟨Mineria.art20, [.hecho "solicitudLicenciaExplotacionMinera"], .requiere, "estudioImpactoAmbientalParaLicencia"⟩,
  ⟨Forestal.art88, [.hecho "registroNacionalForestal"], .afirma, "aCargoDelINAB"⟩,
  ⟨AreasProtegidas.art2, [.hecho "areaProtegida"], .afirma, "integraSIGAP"⟩,
  ⟨RegistroForestal.art25, [.lectura "registroForestal2015", .hecho "empresaInscritaRNF"],
    .obliga, "exhibirConstanciaInscripcionEnLugarVisible"⟩
]

def reglasAdicionales : List Regla :=
  penalYProceso ++ escala Penal.art55 5 100 ++ escala ProcesalPenal.art499 1 25 ++
  relacionesCiviles ++ administracion ++ economia ++ desarrollo

end Guatemala
