import Guatemala.Textos.BancoGuatemala

namespace Guatemala

/- Lote 237: Ley Orgánica del Banco de Guatemala (Decreto 16-2002), artículos restantes con
   porcentajes, plazos y prohibiciones expresos (fondo de garantía, deficiencias, depósitos
   oficiales, operaciones prohibidas y transitorios). -/
def reglasLote237 : List Regla := [
  ⟨BancoGuatemala.art5, [.hecho "bancoCentralConFondoDeGarantia"], .permite, "aumentarElFondoConExcedentesNetosOAportesDelEstado"⟩,
  ⟨BancoGuatemala.art8, [.hecho "excedenteNetoDelEjercicio", .maximo "fondoEnPuntosBasicosDelPasivoAgregadoAlCierre" 499], .obliga, "asignarPorcentajeAIncrementarElFondoDeGarantiaHastaElCincoPorCientoDeLosPasivos"⟩,
  ⟨BancoGuatemala.art9, [.hecho "deficienciaNetaDelBancoCentral"], .obliga, "cubrirlaConLaReservaGeneralEnPrimerLugar"⟩,
  ⟨BancoGuatemala.art9, [.hecho "reservaGeneralInsuficienteParaLaDeficiencia", .maximo "diasParaIniciarLosTramitesAnteElOrganismoEjecutivo" 30], .obliga, "juntaMonetariaIniciarLosTramitesParaQueElEstadoAbsorbaLaDeficiencia"⟩,
  ⟨BancoGuatemala.art11, [.hecho "estadosFinancierosDelBancoCentral"], .requiere, "normasDeContabilidadGeneralmenteAceptadasYEstandaresInternacionales"⟩,
  ⟨BancoGuatemala.art38, [.hecho "bancoDeGuatemala"], .obliga, "promoverLaFormacionDePersonalTecnicoEnMateriaEconomica"⟩,
  ⟨BancoGuatemala.art49, [.hecho "autorizacionDeLaJuntaMonetaria"], .permite, "bancoCentralSuscribirAcuerdosDeCooperacionEIntegracionMonetaria"⟩,
  ⟨BancoGuatemala.art52, [.hecho "autorizacionDeLaJuntaMonetaria"], .permite, "bancoCentralActuarComoCorresponsalDeOtrosBancosCentrales"⟩,
  ⟨BancoGuatemala.art55, [.hecho "recursosDelPresupuestoGeneralDeIngresosYEgresosDelEstado"], .obliga, "depositarlosEnElBancoDeGuatemala"⟩,
  ⟨BancoGuatemala.art55, [.hecho "depositosOficialesEnElBancoCentral"], .exime, "pagoDeIntereses"⟩,
  ⟨BancoGuatemala.trans67, [.hecho "miembroDeJuntaOFuncionarioDelBancoDemandadoPorActosLegalesEnEjercicioDelCargo"], .derecho, "queElBancoCubraGastosYCostasNecesariosParaSuDefensa"⟩,
  ⟨BancoGuatemala.trans71, [.hecho "bancoDeGuatemala"], .prohibe, "concederPrestamosAPersonasDistintasDeLosBancosDelSistema"⟩,
  ⟨BancoGuatemala.trans71, [.hecho "bancoDeGuatemala"], .prohibe, "otorgarFinanciamientoGarantiaOAvalAlEstado"⟩,
  ⟨BancoGuatemala.trans71, [.hecho "bienAdquiridoJudicialOExtrajudicialmenteSinRelacionConSuFuncionamiento"], .obliga, "enajenarloDentroDeDosAnosDesdeLaAdquisicion"⟩,
  ⟨BancoGuatemala.trans71, [.hecho "bienAdquiridoJudicialOExtrajudicialmenteSinRelacionConSuFuncionamiento", .hecho "vencioElBienioDesdeLaAdquisicionSinEnajenacion"], .obliga, "ofrecerloEnPublicaSubastaConformeAlReglamento"⟩,
  ⟨BancoGuatemala.trans73, [.hecho "activosDelBancoCentral"], .prohibe, "embargarlos"⟩,
  ⟨BancoGuatemala.trans74, [.hecho "cuentaDeDepositoDeEnteEstatalEnBancoCentral", .hecho "recursosDelPresupuestoGeneralDelEstado", .hecho "masDeSeisMesesSinMovimientoDesdeUltimaOperacion"], .obliga, "bancoCentralCancelarlaYTrasladarElSaldoAlFondoComun"⟩,
  ⟨BancoGuatemala.trans83, [.hecho "auditoriaParaDeterminarElPatrimonioRealDelBancoCentral", .maximo "mesesParaRealizarLaAuditoria" 3], .obliga, "superintendenciaDeBancosRealizarLaAuditoria"⟩,
  ⟨BancoGuatemala.trans83, [.hecho "conclusionDeLaAuditoriaDelBancoCentral", .maximo "mesesParaRestaurarElPatrimonio" 3], .obliga, "ministerioDeFinanzasRestaurarElPatrimonioSinQueSeaInferiorACero"⟩,
  ⟨BancoGuatemala.trans86, [.hecho "reformaALeyOrganicaDelBancoDeGuatemala"], .requiere, "votoDeLasDosTercerasPartesDeLosDiputados"⟩,
  ⟨BancoGuatemala.trans87, [.hecho "aplicacionDeLaLeyOrganicaDelBancoDeGuatemala"], .obliga, "juntaMonetariaEmitirLosReglamentosNecesarios"⟩
]

end Guatemala
