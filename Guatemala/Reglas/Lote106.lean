import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 106: Código de Comercio (Decreto 2-70), arts. 981–1055: seguros agrícola, de automóvil y de
   vida, reaseguro, fianza y Sociedad de Emprendimiento (Decreto 20-2018). Montos en quetzales. -/
def reglasLote106 : List Regla := [
  ⟨Comercio.art981, [.hecho "seguroAgricola"], .permite, "cubrirProvechosEsperadosDeCultivosOProductosCosechadosOAmbos"⟩,
  ⟨Comercio.art983, [.hecho "muerteDeGanadoPorEnfermedadContraidaDuranteElSeguro"], .afirma, "aseguradorResponsableAunDentroDelMesSiguienteAlSeguroAnual"⟩,
  ⟨Comercio.art987, [.hecho "seguroContraLaResponsabilidadCivil"], .niega, "oponibilidadAlAseguradorDeReconocimientosDeAdeudoOTransacciones"⟩,
  ⟨Comercio.art991, [.hecho "seguroDeDanosDelAutomovil", .negativo "pactoEnContrario"], .afirma, "comprendeVuelcosColisionesIncendioRayoYRoboTotal"⟩,
  ⟨Comercio.art992, [.hecho "seguroDeAutomovilPorDanosAPropiedadAjena"], .afirma, "comprendeLaResponsabilidadCivilPorDanosMateriales"⟩,
  ⟨Comercio.art993, [.hecho "seguroDeAutomovilPorAtropelloDePersonas"], .afirma, "comprendeLaResponsabilidadCivilPorDanosAPersonasTerceras"⟩,
  ⟨Comercio.art995, [.hecho "vehiculoFueraDeLosLimitesDeLaRepublica", .negativo "pactoEnContrario"], .exime, "coberturaDelAsegurador"⟩,
  ⟨Comercio.art1002, [.hecho "beneficiarioDesignadoComoConyugeSinNombre"], .afirma, "seConsideraConyugeQuienLoSeaAlMorirElAsegurado"⟩,
  ⟨Comercio.art1007, [.hecho "aseguradoPresentaPruebasFehacientesDeSuEdad"], .obliga, "aseguradorHacerConstarLaEdadEnLaPolizaSinNuevasPruebas"⟩,
  ⟨Comercio.art1011, [.hecho "edadInexactaDelAsegurado", .hecho "edadRealFueraDeLosLimitesDeAdmision"], .permite, "aseguradorDarPorTerminadoElContrato"⟩,
  ⟨Comercio.art1016, [.hecho "seguroTemporalOATermino", .negativo "pactoEnContrario"], .niega, "valoresDeRescate"⟩,
  ⟨Comercio.art1019, [.hecho "seguroPopularOSeguroDeGrupo"], .afirma, "aseguradorTieneAccionParaCobrarLasPrimasDelPrimerAnio"⟩,
  ⟨Comercio.art1022, [.hecho "divergenciaEntreAseguradorYReasegurador"], .afirma, "seResuelvePorLaClausulaDeArbitrajeDelContrato"⟩,
  ⟨Comercio.art1028, [.hecho "fianzaDeConductaDeUnaPersona", .hecho "beneficiarioPruebaIncumplimientoPorCualquierMedio"], .permite, "exigirElPagoSinDeclaracionJudicial"⟩,
  ⟨Comercio.art1038, [.hecho "reafianzamientoNoPrevisto"], .afirma, "seAplicanLasNormasDelContratoDeReaseguro"⟩,
  ⟨Comercio.art1040, [.hecho "sociedadDeEmprendimiento", .maximo "ingresosTotalesAnualesEnQuetzales" 5000000], .requiere, "ingresosAnualesNoExcedenDeCincoMillonesDeQuetzales"⟩,
  ⟨Comercio.art1040, [.hecho "sociedadDeEmprendimientoQueRebasaElMontoDeIngresos"], .obliga, "transformarseEnOtroRegimenSocietario"⟩,
  ⟨Comercio.art1041, [.hecho "denominacionDeSociedadDeEmprendimiento"], .requiere, "seguidaDeLasPalabrasSociedadDeEmprendimientoOSE"⟩,
  ⟨Comercio.art1042, [.hecho "constitucionDeSociedadDeEmprendimiento"], .requiere, "unoOMasAccionistasYEstatutosDelSistemaElectronicoDelRegistroMercantil"⟩,
  ⟨Comercio.art1043, [.hecho "constitucionDeSociedadDeEmprendimiento"], .afirma, "seTramitaPorElSistemaElectronicoDelRegistroMercantilConUnExpedientePorConstitucion"⟩,
  ⟨Comercio.art1045, [.hecho "accionesSuscritasDeSociedadDeEmprendimiento", .maximo "aniosParaPagarLasAcciones" 2], .obliga, "pagarlasDentroDeDosAniosDeLaInscripcion"⟩,
  ⟨Comercio.art1046, [.hecho "asambleaDeAccionistasDeSociedadDeEmprendimiento"], .afirma, "organoSupremoQueDecidePorMayoriaDeVotosYLlevaLibroDeResoluciones"⟩,
  ⟨Comercio.art1047, [.hecho "sociedadDeEmprendimientoConUnSoloAccionista"], .afirma, "elAccionistaUnicoEsAdministradorYRepresentante"⟩,
  ⟨Comercio.art1049, [.hecho "modificacionDeEstatutosDeSociedadDeEmprendimiento"], .afirma, "seDecidePorMayoriaDeVotos"⟩,
  ⟨Comercio.art1050, [.hecho "controversiaEntreAccionistasOConTerceros", .negativo "pactoEnContrario"], .afirma, "sePrivilegiaElArbitrajeYLosMecanismosAlternativos"⟩,
  ⟨Comercio.art1051, [.hecho "utilidadesDeSociedadDeEmprendimiento", .negativo "pactoContrario"], .afirma, "seDistribuyenEnProporcionALasAccionesDeCadaAccionista"⟩,
  ⟨Comercio.art1052, [.hecho "faltaDePresentarLaSituacionFinancieraDosEjerciciosConsecutivos", .minimo "ejerciciosSinPresentarLaSituacionFinanciera" 2], .afirma, "disolucionDeLaSociedadDeEmprendimiento"⟩,
  ⟨Comercio.art1053, [.hecho "materiaNoRegulada", .hecho "sociedadDeEmprendimiento"], .afirma, "seAplicanLasNormasDeLaSociedadAnonima"⟩,
  ⟨Comercio.art1054, [.hecho "accionesDeSociedadDeEmprendimiento"], .prohibe, "venderlasOColocarlasEnBolsaDeValores"⟩
]

end Guatemala
