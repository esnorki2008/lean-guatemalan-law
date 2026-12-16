import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 222: Código Civil (Decreto Ley 106), personas, ausencia, matrimonio, alimentos,
   tutela y Registro Civil: artículos restantes con reglas explícitas (libro I). -/
def reglasLote222 : List Regla := [
  ⟨Civil.art4, [.hecho "hijoDeMadreSoltera"], .afirma, "inscritoConLosApellidosDeLaMadre"⟩,
  ⟨Civil.art4, [.hecho "menorInscritoConUnSoloApellido"], .permite, "madreOQuienEjerzaLaPatriaPotestadAmpliarLaInscripcionConLosDosApellidos"⟩,
  ⟨Civil.art5, [.hecho "personaQueUsaPublicaYConstantementeNombreDistintoAlDeLaPartida"], .permite, "establecerSuIdentificacionPorDeclaracionJuradaEnEscrituraPublica"⟩,
  ⟨Civil.art7, [.hecho "identificacionOCambioDeNombre"], .afirma, "noModificaLaCondicionCivilNiProbaLaFiliacion"⟩,
  ⟨Civil.art15, [.hecho "estadoMunicipalidadIglesiaOUniversidadDeSanCarlos"], .afirma, "personaJuridica"⟩,
  ⟨Civil.art15, [.hecho "asociacionSinFinesLucrativosConConstitucionAprobada"], .afirma, "personaJuridica"⟩,
  ⟨Civil.art15, [.hecho "sociedadOConsorcioConFinesLucrativosPermitidosPorLaLey"], .afirma, "personaJuridica"⟩,
  ⟨Civil.art23, [.hecho "integrantesDeComiteSinPersonalidadParaFinesDeBeneficencia"], .afirma, "responsablesSolidariamenteDeLosFondosRecaudados"⟩,
  ⟨Civil.art26, [.hecho "asociacionDisuelta", .negativo "destinoPrevistoEnLosEstatutos"], .afirma, "bienesVacantesAplicadosPorLaAutoridadQueAcuerdaLaDisolucion"⟩,
  ⟨Civil.art29, [.hecho "autorizacionACompaniaOAsociacionExtranjera", .negativo "mandatarioExpensadoYArraigadoConFacultades"], .prohibe, "darLaAutorizacion"⟩,
  ⟨Civil.art30, [.hecho "companiaOAsociacionExtranjeraConNegociosEnLaRepublica"], .obliga, "establecerAgenciasLlevarContabilidadEnEspanolYSometerseALosTribunales"⟩,
  ⟨Civil.art31, [.hecho "companiaExtranjeraQueInfringeLasObligacionesDelArticuloAnterior"], .permite, "clausuraPorLaAutoridadAdministrativa"⟩,
  ⟨Civil.art31, [.hecho "entidadOSociedadPorAccionesConInteresOOrdenPublicoComprometido"], .permite, "intervencionPorElEjecutivo"⟩,
  ⟨Civil.art39, [.hecho "personaJuridicaConAgenciaOSucursalPermanente"], .afirma, "domicilioEnElLugarDeLaSucursalRespectoDeSusActos"⟩,
  ⟨Civil.art51, [.hecho "guardadorDelAusente"], .derecho, "retribucionAnualFijadaPorElJuezDePrimeraInstancia"⟩,
  ⟨Civil.art72, [.hecho "administradorOPoseedorDefinitivoDeBienesDelAusente", .hecho "regresoDelAusente"], .obliga, "entregaInmediataDeLosBienes"⟩,
  ⟨Civil.art74, [.hecho "efectosPatrimonialesDeLaAusenciaYMuertePresunta"], .afirma, "regidosPorLaLeyDelLugarDondeEstanLosBienes"⟩,
  ⟨Civil.art104, [.hecho "matrimonioFueraDeLaSedeMunicipal", .hecho "interesadosFacilitanElTransporte"], .obliga, "alcaldeConcurrirAlLugar"⟩,
  ⟨Civil.art106, [.hecho "funcionarioQuePoneObstaculoIndebidoAlMatrimonio"], .permite, "interesadosOcurrirAlJuezDePrimeraInstanciaODePaz"⟩,
  ⟨Civil.art174, [.hecho "manifestacionDeUnionDeHecho"], .requiere, "actaDelAlcaldeEscrituraPublicaOActaNotarial"⟩,
  ⟨Civil.art185, [.hecho "cesacionDeUnionDeHechoConDiligenciasCumplidas"], .obliga, "darAvisoAlRegistroCivilParaLaAnotacion"⟩,
  ⟨Civil.art192, [.hecho "vinculoEntreUnConyugeYLosParientesConsanguineosDelOtro"], .afirma, "parentescoDeAfinidad"⟩,
  ⟨Civil.art250, [.hecho "rehabilitacionDelAdoptanteParaLaPatriaPotestad"], .afirma, "laAdopcionQuedaEnVigor"⟩,
  ⟨Civil.art251, [.hecho "resolucionJudicialSobreAdopcion"], .obliga, "certificarlaParaElRegistroCivilYDeLaPropiedad"⟩,
  ⟨Civil.art286, [.hecho "deudaDeLaMujerParaAlimentosPorOmisionDelPadre"], .afirma, "elPadreEsResponsableDelPago"⟩,
  ⟨Civil.art291, [.hecho "alimentosPorContratoOTestamento"], .afirma, "noPerjudicaLaPreferenciaDeLosParientesDelObligado"⟩,
  ⟨Civil.art309, [.hecho "menorInternadoSinPadresAscendientesNiHermanos"], .permite, "institutoConfiarloAPersonaDeNotoriaMoralidadConMediosEconomicos"⟩,
  ⟨Civil.art312, [.hecho "bienesDelMenorOIncapacitadoFueraDelDomicilio"], .afirma, "facultadesDelTutorSegunLaLeyDelLugarDeLosBienes"⟩,
  ⟨Civil.art339, [.hecho "protutorEnEjercicioDeLaTutela", .hecho "derechosDelMenorEnOposicionConElTutor"], .obliga, "defenderLosDerechosDelMenorEnJuicioYFueraDeEl"⟩,
  ⟨Civil.art370, [.hecho "actaDelRegistroCivil"], .afirma, "pruebaElEstadoCivil"⟩,
  ⟨Civil.art379, [.hecho "actaDelRegistroCivil"], .requiere, "numeracionCardinalYOrdenRigurosoDeFechas"⟩,
  ⟨Civil.art380, [.hecho "actaRelacionadaConOtra"], .obliga, "anotarLaPartidaALaQueHaceReferenciaOModifica"⟩,
  ⟨Civil.art389, [.hecho "registroParroquialDeNacidosAntesDelRegistroCivil"], .afirma, "pruebaElEstadoCivil"⟩,
  ⟨Civil.art396, [.hecho "datosDeNacimientoSospechososDeFalsedad"], .obliga, "registradorConstituirseConTestigosEnElLugarDelNacimiento"⟩,
  ⟨Civil.art398, [.hecho "hijoNacidoFueraDeMatrimonio", .negativo "declaracionDelPadrePorSiOMandatarioEspecial"], .prohibe, "designarAlPadreEnLaPartida"⟩,
  ⟨Civil.art402, [.hecho "nacimientoABordoDeBuqueNacionalEnAguasDeLaRepublica"], .obliga, "capitanPonerloEnConocimientoDeLaAutoridadDelPrimerPuertoNacional"⟩
]

end Guatemala
