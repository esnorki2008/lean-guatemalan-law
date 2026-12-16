import Guatemala.Textos.ConsejosDesarrollo
import Guatemala.Textos.ServicioMunicipal

namespace Guatemala

/- Lote 200: Ley de los Consejos de Desarrollo Urbano y Rural (Decreto 11-2002) y Ley del
   Servicio Municipal (Decreto 1-87), artículos restantes con reglas explícitas. -/
def reglasLote200 : List Regla := [
  ⟨ConsejosDesarrollo.art1, [.hecho "sistemaDeConsejosDeDesarrollo"], .afirma, "medioPrincipalDeParticipacionDeLosPueblosMayaXincaGarifunaYNoIndigenaEnLaGestionPublica"⟩,
  ⟨ConsejosDesarrollo.art4, [.hecho "sistemaDeConsejosDeDesarrollo"], .afirma, "integradoPorLosNivelesNacionalRegionalDepartamentalMunicipalYComunitario"⟩,
  ⟨ConsejosDesarrollo.art15, [.hecho "municipioConConsejosComunitarios", .minimo "cantidadDeConsejosComunitarios" 21], .permite, "consejoMunicipalEstablecerConsejosComunitariosDeSegundoNivel"⟩,
  ⟨ConsejosDesarrollo.art19, [.hecho "ampliacionDeLosConsejosNacionalRegionalesYDepartamentales", .hecho "solicitudDeMovimientoSocialOrganizado"], .requiere, "votoDeMayoriaCalificadaDelConsejoCorrespondiente"⟩,
  ⟨ConsejosDesarrollo.art20, [.hecho "decisionDeConsejoDeDesarrollo", .negativo "consensoLogrado"], .afirma, "seTomaPorVotoDeMayoriaSimple"⟩,
  ⟨ConsejosDesarrollo.art21, [.hecho "consejoRegionalODepartamentalDeDesarrollo"], .obliga, "presentarAlMinisterioDeFinanzasPublicasSusRequerimientosFinancieros"⟩,
  ⟨ConsejosDesarrollo.art21, [.hecho "consejoMunicipalDeDesarrollo"], .afirma, "corporacionMunicipalDecideSuFinanciamientoSegunSusRecursos"⟩,
  ⟨ConsejosDesarrollo.art22, [.hecho "miembroDeConsejoDeDesarrollo"], .afirma, "participaAdHonorem"⟩,
  ⟨ConsejosDesarrollo.art23, [.hecho "nivelComunitarioConAlMenosUnaComunidadIndigena"], .requiere, "consejoAsesorIndigenaIntegradoPorSusAutoridadesReconocidas"⟩,
  ⟨ConsejosDesarrollo.art24, [.hecho "consejoDeDesarrollo"], .permite, "crearComisionesDeTrabajoParaOpinarYDesarrollarTemas"⟩,
  ⟨ConsejosDesarrollo.art29, [.hecho "recursosDeFondosSociales"], .afirma, "seAsignanSegunLasPrioridadesDelSistemaDeConsejosDeDesarrollo"⟩,
  ⟨ConsejosDesarrollo.art30, [.hecho "entidadPublica"], .obliga, "cooperarConElSistemaDeConsejosDeDesarrollo"⟩,
  ⟨ServicioMunicipal.art4, [.hecho "personaQueRecibeSalarioDelErarioMunicipalBajoDependenciaDeLaMunicipalidad"], .afirma, "trabajadorMunicipal"⟩,
  ⟨ServicioMunicipal.art30, [.hecho "aspiranteQueLlenaLosRequisitosDelPuesto"], .derecho, "admisionLibreAExamenes"⟩,
  ⟨ServicioMunicipal.art36, [.hecho "requerimientoDeNominaDeCandidatosElegibles", .maximo "diasParaProporcionarLaNomina" 5], .obliga, "oficinaAsesoraProporcionarNominaCertificada"⟩,
  ⟨ServicioMunicipal.art43, [.hecho "trasladoDeEmpleadoMunicipal", .hecho "mismaJerarquia"], .permite, "porSolicitudConInformeFavorableOPorRazonesDelServicioConAnuencia"⟩,
  ⟨ServicioMunicipal.art47, [.hecho "trabajadorMunicipal"], .prohibe, "propagandaPoliticaPartidistaDuranteYEnElLugarDeTrabajo"⟩,
  ⟨ServicioMunicipal.art47, [.hecho "trabajadorMunicipal"], .prohibe, "discriminarPorMotivoPoliticoSocialReligiosoRacialODeSexo"⟩,
  ⟨ServicioMunicipal.art50, [.hecho "madreTrabajadoraEnDiezDeMayo"], .derecho, "asuetoConGoceDeSalario"⟩,
  ⟨ServicioMunicipal.art50, [.hecho "primeroDeEneroOPrimeroDeMayoOQuinceDeSeptiembre"], .derecho, "asuetoConGoceDeSalario"⟩,
  ⟨ServicioMunicipal.art59, [.hecho "infraccionPorAccionUOmisionContraLaLey"], .afirma, "falta"⟩,
  ⟨ServicioMunicipal.art59, [.hecho "faltaPorMeroAccidenteConDebidaDiligencia"], .exime, "responsabilidadYSancion"⟩,
  ⟨ServicioMunicipal.art62, [.hecho "supresionDePuestoPorReduccionForzosaFaltaDeFondosOReorganizacionComprobada"], .permite, "autoridadNominadoraDisponerLaRemocion"⟩,
  ⟨ServicioMunicipal.art62, [.hecho "removidoPorSupresionDePuesto"], .derecho, "reclamarLasPrestacionesDeLey"⟩
]

end Guatemala
