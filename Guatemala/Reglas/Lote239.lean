import Guatemala.Catalogo

namespace Guatemala

/- Lote 239. Antejuicio, supervisión, financieras y divisas. Se toma únicamente
   el párrafo sobre gastos de defensa del art. 15 de Supervisión. La reforma
   del art. 6 de Divisas exige seleccionar la versión histórica del D. 203. -/
def reglasLote239 : List Regla := [
  ⟨Antejuicio.art1, [.hecho "dignatarioOFuncionarioConDerechoDeAntejuicio"], .afirma, "objetoDelDecreto85_2002TramitarDiligenciasDeAntejuicio"⟩,
  ⟨Antejuicio.trans21, [.hecho "antejuicioIniciadoAntesDeEntrarEnVigorDecreto85_2002"], .requiere, "tramitarConLaLeyVigenteAlInicio"⟩,
  ⟨Antejuicio.trans22, [.hecho "articuloDelDecreto63_94", .intervalo "numeroArticulo" 134 138], .afirma, "derogacionExpresaPorDecreto85_2002"⟩,
  ⟨SociedadesFinancieras.art6, [.hecho "creditosOtorgadosUObligacionesGarantizadasPorFinancieras"], .obliga, "juntaMonetariaEstablecerRegimenesEspecialesDeGarantias"⟩,
  ⟨SociedadesFinancieras.art13, [.hecho "financieraGarantizaCapitalOInteresesDeObligacionesDeTerceros"], .derecho, "pagarAcreeduriasVencidasDeLaEmisora"⟩,
  ⟨SociedadesFinancieras.art15, [.hecho "sociedadFinancieraPrivada"], .niega, "aplicacionIncisoFArticulo45LeyDeBancos"⟩,
  ⟨SociedadesFinancieras.art16, [.hecho "institucionBancariaPrivadaOEstatal", .hecho "cumpleCondicionesYPorcentajesDeJuntaMonetaria"], .permite, "participarEnPromocionDeSociedadFinanciera"⟩,
  ⟨SociedadesFinancieras.art18, [.hecho "empresaConstituidaYAutorizadaAntesDelDecretoLey208", .hecho "nombreObjetivosYFuncionesDeFinanciera"], .obliga, "registrarseEnSuperintendenciaEnTreintaDiasDesdeEntradaEnVigor"⟩,
  ⟨SupervisionFinanciera.art3, [.hecho "entidadSujetaAVigilanciaEInspeccionBancaria"], .obliga, "superintendenciaVigilarLiquidezYSolvenciaAdecuadas"⟩,
  ⟨SupervisionFinanciera.art7, [.hecho "parienteConsanguineoDelPresidente", .intervalo "gradoConsanguinidad" 1 4], .prohibe, "nombrarSuperintendenteDeBancos"⟩,
  ⟨SupervisionFinanciera.art7, [.hecho "parientePorAfinidadDelPresidente", .intervalo "gradoAfinidad" 1 2], .prohibe, "nombrarSuperintendenteDeBancos"⟩,
  ⟨SupervisionFinanciera.art9, [.hecho "superintendenteDeBancos"], .afirma, "atribucionAdministrarLaSuperintendencia"⟩,
  ⟨SupervisionFinanciera.art15, [.hecho "personalActualOAnteriorDeSuperintendenciaDeBancos", .hecho "procesoPorActosLegalesEnEjercicioDeSusFunciones"], .derecho, "coberturaDeGastosYCostasNecesariosPorSuperintendencia"⟩,
  ⟨SupervisionFinanciera.art21, [.hecho "superintendenteEnFuncionesAlDictarseDecreto18_2002"], .afirma, "finDePeriodoEl30DeSeptiembreDe2002"⟩,
  ⟨Divisas.art2, [.hecho "bancoDeGuatemala"], .afirma, "integraMercadoInstitucionalDeDivisas"⟩,
  ⟨Divisas.art3, [.hecho "casaDeCambioParaOperarEnMercadoInstitucional"], .requiere, "autorizacionDeJuntaMonetaria"⟩,
  ⟨Divisas.art5, [.hecho "oroAmonedadoOEnBarrasEnTerritorioNacional"], .permite, "importarExportarComprarVenderDisponerYTenerOro"⟩,
  ⟨Divisas.art6, [.lectura "historicoDecreto203Reformado", .hecho "actoONegocioDinerario", .negativo "pactoExpresoEnContrario"], .obliga, "usarQuetzalComoMonedaDeCuentaYMedioDePago"⟩,
  ⟨Divisas.art7, [.hecho "casaDeCambioConstituidaYAutorizadaConformeDecreto22_86", .hecho "decideContinuarBajoDecreto94_2000"], .obliga, "comunicarPorEscritoALaJuntaViaSuperintendenciaEnDiezDiasDesdeVigencia"⟩,
  ⟨Divisas.art8, [.hecho "preparacionDeControlesDelDecreto94_2000"], .obliga, "juntaMonetariaEmitirNormativaYReglamentoTreintaDiasAntesDeVigencia"⟩,
  ⟨Divisas.art9, [.hecho "clausulaDerogatoriaDecreto94_2000"], .afirma, "derogacionExpresaDelDecreto22_86"⟩,
  ⟨OrganismoEjecutivo.art55, [.hecho "inicioOrganismoEjecutivo", .hecho "incisoLArticulo36", .hecho "reformaDeLeyDeControlDeArmasDecreto39_89"], .afirma, "umbralInicialOrganismoEjecutivo"⟩
]

end Guatemala
