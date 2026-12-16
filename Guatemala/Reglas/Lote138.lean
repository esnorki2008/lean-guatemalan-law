import Guatemala.Textos.BancoGuatemala

namespace Guatemala

/- Lote 138: Ley Orgánica del Banco de Guatemala (Decreto 16-2002), arts. 1–74 seleccionados:
   Junta Monetaria, Presidente, Gerente, Comité de Ejecución, encaje, operaciones y divulgación.
   Plazos en días y meses; edad en años. -/
def reglasLote138 : List Regla := [
  ⟨BancoGuatemala.art2, [.hecho "bancoDeGuatemala"], .afirma, "entidadDescentralizadaAutonomaConPersonalidadJuridicaYPatrimonioPropio"⟩,
  ⟨BancoGuatemala.art6, [.hecho "fondoDeGarantiaDelBanco"], .afirma, "noTransferibleNiEmbargable"⟩,
  ⟨BancoGuatemala.art12, [.hecho "estadosFinancierosDelBanco"], .requiere, "dictamenAnualDeFirmaDeAuditoriaExterna"⟩,
  ⟨BancoGuatemala.art13, [.hecho "juntaMonetaria"], .afirma, "ejerceLaDireccionSupremaDelBancoDeGuatemala"⟩,
  ⟨BancoGuatemala.art15, [.hecho "sustitucionDeMiembroElectoDeLaJuntaMonetaria", .maximo "diasCalendarioAntesDelVencimiento" 30], .obliga, "elegirAlSustituto"⟩,
  ⟨BancoGuatemala.art16, [.hecho "vacanciaDeMiembroDeLaJuntaMonetaria"], .obliga, "nombrarOElegirNuevoMiembroParaCompletarElPeriodo"⟩,
  ⟨BancoGuatemala.art18, [.hecho "aspiranteAMiembroDeLaJuntaMonetaria", .maximo "edadEnAnos" 29], .prohibe, "serMiembroTitularOSuplente"⟩,
  ⟨BancoGuatemala.art18, [.hecho "insolventeOQuebradoNoRehabilitado"], .prohibe, "serMiembroTitularOSuplenteDeLaJuntaMonetaria"⟩,
  ⟨BancoGuatemala.art18, [.hecho "dirigenteDeOrganizacionPolitica"], .prohibe, "serMiembroTitularOSuplenteDeLaJuntaMonetaria"⟩,
  ⟨BancoGuatemala.art21, [.hecho "juntaMonetaria", .minimo "sesionesOrdinariasPorMes" 2], .obliga, "celebrarSesionesOrdinarias"⟩,
  ⟨BancoGuatemala.art22, [.hecho "gerenteGeneralYSuperintendenteDeBancos"], .afirma, "asesoresPermanentesDeLaJuntaMonetaria"⟩,
  ⟨BancoGuatemala.art23, [.hecho "personaInvitadaPorLaJuntaMonetaria"], .afirma, "participaConVozPeroSinVoto"⟩,
  ⟨BancoGuatemala.art27, [.hecho "juntaMonetaria"], .afirma, "ejerceSusFuncionesConAbsolutaIndependenciaYBajoSuExclusivaResponsabilidad"⟩,
  ⟨BancoGuatemala.art28, [.hecho "presidenteYVicepresidenteDelBanco"], .afirma, "nombradosPorElPresidenteDeLaRepublicaPorCuatroAnos"⟩,
  ⟨BancoGuatemala.art29, [.hecho "ausenciaTemporalDelPresidente"], .afirma, "loReemplazaElVicepresidente"⟩,
  ⟨BancoGuatemala.art31, [.hecho "presidenteYVicepresidenteDelBanco"], .afirma, "cargosIncompatiblesConCualquierOtroCargoSalvoDocenteODeDireccionDelBanco"⟩,
  ⟨BancoGuatemala.art32, [.hecho "gerenteGeneral"], .afirma, "administraElBancoYRespondeAnteElPresidenteYLaJuntaMonetaria"⟩,
  ⟨BancoGuatemala.art33, [.hecho "gerenteGeneral"], .afirma, "ejerceLaRepresentacionLegalEnAsuntosNoReservadosAlPresidente"⟩,
  ⟨BancoGuatemala.art35, [.hecho "gerenteGeneral"], .afirma, "cargoIncompatibleConCualquierOtroSalvoDocenteODeDireccionDelBanco"⟩,
  ⟨BancoGuatemala.art37, [.hecho "relacionLaboralConElBanco"], .afirma, "seRigePorReglamentoInternoYSupletoriamentePorElCodigoDeTrabajo"⟩,
  ⟨BancoGuatemala.art39, [.hecho "politicaMonetariaCambiariaYCrediticia"], .afirma, "laEjecutaElComiteDeEjecucion"⟩,
  ⟨BancoGuatemala.art41, [.hecho "comiteDeEjecucion", .minimo "sesionesPorSemana" 1], .obliga, "sesionar"⟩,
  ⟨BancoGuatemala.art43, [.hecho "depositosBancarios"], .afirma, "sujetosAEncajeBancario"⟩,
  ⟨BancoGuatemala.art45, [.hecho "encajeBancarioYDepositoLegal"], .afirma, "reglamentadosPorLaJuntaMonetariaDeManeraGeneralYUniforme"⟩,
  ⟨BancoGuatemala.art47, [.hecho "bancoDeGuatemala"], .permite, "comprarOVenderMonedaExtranjera"⟩,
  ⟨BancoGuatemala.art53, [.hecho "bancoCentral"], .afirma, "consejeroYAgenteFinancieroDelEstado"⟩,
  ⟨BancoGuatemala.art56, [.hecho "tesoreriaNacional"], .derecho, "cuentaGeneralDeCajaEnElBanco"⟩,
  ⟨BancoGuatemala.art57, [.hecho "operacionCrediticiaEnElExtranjeroOEmprestitoInterno"], .requiere, "opinionDeLaJuntaMonetaria"⟩,
  ⟨BancoGuatemala.art58, [.hecho "bancoActuandoComoAgenteFinancieroDelEstado"], .niega, "asumirObligacionesPorIncumplimientoDelEstado"⟩,
  ⟨BancoGuatemala.art60, [.hecho "presidenteDelBanco"], .obliga, "rendirInformeAlCongresoEnEneroYJulio"⟩,
  ⟨BancoGuatemala.art61, [.hecho "informeDePoliticaMonetaria"], .afirma, "publicadoSemestralmente"⟩,
  ⟨BancoGuatemala.art62, [.hecho "balanceGeneralDelBanco"], .obliga, "divulgarloMensualmenteEnLaSegundaQuincena"⟩,
  ⟨BancoGuatemala.art64, [.hecho "resolucionesDeLaJuntaMonetariaDePoliticaOGeneralObservancia"], .obliga, "publicarlasEnElDiarioOficialYOtroPeriodico"⟩,
  ⟨BancoGuatemala.art65, [.hecho "deficienciaDeEncajeBancario"], .afirma, "multaDeUnaVezYMediaLaTasaActivaMaximaSobreLaDeficiencia"⟩,
  ⟨BancoGuatemala.art65, [.hecho "deficienciaDeEncajePorMasDeTresPeriodosConsecutivos"], .prohibe, "bancoEfectuarNuevosPrestamosOInversiones"⟩,
  ⟨BancoGuatemala.art66, [.hecho "deficienciaDeDepositoLegal"], .afirma, "multaDeUnaVezYMediaLaTasaActivaMaximaSobreLaDeficiencia"⟩
]

end Guatemala
