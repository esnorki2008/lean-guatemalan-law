import Guatemala.Textos.TarjetasCredito

namespace Guatemala

/- Lote 152: Ley de Tarjetas de Crédito (Decreto 2-2024), arts. 1–62 seleccionados: contrato, estado de
   cuenta, objeciones, afiliados, controversias y delitos con tarjetas (arts. 327 B–F del Código Penal). -/
def reglasLote152 : List Regla := [
  ⟨TarjetasCredito.art1, [.hecho "leyDeTarjetasDeCredito"], .afirma, "regulaOperacionesDeTarjetaDeCreditoYProteccionDelUsuarioFinanciero"⟩,
  ⟨TarjetasCredito.art3, [.hecho "cooperativaDeAhorroYCredito"], .permite, "actuarComoEmisorOCoemisorDeTarjetasDeCredito"⟩,
  ⟨TarjetasCredito.art4, [.hecho "lineaDeCreditoDeTarjeta"], .requiere, "contratoEscritoEntreEmisorTarjetahabienteYFiador"⟩,
  ⟨TarjetasCredito.art5, [.hecho "modificacionDelLimiteDeCredito"], .obliga, "comunicarloAlTarjetahabiente"⟩,
  ⟨TarjetasCredito.art6, [.hecho "concesionOModificacionDeLineaDeCredito"], .obliga, "emisorCerciorarseDeLaCapacidadDePagoDelSolicitante"⟩,
  ⟨TarjetasCredito.art7, [.hecho "emisorDeTarjetasDeCredito"], .obliga, "proporcionarInformacionAlSistemaDeInformacionDeRiesgos"⟩,
  ⟨TarjetasCredito.art9, [.hecho "tarjetaDeCredito"], .afirma, "intransferibleYEmitidaANombreDeUnaPersona"⟩,
  ⟨TarjetasCredito.art11, [.hecho "tarjetahabienteConDeudaDelCientoCincuentaPorCientoDelLimite", .minimo "porcentajeDeLaDeudaSobreElLimite" 150], .obliga, "emisorCelebrarConvenioDePagoSiElTarjetahabienteLoSolicita"⟩,
  ⟨TarjetasCredito.art11, [.hecho "solicitudDeConvenioDePago", .maximo "diasParaCelebrarElConvenio" 30], .obliga, "emisorCelebrarElConvenioDePago"⟩,
  ⟨TarjetasCredito.art14, [.hecho "interesPorMora"], .afirma, "calculadoSobreElSaldoDeCapitalEnMoraYNoCapitalizable"⟩,
  ⟨TarjetasCredito.art14, [.hecho "interesPorMora"], .prohibe, "capitalizarIntereses"⟩,
  ⟨TarjetasCredito.art15, [.hecho "comisionOCargoDeTarjeta", .negativo "pactadoExpresamenteConElTarjetahabiente"], .prohibe, "cobrarlo"⟩,
  ⟨TarjetasCredito.art16, [.hecho "tasaEfectivaAnualEquivalente"], .obliga, "comunicarlaAnualmenteEnElEstadoDeCuenta"⟩,
  ⟨TarjetasCredito.art17, [.hecho "emisorQueAdministraOtrasCuentasDelTarjetahabiente"], .prohibe, "disponerDeSusFondosParaPagarDeudasDeTarjeta"⟩,
  ⟨TarjetasCredito.art18, [.hecho "transaccionRegistradaEnElEstadoDeCuenta"], .requiere, "respaldoFisicoOElectronico"⟩,
  ⟨TarjetasCredito.art19, [.hecho "estadoDeCuenta", .minimo "diasAntesDeLaFechaLimiteDePago" 10], .obliga, "emisorEnviarloOPonerloADisposicionSinCargo"⟩,
  ⟨TarjetasCredito.art20, [.hecho "objecionAlEstadoDeCuenta", .maximo "diasParaResponder" 30], .obliga, "emisorCorregirOComunicarLaImprocedencia"⟩,
  ⟨TarjetasCredito.art20, [.hecho "objecionAlEstadoDeCuenta"], .exime, "tarjetahabientePagarElConsumoObjetado"⟩,
  ⟨TarjetasCredito.art21, [.hecho "robohurtoOExtravioDeLaTarjeta"], .obliga, "tarjetahabienteAvisarAlEmisorParaInhabilitarla"⟩,
  ⟨TarjetasCredito.art22, [.hecho "tarjetaInhabilitadaORetenidaInjustificadamente"], .obliga, "restituirlaSinCostoAlTarjetahabiente"⟩,
  ⟨TarjetasCredito.art23, [.hecho "seguroDeLaTarjeta"], .afirma, "tarjetahabienteNoEstaObligadoAContratarlo"⟩,
  ⟨TarjetasCredito.art25, [.hecho "fechaLimiteDePago"], .afirma, "inamovibleSalvoSolicitudDelTarjetahabienteConAcuerdoDelEmisor"⟩,
  ⟨TarjetasCredito.art25, [.hecho "pagoPorMediosElectronicos", .negativo "aceptacionDelTarjetahabiente"], .prohibe, "emisorObligarloAPagarPorMediosElectronicos"⟩,
  ⟨TarjetasCredito.art27, [.hecho "emisorDeTarjetas"], .obliga, "publicarEnSuSitioWebTasasComisionesYCargos"⟩,
  ⟨TarjetasCredito.art29, [.hecho "emisorDeTarjetas"], .obliga, "implementarAnualmenteProgramasDeEducacionFinanciera"⟩,
  ⟨TarjetasCredito.art30, [.hecho "contratoEntreEmisorYAfiliado"], .requiere, "formalizarseEnContratoLegible"⟩,
  ⟨TarjetasCredito.art33, [.hecho "afiliado"], .prohibe, "aplicarRecargosPorPagarConTarjetaDeCredito"⟩,
  ⟨TarjetasCredito.art35, [.hecho "unidadDeProteccionDeServiciosFinancieros"], .afirma, "creadaEnLaDireccionDeAtencionYAsistenciaAlConsumidor"⟩,
  ⟨TarjetasCredito.art36, [.hecho "jefeDeLaUnidadDeProteccion", .minimo "edadEnAnos" 31], .requiere, "guatemaltecoMayorDeTreintaAnos"⟩,
  ⟨TarjetasCredito.art39, [.hecho "conflictoEntreTarjetahabienteYEmisorOAfiliado"], .afirma, "primeroArregloConciliatorio"⟩,
  ⟨TarjetasCredito.art39, [.hecho "quejaPresentada", .maximo "diasParaResponderPorEscrito" 15], .obliga, "emisorOAfiliadoResponder"⟩,
  ⟨TarjetasCredito.art40, [.hecho "entidadEmisoraDeTarjetas", .negativo "bancoEmpresaFinancieraDeGrupoOCooperativa"], .requiere, "sociedadAnonimaConObjetoSocialExclusivo"⟩,
  ⟨TarjetasCredito.art41, [.hecho "acosoUHostigamientoEnLaCobranza"], .prohibe, "acreedorOAgenteDeCobranzas"⟩,
  ⟨TarjetasCredito.art50, [.hecho "clonacionDeTarjetaDeCreditoODebito", .intervalo "anosDePrision" 6 10], .afirma, "delitoDeClonacionDeTarjeta"⟩,
  ⟨TarjetasCredito.art51, [.hecho "usoDeTarjetaDeCreditoODebitoIlegal", .intervalo "anosDePrision" 5 8], .afirma, "delitoDeUsoDeTarjetaIlegal"⟩,
  ⟨TarjetasCredito.art52, [.hecho "distribucionOComercializacionDeTarjetaIlegal", .intervalo "anosDePrision" 6 8], .afirma, "delitoDeDistribucionYComercializacionDeTarjetaIlegal"⟩,
  ⟨TarjetasCredito.art53, [.hecho "usoFraudulentoDeTarjetaDeCreditoODebito", .intervalo "anosDePrision" 3 5], .afirma, "delitoDeUsoFraudulentoDeTarjeta"⟩,
  ⟨TarjetasCredito.art54, [.hecho "responsableDirectivoOEmpleadoDelEmisorOperadorOAfiliado"], .afirma, "penaAumentadaEnDosTerceras"⟩,
  ⟨TarjetasCredito.art55, [.hecho "emisorQueNoFormaParteDeUnGrupoFinanciero"], .afirma, "seRigePorLaLeyDeTarjetasDeCredito"⟩,
  ⟨TarjetasCredito.art56, [.hecho "reglamentoDeLaLeyDeTarjetas", .maximo "diasDePlazo" 60], .obliga, "juntaMonetariaEmitirLosReglamentos"⟩
]

end Guatemala
