import Guatemala.Textos.AutoridadPortuaria

namespace Guatemala

/- Lote 158: Ley de la Autoridad Designada del Sistema Portuario Nacional (Decreto 26-2024), arts. 1–49
   seleccionados: ente rector, política y plan portuarios, tarifas, protección y multas en DEG. -/
def reglasLote158 : List Regla := [
  ⟨AutoridadPortuaria.art1, [.hecho "leyDeLaAutoridadDesignada"], .afirma, "naturalezaPublicaQueNormaLaActividadPortuaria"⟩,
  ⟨AutoridadPortuaria.art2, [.hecho "personaQueDesarrollaActividadPortuaria"], .afirma, "sujetaALaLeyAunqueSeaNacionalOExtranjera"⟩,
  ⟨AutoridadPortuaria.art4, [.hecho "actividadPortuaria"], .afirma, "servicioDeUtilidadPublicaPrestablePorEntidadesPublicasPrivadasOMixtas"⟩,
  ⟨AutoridadPortuaria.art5, [.hecho "ministerioDeComunicacionesInfraestructuraYVivienda"], .afirma, "enteRectorDelSectorPortuarioYAutoridadPortuariaNacional"⟩,
  ⟨AutoridadPortuaria.art8, [.hecho "autoridadDesignadaDelSistemaPortuario"], .afirma, "velaPorElDesarrolloYNormaRegulaYSupervisaElSistema"⟩,
  ⟨AutoridadPortuaria.art13, [.hecho "politicaPortuariaNacional", .maximo "anosEntreRevisiones" 2], .obliga, "revisarlaOActualizarla"⟩,
  ⟨AutoridadPortuaria.art14, [.hecho "planNacionalIntegralDeDesarrolloPortuario"], .requiere, "aprobacionDelEnteRector"⟩,
  ⟨AutoridadPortuaria.art15, [.hecho "planNacionalIntegralDeDesarrolloPortuario", .maximo "anosEntreRevisiones" 2], .permite, "revisarloAjustarloOModificarlo"⟩,
  ⟨AutoridadPortuaria.art16, [.hecho "registroNacionalDeProteccionPortuaria"], .afirma, "administradoPorLaCoordinacionOperativa"⟩,
  ⟨AutoridadPortuaria.art18, [.hecho "tarifaPorMovimientoDeCarga", .maximo "anosEntreRegistros" 2], .obliga, "registrarElPliegoTarifario"⟩,
  ⟨AutoridadPortuaria.art18, [.hecho "cobroDeTarifasPortuarias"], .requiere, "pliegoTarifarioRegistrado"⟩,
  ⟨AutoridadPortuaria.art19, [.hecho "solicitudDeInscripcionDeTarifas"], .obliga, "registroPortuarioEntregarConstanciaDeRecepcion"⟩,
  ⟨AutoridadPortuaria.art20, [.hecho "autoridadDesignada"], .obliga, "velarPorElCumplimientoDelCodigoPbip"⟩,
  ⟨AutoridadPortuaria.art21, [.hecho "proteccionDeInstalacionesPortuariasBuquesPersonasYCarga"], .afirma, "responsabilidadDelAdministradorPortuarioYOperadores"⟩,
  ⟨AutoridadPortuaria.art22, [.hecho "incidenteConDanosEnElSistemaPortuario", .maximo "horasParaInformar" 48], .obliga, "administracionDelPuertoInformarALaAutoridadDesignada"⟩,
  ⟨AutoridadPortuaria.art23, [.hecho "infraccionALaLeyDelSistemaPortuario"], .afirma, "laCoordinacionEjecutivaPuedeInvestigarYSancionar"⟩,
  ⟨AutoridadPortuaria.art25, [.hecho "multasDeLaLey"], .afirma, "seExpresanEnDerechosEspecialesDeGiro"⟩,
  ⟨AutoridadPortuaria.art26, [.hecho "clasificacionDeInfracciones"], .afirma, "levesGravesYGravisimas"⟩,
  ⟨AutoridadPortuaria.art31, [.hecho "infraccionLeve", .intervalo "derechosEspecialesDeGiroDeMulta" 10000 30000], .afirma, "multaPorInfraccionLeve"⟩,
  ⟨AutoridadPortuaria.art31, [.hecho "infraccionGrave", .intervalo "derechosEspecialesDeGiroDeMulta" 30001 90000], .afirma, "multaPorInfraccionGrave"⟩,
  ⟨AutoridadPortuaria.art31, [.hecho "infraccionGravisima", .intervalo "derechosEspecialesDeGiroDeMulta" 90001 190000], .afirma, "multaPorInfraccionGravisima"⟩,
  ⟨AutoridadPortuaria.art32, [.hecho "reincidenciaEnInfraccionDeLaMismaNaturaleza"], .afirma, "multaAumentadaEnCincuentaPorCiento"⟩,
  ⟨AutoridadPortuaria.art33, [.hecho "resolucionQueImponeSancion"], .obliga, "ordenarMedidasCorrectivasOPreventivas"⟩,
  ⟨AutoridadPortuaria.art34, [.hecho "procedimientoSancionador"], .afirma, "puedeIniciarseDeOficioOPorDenuncia"⟩,
  ⟨AutoridadPortuaria.art35, [.hecho "multaCanceladaEnSuTotalidad", .maximo "diasHabilesDesdeLaNotificacion" 10], .derecho, "descuentoDelVeintePorCientoDeLaMulta"⟩,
  ⟨AutoridadPortuaria.art36, [.hecho "facultadParaDeterminarInfracciones", .intervalo "anosDePrescripcion" 5 5], .afirma, "prescribeACincoAnos"⟩,
  ⟨AutoridadPortuaria.art37, [.hecho "retrasoEnElPagoDeLaMulta", .minimo "diasHabilesDeRetraso" 11], .afirma, "interesLegalSobreElMontoDeLaMulta"⟩,
  ⟨AutoridadPortuaria.art38, [.hecho "resolucionDeSancionDeLaCoordinacionEjecutiva"], .permite, "recursosAdministrativosDeLaLeyContenciosoAdministrativa"⟩,
  ⟨AutoridadPortuaria.art39, [.hecho "vigenciaDeLaLey"], .afirma, "autoridadDesignadaIniciaFuncionesInmediatamente"⟩,
  ⟨AutoridadPortuaria.art40, [.hecho "integracionDeLaPrimeraCoordinacionGeneral", .maximo "diasHabilesParaDesignarMiembros" 10], .obliga, "designarSusMiembros"⟩,
  ⟨AutoridadPortuaria.art43, [.hecho "primeraPoliticaPortuariaNacional", .maximo "mesesDesdeLaPrimeraSesion" 6], .obliga, "emitirse"⟩,
  ⟨AutoridadPortuaria.art44, [.hecho "primerPlanNacionalIntegralDeDesarrolloPortuario", .maximo "mesesDesdeLaPrimeraPolitica" 3], .obliga, "emitirse"⟩,
  ⟨AutoridadPortuaria.art45, [.hecho "registroPortuario", .maximo "mesesDesdeLaVigencia" 6], .obliga, "iniciarFunciones"⟩,
  ⟨AutoridadPortuaria.art47, [.hecho "entidadPortuaria", .maximo "mesesDesdeLaVigencia" 6], .obliga, "adecuarseALaLey"⟩,
  ⟨AutoridadPortuaria.art48, [.hecho "reglamentoDeLaLey", .maximo "mesesDesdeLaVigencia" 6], .obliga, "autoridadDesignadaEnviarloParaAprobacionDelEnteRector"⟩,
  ⟨AutoridadPortuaria.art49, [.hecho "anteproyectoDeLeyGeneralDelSistemaPortuario", .maximo "diasDesdeLaPublicacion" 120], .obliga, "organismoEjecutivoPresentarlo"⟩
]

end Guatemala
