import Guatemala.Textos.CreditoHipotecario

namespace Guatemala

/- Lote 143: Ley Orgánica del Crédito Hipotecario Nacional (Decreto 25-79), arts. 1–74 seleccionados
   (texto con ruido de OCR: solo se modelan los artículos claros). -/
def reglasLote143 : List Regla := [
  ⟨CreditoHipotecario.art1, [.hecho "creditoHipotecarioNacional"], .afirma, "institucionBancariaDelEstadoDescentralizadaYAutonoma"⟩,
  ⟨CreditoHipotecario.art3, [.hecho "creditoHipotecarioNacional"], .afirma, "domicilioEnElDepartamentoDeGuatemalaConSucursalesDentroYFueraDelPais"⟩,
  ⟨CreditoHipotecario.art4, [.hecho "liquidacionDelCreditoHipotecario"], .afirma, "elEstadoAsumeTodoElActivoYPasivo"⟩,
  ⟨CreditoHipotecario.art5, [.hecho "creditoHipotecarioNacional"], .afirma, "intermediacionFinancieraConCaptacionDeRecursosDelPublico"⟩,
  ⟨CreditoHipotecario.art9, [.hecho "obligacionesConDepositantesYAcreedores"], .afirma, "respaldadasPorCapitalReservasYGarantiaDelEstado"⟩,
  ⟨CreditoHipotecario.art10, [.hecho "juntaDirectiva"], .afirma, "sieteMiembrosTitularesYTresSuplentes"⟩,
  ⟨CreditoHipotecario.art11, [.hecho "directorDelCredito"], .requiere, "guatemaltecoDeReconocidaHonorabilidadYAcreditadaCompetencia"⟩,
  ⟨CreditoHipotecario.art12, [.hecho "directorDelCredito"], .afirma, "gozaDeAbsolutaIndependenciaEnElEjercicioDeSuCargo"⟩,
  ⟨CreditoHipotecario.art13, [.hecho "presidenteYVicepresidenteDeLaJunta"], .afirma, "cargoPorTiempoIndefinidoYRemocionPorElPresidenteDeLaRepublica"⟩,
  ⟨CreditoHipotecario.art13, [.hecho "directorQueNoEsPresidenteNiVicepresidente", .intervalo "anosDeCargo" 4 4], .afirma, "periodoDeCuatroAnosConReeleccion"⟩,
  ⟨CreditoHipotecario.art14, [.hecho "ausenciaDelPresidenteDelCredito"], .afirma, "loSustituyeElVicepresidente"⟩,
  ⟨CreditoHipotecario.art15, [.hecho "directorSuplenteNoSustituyente"], .afirma, "asisteConVozPeroSinVotoCuandoEsCitado"⟩,
  ⟨CreditoHipotecario.art17, [.hecho "directorConSentenciaCondenatoriaFirme"], .afirma, "causaDeRemocion"⟩,
  ⟨CreditoHipotecario.art20, [.hecho "autoDePrisionContraUnDirector"], .afirma, "quedaSuspensoEnSusFunciones"⟩,
  ⟨CreditoHipotecario.art21, [.hecho "directorDeclaradoEnConcursoOQuiebra"], .afirma, "quedaVacanteSuCargo"⟩,
  ⟨CreditoHipotecario.art22, [.hecho "juntaDirectiva", .minimo "sesionesPorSemana" 1], .obliga, "sesionar"⟩,
  ⟨CreditoHipotecario.art23, [.hecho "juntaDirectiva", .minimo "directoresPresentes" 5], .requiere, "quorum"⟩,
  ⟨CreditoHipotecario.art24, [.hecho "resolucionDeLaJuntaDirectiva"], .afirma, "mayoriaAbsolutaDeVotosYEmpateConDobleVotoDelPresidente"⟩,
  ⟨CreditoHipotecario.art24, [.hecho "votacionDeLaJuntaDirectiva", .negativo "directorQueDebeRetirarse"], .prohibe, "abstenerseDeVotar"⟩,
  ⟨CreditoHipotecario.art25, [.hecho "personaInvitadaPorLaJuntaDirectiva"], .afirma, "participaConVozPeroSinVoto"⟩,
  ⟨CreditoHipotecario.art27, [.hecho "juntaDirectiva"], .afirma, "autoridadMaximaDelCreditoHipotecarioNacional"⟩,
  ⟨CreditoHipotecario.art31, [.hecho "directorConVotoRazonadoDeOposicionEnActa"], .exime, "responsabilidadPorLaResolucion"⟩,
  ⟨CreditoHipotecario.art32, [.hecho "directorQueRevelaInformacionConfidencial"], .afirma, "incurreEnResponsabilidad"⟩,
  ⟨CreditoHipotecario.art33, [.hecho "presidenteYVicepresidenteDelCredito"], .afirma, "ejercenSusCargosATiempoCompleto"⟩,
  ⟨CreditoHipotecario.art35, [.hecho "ausenciaDelPresidente"], .afirma, "elVicepresidenteLoSustituye"⟩,
  ⟨CreditoHipotecario.art36, [.hecho "presidenteOVicepresidenteDelCredito"], .prohibe, "ejercerOtroCargoOOcupacionSalvoDocenteOAsistencial"⟩,
  ⟨CreditoHipotecario.art37, [.hecho "gerenteGeneral"], .afirma, "mismosRequisitosProhibicionesEIncompatibilidadesQueElPresidente"⟩,
  ⟨CreditoHipotecario.art38, [.hecho "gerenteGeneral"], .afirma, "jefeSuperiorDeLasDependenciasYDelPersonal"⟩,
  ⟨CreditoHipotecario.art40, [.hecho "ausenciaTemporalDelGerenteGeneral"], .afirma, "loSustituyeElSubgerenteDesignadoPorLaJunta"⟩,
  ⟨CreditoHipotecario.art44, [.hecho "creditoFiduciario", .maximo "anosDePlazo" 3], .permite, "concederlo"⟩,
  ⟨CreditoHipotecario.art44, [.hecho "creditoPrendario", .maximo "anosDePlazo" 5], .permite, "concederlo"⟩,
  ⟨CreditoHipotecario.art44, [.hecho "creditoHipotecario", .maximo "anosDePlazo" 25], .permite, "concederlo"⟩,
  ⟨CreditoHipotecario.art44, [.hecho "creditoHipotecario", .maximo "porcentajeDelAvaluo" 70], .permite, "concederlo"⟩,
  ⟨CreditoHipotecario.art48, [.hecho "creditoHipotecarioParteEnActuacionJudicial"], .exime, "prestarFianzaOGarantia"⟩,
  ⟨CreditoHipotecario.art49, [.hecho "obligacionesPorDepositosYEmisionDeTitulos"], .afirma, "garantiaIncondicionalEIlimitadaDelEstado"⟩,
  ⟨CreditoHipotecario.art53, [.hecho "bienesAdjudicadosNoDispuestos", .maximo "anosDespuesDeLaEscritura" 1], .derecho, "anteriorPropietarioRecuperarLosBienes"⟩,
  ⟨CreditoHipotecario.art54, [.hecho "valoresYObligacionesEmitidos", .maximo "anosDePlazo" 25], .permite, "emitirlos"⟩,
  ⟨CreditoHipotecario.art59, [.hecho "documentoExpedidoPorElCredito"], .afirma, "autenticoSinReconocimientoJudicialMientrasNoSeProbeLoContrario"⟩,
  ⟨CreditoHipotecario.art61, [.hecho "vigilanciaYFiscalizacionDelCredito"], .afirma, "correspondeALaSuperintendenciaDeBancos"⟩,
  ⟨CreditoHipotecario.art64, [.hecho "auditorInterno"], .afirma, "nombradoPorLaJuntaDirectiva"⟩,
  ⟨CreditoHipotecario.art65, [.hecho "auditorInterno"], .obliga, "informarMensualmenteALaJuntaDirectiva"⟩,
  ⟨CreditoHipotecario.art68, [.hecho "ejercicioContableDelCredito"], .afirma, "corresponderAlAnoCalendario"⟩,
  ⟨CreditoHipotecario.art71, [.hecho "reservaLegalDelCredito"], .afirma, "veintePorCientoDelTotalDeLosActivos"⟩,
  ⟨CreditoHipotecario.art72, [.hecho "operacionesTitulosYPropiedadesDelCredito"], .exime, "impuestosTasasYContribucionesFiscalesOMunicipales"⟩
]

end Guatemala
