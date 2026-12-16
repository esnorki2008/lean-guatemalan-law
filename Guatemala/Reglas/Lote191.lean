import Guatemala.Textos.MercadoValores

namespace Guatemala

/- Lote 191: Ley del Mercado de Valores y Mercancías (Decreto 34-96), artículos restantes con
   reglas explícitas: objeto, Registro, providencias cautelares, oferta pública, agentes,
   anotaciones en cuenta, contratos bursátiles, suspensión y régimen tributario. -/
def reglasLote191 : List Regla := [
  ⟨MercadoValores.art1, [.hecho "leyDelMercadoDeValores"], .afirma, "estableceNormasParaUnMercadoDeValoresTransparenteEficienteYDinamico"⟩,
  ⟨MercadoValores.art15, [.hecho "resolucionDelRegistroQueNoEsDeTramite"], .requiere, "firmaDelRegistradorOQuienLoSustituya"⟩,
  ⟨MercadoValores.art15, [.hecho "resolucionDelRegistroDelMercadoDeValores"], .permite, "recursoAdministrativoDeRevocatoriaAnteElMinisterioDeEconomia"⟩,
  ⟨MercadoValores.art21, [.hecho "bolsaOAgenteQueInfringeGravementeLasNormasConDanoATerceros"], .permite, "registroSolicitarProvidenciasCautelaresAJuezCivilDePrimeraInstancia"⟩,
  ⟨MercadoValores.art21, [.hecho "bolsaOAgenteQueProporcionaInformacionFalsaConDolo"], .permite, "registroSolicitarProvidenciasCautelaresAJuezCivilDePrimeraInstancia"⟩,
  ⟨MercadoValores.art33, [.hecho "emisorQueDeseaRetirarValoresDeOfertaPublica"], .requiere, "acuerdoDeAsambleaGeneralDeAccionistasPresentadoAlRegistro"⟩,
  ⟨MercadoValores.art40, [.hecho "emisorConOfertaPublicaVigente", .maximo "diasHabilesTrasElTrimestre" 20], .obliga, "remitirAlRegistroBalanceGeneralYEstadoDePerdidasYGananciasTrimestral"⟩,
  ⟨MercadoValores.art48, [.hecho "operadorDeAgente"], .requiere, "mismosRequisitosQueAdministradoresYConocimientosTecnicosOExperienciaFinanciera"⟩,
  ⟨MercadoValores.art53, [.hecho "creacionDeValoresPorAnotacionesEnCuenta"], .requiere, "acuerdoQueIndiqueDerechosCaracteristicasYCondiciones"⟩,
  ⟨MercadoValores.art58, [.hecho "emisorDeValoresPorAnotacionesEnCuenta"], .obliga, "darEnConsignacionLaEmisionAAgentesOEntidadesDeDepositoColectivo"⟩,
  ⟨MercadoValores.art59, [.hecho "sociedadEmisoraDeValoresPorAnotacionesEnCuenta"], .obliga, "practicarEnSusLibrosLosAsientosDeTodosLosActosYNegocios"⟩,
  ⟨MercadoValores.art61, [.hecho "adquirenteDeBuenaFeDeValoresPorAnotacionesEnCuenta"], .afirma, "emisorSoloPuedeOponerExcepcionesQueSeDesprendenDeLaAnotacionContable"⟩,
  ⟨MercadoValores.art63, [.hecho "asientoDeCreacionDeValoresPorAnotacionesEnCuenta"], .requiere, "firmaAutografaDelRepresentanteLegalYDelContador"⟩,
  ⟨MercadoValores.art64, [.hecho "constanciaContableDeValorPorAnotacionEnCuenta"], .afirma, "acreditaSoloLaTitularidadYNoEsNegociable"⟩,
  ⟨MercadoValores.art67, [.hecho "contratoDeBolsa"], .afirma, "seInterpretaPorVerdadSabidaYBuenaFeGuardada"⟩,
  ⟨MercadoValores.art74, [.hecho "agenteQueRecibeDineroDeTercerosParaInvertirlo"], .afirma, "contratoDeFondoDeInversion"⟩,
  ⟨MercadoValores.art76, [.hecho "fiduciarioDelegadoDeBancoOFinancieraPrivada"], .afirma, "solidariamenteResponsableConLaEntidadDelegante"⟩,
  ⟨MercadoValores.art85, [.hecho "suspensionFirmeDeLaInscripcionDeOfertaPublica"], .afirma, "impideLaNegociacionDeLosValores"⟩,
  ⟨MercadoValores.art85, [.hecho "suspensionFirmeDeLaInscripcionDeOfertaPublica", .intervalo "unidadesDeMultaAAdministradores" 1000 5000], .afirma, "multaAAdministradoresQueNoSalvaronSuResponsabilidad"⟩,
  ⟨MercadoValores.art88, [.hecho "bolsaOAgenteQueFuncionaSinInscripcion"], .permite, "registroSolicitarProvidenciasCautelaresSinPreviaAudiencia"⟩
]

end Guatemala
