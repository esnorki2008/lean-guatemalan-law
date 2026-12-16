import Guatemala.Textos.Bancos

namespace Guatemala

/- Lote 229: Ley de Bancos y Grupos Financieros (Decreto 19-2002), artículos restantes con
   plazos, cifras y mandatos expresos (beneficiarios, cuentas inactivas, cobranzas,
   exclusión de activos y pasivos, régimen transitorio). -/
def reglasLote229 : List Regla := [
  ⟨Bancos.art4, [.hecho "entidadQueRecibeDepositosDeAsociadosRegidaPorLeyEspecial"], .exime, "disposicionesDeLaLeyDeBancos"⟩,
  ⟨Bancos.art41Bis, [.hecho "muerteDelTitularDeCuentaConBeneficiarioDesignado"], .derecho, "beneficiarioExigirDirectamenteElSaldoDelBanco"⟩,
  ⟨Bancos.art41Bis, [.hecho "beneficiarioDeDepositoMonetario", .maximo "mesesDesdeLaMuerteDelTitular" 5], .prohibe, "retirarLosFondosDisponibles"⟩,
  ⟨Bancos.art41Ter, [.hecho "cuentaMonetariaOAhorroEnQuetzalesInactiva", .maximo "saldoEnQuetzales" 999, .minimo "anosDeInactividad" 10, .negativo "condicionadaOLimitadaORestringida"], .afirma, "prescribeAFavorDelFondoParaLaProteccionDelAhorro"⟩,
  ⟨Bancos.art41Ter, [.hecho "cuentaMonetariaOAhorroEnDolaresInactiva", .maximo "saldoEnDolares" 124, .minimo "anosDeInactividad" 10, .negativo "condicionadaOLimitadaORestringida"], .afirma, "prescribeAFavorDelFondoParaLaProteccionDelAhorro"⟩,
  ⟨Bancos.art49, [.hecho "operacionConAccionistasDirectoresFuncionariosEmpleadosOVinculados"], .afirma, "juntaMonetariaLimitaOReguloLaOperacion"⟩,
  ⟨Bancos.art58Bis, [.hecho "bancoSociedadFinancieraOEntidadOffShore"], .obliga, "obtenerAnualmenteUnaCalificacionDeRiesgo"⟩,
  ⟨Bancos.art79Bis, [.hecho "suspensionDeOperacionesDeEntidad"], .obliga, "juntaMonetariaNombrarRepresentanteLegalAMasTardarAlDiaSiguiente"⟩,
  ⟨Bancos.art84Bis, [.hecho "transmisionDeActivosPorExclusionDeActivosYPasivos"], .exime, "ivaYTimbresFiscales"⟩,
  ⟨Bancos.art84Bis, [.hecho "fideicomisoConstituidoPorExclusionDeActivosYPasivos"], .exime, "impuestoSobreLaRentaDeSusRentas"⟩,
  ⟨Bancos.art84Ter, [.hecho "sociedadFinancieraSuspendida"], .afirma, "aplicaLaExclusionDeActivosYPasivosSegunLaNaturalezaDeSusOperaciones"⟩,
  ⟨Bancos.art114, [.hecho "entidadOffShoreCondenadaPorLavadoDeDineroOFinanciamientoDelTerrorismo"], .obliga, "juntaMonetariaRevocarLaAutorizacionDeFuncionamiento"⟩,
  ⟨Bancos.art114, [.hecho "solicitanteQuePresentoInformacionFalsa"], .obliga, "juntaMonetariaRevocarLaAutorizacionDeFuncionamiento"⟩
]

end Guatemala
