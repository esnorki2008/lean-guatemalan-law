import Guatemala.Textos.Forestal

namespace Guatemala

/- Lote 142: Ley Forestal (Decreto 101-96), arts. 2–113 seleccionados: INAB, concesiones, incendios,
   plan de manejo, incentivos y delitos forestales (metros cúbicos, años de prisión). -/
def reglasLote142 : List Regla := [
  ⟨Forestal.art2, [.hecho "terrenoCubiertoDeBosqueODeVocacionForestal"], .afirma, "sujetoALaLeyForestalAunqueNoTengaCubiertaForestal"⟩,
  ⟨Forestal.art3, [.hecho "aprovechamientoForestalEnTerrenoNacionalMunicipalOComunal"], .requiere, "concesion"⟩,
  ⟨Forestal.art5, [.hecho "institutoNacionalDeBosques"], .afirma, "entidadEstatalAutonomaDescentralizadaConPersonalidadJuridica"⟩,
  ⟨Forestal.art7, [.hecho "relacionLaboralDelPersonalDelInab"], .afirma, "seRigePorReglamentoInternoYNoPorLaLeyDeServicioCivil"⟩,
  ⟨Forestal.art8, [.hecho "comisionDeMedioAmbienteMunicipal"], .afirma, "apoyaAlInabSinSerInstanciaDeDecision"⟩,
  ⟨Forestal.art9, [.hecho "estructuraSuperiorDelInab"], .afirma, "juntaDirectivaYGerencia"⟩,
  ⟨Forestal.art12, [.hecho "aspiranteAMiembroDeLaJuntaDirectiva"], .requiere, "serGuatemaltecoDeReconocidaHonorabilidad"⟩,
  ⟨Forestal.art13, [.hecho "miembroDeLaJuntaDirectiva", .negativo "ministroDeAgricultura"], .afirma, "electoPorDosAnosConReeleccionDeHastaDosPeriodosAdicionales"⟩,
  ⟨Forestal.art17, [.hecho "nombramientoDelGerente"], .requiere, "concursoDeOposicion"⟩,
  ⟨Forestal.art19, [.hecho "juntaDirectivaYGerente"], .afirma, "solidariamenteResponsablesDelDesempenoDelInab"⟩,
  ⟨Forestal.art23, [.hecho "ejercicioFinancieroDelInab"], .afirma, "delUnoDeEneroAlTreintaYUnoDeDiciembre"⟩,
  ⟨Forestal.art24, [.hecho "operacionesContablesDelInab"], .afirma, "fiscalizadasPorAuditoriaInternaYContraloriaGeneralDeCuentas"⟩,
  ⟨Forestal.art26, [.hecho "concesionesEnTierrasDelEstado"], .afirma, "dosCategoriasAreasConBosqueYAreasDesprovistasDeBosque"⟩,
  ⟨Forestal.art28, [.hecho "concesionEnTierraDesprovistaDeBosque"], .afirma, "paraReforestacionArtificialONatural"⟩,
  ⟨Forestal.art35, [.hecho "bosqueDeMangle"], .afirma, "proteccionDeInteresNacional"⟩,
  ⟨Forestal.art36, [.hecho "servicioDeTransporte"], .obliga, "reportarIncendioForestalAlaAutoridadInmediata"⟩,
  ⟨Forestal.art37, [.hecho "propietarioArrendatarioUOcupanteDeFincaRural"], .obliga, "darAccesoAlPersonalQueCombateIncendiosForestales"⟩,
  ⟨Forestal.art39, [.hecho "propietarioArrendatarioUOcupanteDeAreaForestal"], .obliga, "informarAlInabDeCualquierPlagaOEnfermedadForestal"⟩,
  ⟨Forestal.art41, [.hecho "propietarioQueNoColaboraConElInab"], .afirma, "inabElaboraPlanSanitarioDeEjecucionObligatoria"⟩,
  ⟨Forestal.art53, [.hecho "podaOTalaEnCultivoDeCafeCardamomoOCacao"], .exime, "licenciaDeAprovechamientoForestal"⟩,
  ⟨Forestal.art53, [.hecho "talaOPodaDePlantacionVoluntariaRegistradaEnElInab"], .exime, "licenciaDeAprovechamientoForestal"⟩,
  ⟨Forestal.art55, [.hecho "talaRasa"], .obliga, "reforestarComoMinimoLaExtensionTalada"⟩,
  ⟨Forestal.art55, [.hecho "gerenteDelInab"], .obliga, "informarSemestralmenteALaJuntaDirectiva"⟩,
  ⟨Forestal.art57, [.hecho "aprovechamientoParaProteccionSaneamientoOSalvamentoComprobado"], .exime, "garantiaDeReforestacion"⟩,
  ⟨Forestal.art61, [.hecho "productosForestalesTumbadosPorAprovechamientoIlicito"], .afirma, "quedanADisposicionDelOrganismoJudicial"⟩,
  ⟨Forestal.art63, [.hecho "aserraderosYAduanas"], .afirma, "fiscalizadosPorElInabParaVerificarProcedenciaLicita"⟩,
  ⟨Forestal.art73, [.hecho "incentivoForestal"], .afirma, "seOtorgaUnaSolaVezAPropietariosDeTierrasConVocacionForestal"⟩,
  ⟨Forestal.art77, [.hecho "incentivosOtorgados"], .afirma, "novePorCientoParaSupervisionYAdministracionDelInab"⟩,
  ⟨Forestal.art83, [.hecho "distribucionAnualDeIncentivos"], .afirma, "hastaCincuentaPorCientoAPequenosPropietariosConAreasMenoresDeQuinceHectareas"⟩,
  ⟨Forestal.art83, [.hecho "proyectoBeneficiadoConIncentivos", .maximo "porcentajeDelMontoAnualDeIncentivos" 1], .permite, "recibirIncentivoForestal"⟩,
  ⟨Forestal.art84, [.hecho "fondoForestalPrivativo"], .afirma, "constituidoPorRecursosGeneradosPorLaAplicacionDeLaLey"⟩,
  ⟨Forestal.art88, [.hecho "registroNacionalForestal"], .afirma, "creadoACargoDelInabParaCensarTierrasConBosqueODeVocacionForestal"⟩,
  ⟨Forestal.art94, [.hecho "productosForestalesSinDocumentacion", .intervalo "metrosCubicos" 1 5], .afirma, "multaDelVeinticincoPorCientoDelValorExtraido"⟩,
  ⟨Forestal.art94, [.hecho "productosForestalesSinDocumentacion", .minimo "metrosCubicos" 6, .intervalo "anosDePrision" 1 5], .afirma, "prisionYMultaDelCincuentaPorCientoDelValorExtraido"⟩,
  ⟨Forestal.art95, [.hecho "autoridadQueExtiendeLicenciasSinVerificarLaInformacion", .intervalo "anosDePrision" 1 5], .afirma, "prisionYMultaEquivalenteAlValorDeLaMadera"⟩,
  ⟨Forestal.art96, [.hecho "documentosFalsosParaIncentivosForestales", .intervalo "anosDePrision" 2 6], .afirma, "prisionYMultaDeQuinceMilACienMilQuetzales"⟩,
  ⟨Forestal.art97, [.hecho "danoAlosRecursosForestalesPorIncumplirElPlanDeManejo"], .afirma, "multaNoMenorDeDosMilQuetzalesYProductosAdisposicionDelInab"⟩,
  ⟨Forestal.art99, [.hecho "talaDeArbolesDeEspeciesProtegidas", .intervalo "metrosCubicosDeMaderaEnPie" 1 500], .afirma, "multaDeCuatrocientosADiezMilQuetzales"⟩,
  ⟨Forestal.art99, [.hecho "talaDeArbolesDeEspeciesProtegidas", .minimo "metrosCubicosDeMaderaEnPie" 501, .intervalo "anosDePrision" 1 5, .negativo "arbolEstablecidoPorRegeneracionArtificial"], .afirma, "prisionInconmutableYMultaDeDiezMilACincuentaMilQuetzales"⟩,
  ⟨Forestal.art101, [.hecho "regenteQueIncurreEnFalsedadAnteElInab"], .afirma, "excluidoDelListadoDeProfesionalesHabilitados"⟩,
  ⟨Forestal.art102, [.hecho "funcionarioDelInabQueIncumplePlazosDeTramite"], .afirma, "multaNoMenorDeDosMilQuetzales"⟩
]

end Guatemala
