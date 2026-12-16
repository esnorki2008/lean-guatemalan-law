import Guatemala.Textos.BancoGuatemala

namespace Guatemala

/- Lote 237: Ley Orgánica del Banco de Guatemala (Decreto 16-2002), artículos restantes con
   porcentajes, plazos y prohibiciones expresos (fondo de garantía, deficiencias, depósitos
   oficiales, operaciones prohibidas y transitorios). -/
def reglasLote237 : List Regla := [
  ⟨BancoGuatemala.art5, [.hecho "bancoCentralConFondoDeGarantia"], .permite, "aumentarElFondoConExcedentesNetosOAportesDelEstado"⟩,
  ⟨BancoGuatemala.art8, [.hecho "excedenteNetoDelEjercicio", .maximo "porcentajeDeLosPasivosDelFondoDeGarantia" 5], .obliga, "asignarloAIncrementarElFondoDeGarantiaHastaElCincoPorCientoDeLosPasivos"⟩,
  ⟨BancoGuatemala.art9, [.hecho "deficienciaNetaDelBancoCentral"], .obliga, "cubrirlaConLaReservaGeneralEnPrimerLugar"⟩,
  ⟨BancoGuatemala.art9, [.hecho "reservaGeneralInsuficienteParaLaDeficiencia", .maximo "diasParaIniciarLosTramitesAnteElOrganismoEjecutivo" 30], .obliga, "juntaMonetariaIniciarLosTramitesParaQueElEstadoAbsorbaLaDeficiencia"⟩,
  ⟨BancoGuatemala.art11, [.hecho "estadosFinancierosDelBancoCentral"], .requiere, "normasDeContabilidadGeneralmenteAceptadasYEstandaresInternacionales"⟩,
  ⟨BancoGuatemala.art38, [.hecho "bancoDeGuatemala"], .obliga, "promoverLaFormacionDePersonalTecnicoEnMateriaEconomica"⟩,
  ⟨BancoGuatemala.art49, [.hecho "autorizacionDeLaJuntaMonetaria"], .permite, "bancoCentralSuscribirAcuerdosDeCooperacionEIntegracionMonetaria"⟩,
  ⟨BancoGuatemala.art52, [.hecho "autorizacionDeLaJuntaMonetaria"], .permite, "bancoCentralActuarComoCorresponsalDeOtrosBancosCentrales"⟩,
  ⟨BancoGuatemala.art55, [.hecho "recursosDelPresupuestoGeneralDeIngresosYEgresosDelEstado"], .obliga, "depositarlosEnElBancoDeGuatemala"⟩,
  ⟨BancoGuatemala.art55, [.hecho "depositosOficialesEnElBancoCentral"], .exime, "pagoDeIntereses"⟩,
  ⟨BancoGuatemala.art67, [.hecho "miembroOFuncionarioDelBancoCentralDemandadoPorActosConformesALaLey"], .derecho, "queElBancoCubraLosGastosYCostasDeSuDefensa"⟩,
  ⟨BancoGuatemala.art71, [.hecho "bancoDeGuatemala"], .prohibe, "concederPrestamosAPersonasDistintasDeLosBancosDelSistema"⟩,
  ⟨BancoGuatemala.art71, [.hecho "bancoDeGuatemala"], .prohibe, "otorgarFinanciamientoGarantiaOAvalAlEstado"⟩,
  ⟨BancoGuatemala.art71, [.hecho "bienAdquiridoJudicialOExtrajudicialmenteSinRelacionConSuFuncionamiento", .maximo "anosParaEnajenarlo" 2], .obliga, "enajenarloOOfrecerloEnPublicaSubasta"⟩,
  ⟨BancoGuatemala.art73, [.hecho "activosDelBancoCentral"], .prohibe, "embargarlos"⟩,
  ⟨BancoGuatemala.art74, [.hecho "cuentaDeEnteDelEstadoSinMovimientoPorMasDeSeisMeses", .minimo "mesesSinMovimiento" 7], .obliga, "bancoCentralCancelarlaYTrasladarElSaldoAlFondoComun"⟩,
  ⟨BancoGuatemala.art83, [.hecho "auditoriaParaDeterminarElPatrimonioRealDelBancoCentral", .maximo "mesesParaRealizarLaAuditoria" 3], .obliga, "superintendenciaDeBancosRealizarLaAuditoria"⟩,
  ⟨BancoGuatemala.art83, [.hecho "conclusionDeLaAuditoriaDelBancoCentral", .maximo "mesesParaRestaurarElPatrimonio" 3], .obliga, "ministerioDeFinanzasRestaurarElPatrimonioSinQueSeaInferiorACero"⟩,
  ⟨BancoGuatemala.art86, [.hecho "reformaALeyOrganicaDelBancoDeGuatemala"], .requiere, "votoDeLasDosTercerasPartesDeLosDiputados"⟩,
  ⟨BancoGuatemala.art87, [.hecho "aplicacionDeLaLeyOrganicaDelBancoDeGuatemala"], .obliga, "juntaMonetariaEmitirLosReglamentosNecesarios"⟩
]

end Guatemala
