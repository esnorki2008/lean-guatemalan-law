import Guatemala.Textos.Civil
import Guatemala.Textos.Comercio
import Guatemala.Textos.Trabajo
import Guatemala.Textos.Penal
import Guatemala.Textos.ProcesalPenal

namespace Guatemala

/- Lecturas parciales de los artículos de las copias, para un solo sujeto y acto.
   Los nombres que incluyen un supuesto jurídico requieren acreditarlo por separado. -/
private def personas : List Regla := [
  ⟨Civil.art1, [.hecho "nacimiento"], .afirma, "comienzoPersonalidadCivil"⟩,
  ⟨Civil.art1, [.hecho "muerte"], .afirma, "finPersonalidadCivil"⟩,
  ⟨Civil.art1, [.hecho "porNacer", .hecho "efectoFavorable", .hecho "naceEnCondicionesDeViabilidad"],
    .afirma, "consideradoNacidoParaEseEfecto"⟩,
  ⟨Civil.art2, [.hecho "mismoParto"], .afirma, "igualdadDerechosCivilesDependientesDeEdad"⟩,
  ⟨Civil.art3, [.hecho "variosFallecidos", .hecho "imposibleProbarOrdenDeMuertes"], .afirma, "presuncionComorencia"⟩,
  ⟨Civil.art3, [.hecho "presuncionComorencia"], .prohibe, "alegarTransmisionEntreCofallecidos"⟩,
  ⟨Civil.art4, [.hecho "personaIndividual"], .afirma, "identificacionPorNombreInscrito"⟩,
  ⟨Civil.art6, [.hecho "cambioDeNombre"], .requiere, "autorizacionJudicialCambio"⟩,
  ⟨Civil.art6, [.hecho "perjuicioPorCambioDeNombre"], .permite, "oposicionProcesalAlCambio"⟩,
  ⟨Civil.art7, [.hecho "cambioDeNombre"], .obliga, "anotacionMarginalNacimiento"⟩,
  ⟨Civil.art7, [.hecho "cambioDeNombre"], .niega, "cambioPruebaFiliacion"⟩,
  ⟨Civil.art10, [.hecho "perturbacionMentalTransitoria"], .niega, "incapacidadPorSolaPerturbacion"⟩,
  ⟨Civil.art10, [.hecho "declaracionDurantePerturbacionMentalTransitoria"], .afirma, "declaracionVoluntadNula"⟩,
  ⟨Civil.art12, [.hecho "solicitanteMinisterioPublico"], .permite, "solicitarInterdiccion"⟩,
  ⟨Civil.art12, [.hecho "ceseCausalInterdiccion", .hecho "declaracionJudicialDeCeseAInstanciaLegitimada"],
    .afirma, "finInterdiccion"⟩,
  ⟨Civil.art14, [.hecho "incapacidadCivil"], .permite, "ejercerDerechosMedianteRepresentanteLegal"⟩,
  ⟨Civil.art15, [.hecho "municipalidad"], .afirma, "personaJuridicaCivil"⟩,
  ⟨Civil.art16, [.hecho "personaJuridicaCivil"], .afirma, "entidadDistintaDeSusMiembros"⟩
]

private def sociedades : List Regla := [
  ⟨Comercio.art2, [.hecho "enNombrePropio", .hecho "finDeLucro", .hecho "intermediacionCirculacionBienes"],
    .afirma, "comerciante"⟩,
  ⟨Comercio.art3, [.hecho "sociedadFormaMercantil"], .afirma, "comerciante"⟩,
  ⟨Comercio.art4, [.hecho "tituloDeCredito"], .afirma, "cosaMercantil"⟩,
  ⟨Comercio.art4, [.hecho "empresaMercantil"], .afirma, "cosaMercantil"⟩,
  ⟨Comercio.art5, [.hecho "negocioMixtoRegidoPorCodigoDeComercio"], .afirma, "aplicacionCodigoComercio"⟩,
  ⟨Comercio.art6, [.hecho "personaHabilParaContratarYObligarseCivilmente"], .afirma, "capacidadParaSerComerciante"⟩,
  ⟨Comercio.art9, [.hecho "ejercicioExclusivoProfesionLiberal"], .niega, "comerciante"⟩,
  ⟨Comercio.art9, [.hecho "artesanoSoloPorEncargo"], .niega, "comerciante"⟩,
  ⟨Comercio.art10, [.hecho "sociedadAnonima"], .afirma, "sociedadFormaMercantil"⟩,
  ⟨Comercio.art10, [.hecho "sociedadColectiva"], .afirma, "sociedadFormaMercantil"⟩,
  ⟨Comercio.art10, [.hecho "sociedadResponsabilidadLimitada"], .afirma, "sociedadFormaMercantil"⟩,
  ⟨Comercio.art11, [.hecho "conyugesEnActividadMercantilConjunta", .negativo "unoAuxiliarDelOtro"], .afirma, "comerciante"⟩,
  ⟨Comercio.art13, [.hecho "municipalidad"], .niega, "comerciante"⟩,
  ⟨Comercio.art14, [.hecho "sociedadFormaMercantil", .hecho "constituidaConformeCodigo",
    .hecho "inscritaRegistroMercantil"], .afirma, "personalidadPropiaDistintaDeSocios"⟩,
  ⟨Comercio.art15, [.hecho "socioSociedadMercantil"], .prohibe, "pactoReservadoContraEscrituraSocial"⟩,
  ⟨Comercio.art16, [.hecho "constitucionSociedadMercantil"], .requiere, "escrituraPublicaSociedad"⟩,
  ⟨Comercio.art16, [.hecho "modificacionSociedadMercantil"], .requiere, "escrituraPublicaSociedad"⟩
]

private def laborales : List Regla := [
  ⟨Trabajo.art2, [.hecho "personaQueUsaServiciosEnRelacionLaboral", .negativo "exclusionPublicaArt2"], .afirma, "patronoLaboral"⟩,
  ⟨Trabajo.art3, [.hecho "personaIndividual", .hecho "prestaServiciosAPatronoBajoRelacionLaboral"], .afirma, "trabajadorLaboral"⟩,
  ⟨Trabajo.art4, [.hecho "personaIndividual", .hecho "direccionEnNombreDelPatrono"], .afirma, "representantePatronal"⟩,
  ⟨Trabajo.art4, [.hecho "representantePatronal", .hecho "actuacionAnteTrabajadores"], .afirma, "obligacionDirectaPatrono"⟩,
  ⟨Trabajo.art5, [.hecho "intermediarioEnSupuestoArt5", .hecho "patronoBeneficiario"], .afirma, "responsabilidadSolidariaLaboralArt5"⟩,
  ⟨Trabajo.art6, [.hecho "limitacionDerechoAlTrabajoArt6"], .requiere, "resolucionCompetenteFundadaEnLey"⟩,
  ⟨Trabajo.art8, [.hecho "comercioEnZonaDeTrabajo", .negativo "tributoLegal"], .prohibe, "cobrarPorEjercicioDelComercio"⟩,
  ⟨Trabajo.art10, [.hecho "trabajadorLaboral", .hecho "intentoEjercerDerechoLaboral"], .prohibe, "represaliaPorEjercicio"⟩,
  ⟨Trabajo.art10, [.hecho "trabajadorLaboral", .hecho "ejercicioDerechoLaboral"], .prohibe, "represaliaPorEjercicio"⟩,
  ⟨Trabajo.art12, [.hecho "estipulacionRenunciaDerechoLaboralProtegido"], .afirma, "nulidadEstipulacionLaboral"⟩,
  ⟨Trabajo.art12, [.hecho "estipulacionDisminuyeDerechoLaboralProtegido"], .afirma, "nulidadEstipulacionLaboral"⟩,
  ⟨Trabajo.art15, [.hecho "casoNoPrevistoPorNormasLaborales"], .requiere, "primeroPrincipiosDerechoTrabajo"⟩,
  ⟨Trabajo.art18, [.hecho "servicioPersonalObligado", .hecho "dependenciaContinuada",
    .hecho "direccionInmediataODelegada", .hecho "retribucion"], .afirma, "vinculoContratoIndividualTrabajo"⟩,
  ⟨Trabajo.art19, [.hecho "inicioPrestacionEnCondicionesArt18"], .afirma, "contratoTrabajoPerfeccionado"⟩
]

private def garantias : List Regla := [
  ⟨Penal.art3, [.hecho "hechoDuranteLeyTemporal", .negativo "excepcionArt2Penal"], .afirma, "aplicacionLeyTemporal"⟩,
  ⟨Penal.art4, [.hecho "delitoEnTerritorioGuatemalteco", .negativo "excepcionTratado"], .afirma, "aplicacionTerritorialCodigoPenal"⟩,
  ⟨Penal.art7, [.hecho "razonamientoPorAnalogia"], .prohibe, "crearTipoPenalPorAnalogia"⟩,
  ⟨Penal.art7, [.hecho "razonamientoPorAnalogia"], .prohibe, "aplicarSancionPorAnalogia"⟩,
  ⟨Penal.art8, [.hecho "solicitudExtradicion"], .requiere, "delitoComun"⟩,
  ⟨Penal.art9, [.hecho "materiaPenalLeyEspecial", .negativo "disposicionContrariaExpresaOImplicita"], .afirma, "aplicacionSupletoriaCodigoPenal"⟩,
  ⟨Penal.art11, [.hecho "resultadoPrevistoPorAutorDelDelito"], .afirma, "delitoDolosoArt11"⟩,
  ⟨Penal.art12, [.hecho "malPorNegligenciaEnAccionLicita"], .afirma, "delitoCulposoArt12"⟩,
  ⟨Penal.art12, [.hecho "delitoCulposoArt12"], .requiere, "punibilidadExpresaParaSancionarCulpa"⟩,
  ⟨Penal.art13, [.hecho "todosElementosTipificacion"], .afirma, "delitoConsumado"⟩,
  ⟨Penal.art14, [.hecho "finDeCometerDelito", .hecho "inicioExteriorIdoneo",
    .hecho "noConsumacionPorCausasIndependientes"], .afirma, "tentativaArt14"⟩,
  ⟨Penal.art16, [.hecho "desistimientoVoluntarioTrasInicio"], .requiere, "delitoAutonomoParaSancionarActosEjecutados"⟩,
  ⟨Penal.art17, [.hecho "conciertoParaDelito", .hecho "resolucionDeEjecutarlo", .minimo "personasConcertadas" 2], .afirma, "conspiracionArt17"⟩,
  ⟨ProcesalPenal.art2, [.negativo "tipoDelitoOFaltaEnLeyAnterior"], .prohibe, "iniciarProcesoPenal"⟩,
  ⟨ProcesalPenal.art3, [.hecho "sujetoProcesal"], .prohibe, "variarFormasProcesales"⟩,
  ⟨ProcesalPenal.art4, [.hecho "imposicionPenaPenal"], .requiere, "sentenciaFirmeTrasJuicioPrevio"⟩,
  ⟨ProcesalPenal.art6, [.hecho "inicioProcesoPenal"], .requiere, "hechoPuniblePrevio"⟩,
  ⟨ProcesalPenal.art7, [.hecho "juzgamientoPenal"], .requiere, "juecesIndependientesEImparciales"⟩,
  ⟨ProcesalPenal.art10, [.hecho "accionParaImpedirFuncionJurisdiccional"], .prohibe, "impedirFuncionJurisdiccional"⟩,
  ⟨ProcesalPenal.art11, [.hecho "sujetoProcesal"], .obliga, "acatarResolucionesTribunal"⟩,
  ⟨ProcesalPenal.art12, [.hecho "actuacionProcesalReservada"], .requiere, "reservaExpresaPorLey"⟩,
  ⟨ProcesalPenal.art13, [.hecho "tribunalPenal", .negativo "excepcionLegalRenuncia"], .prohibe, "renunciarFuncionJurisdiccional"⟩,
  ⟨ProcesalPenal.art14, [.hecho "procesado", .negativo "sentenciaFirmeResponsabilidad"], .obliga, "tratoComoInocente"⟩,
  ⟨ProcesalPenal.art15, [.hecho "imputado"], .prohibe, "obligarAutoincriminacion"⟩,
  ⟨ProcesalPenal.art289, [.hecho "conocimientoFehacienteHechoPunibleMP"], .obliga, "promoverInvestigacionPenal"⟩
]

def reglasCodigos := personas ++ sociedades ++ laborales ++ garantias

end Guatemala
