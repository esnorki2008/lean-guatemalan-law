import Guatemala.Textos.Penal

namespace Guatemala

/- Lote 117: Código Penal (Decreto 17-73), arts. 266–499: delitos y faltas con pena explícita que
   quedaban sin modelar (patrimonio, seguridad colectiva, fe pública, economía, Estado, administración
   pública y de justicia, faltas). No se modelan artículos derogados ni declarados inconstitucionales. -/
def reglasLote117 : List Regla := [
  ⟨Penal.art266, [.hecho "estafaCausandoseLesionCorporalOHaciendolaCausarPorTercero"], .afirma, "mismasSancionesDeLaEstafa"⟩,
  ⟨Penal.art287, [.hecho "fabricaSuministraAdquiereSustraeOTieneMateriasExplosivasParaDelitosContraLaSeguridadColectiva"], .afirma, "prisionDeDosASeisAnios"⟩,
  ⟨Penal.art298, [.hecho "conductorCapitanPilotoOMecanicoQueAbandonaSuPuestoAntesDelTerminoDelViaje", .negativo "hechoQueConstituyeOtroDelitoConMayorPena"], .afirma, "prisionDeUnMesAUnAnioYMultaDeVeinteADosMilQuetzales"⟩,
  ⟨Penal.art300, [.hecho "cometePirateriaContraAeronavesOPersonasEnEllas"], .afirma, "mismasDisposicionesDeLaPirateria"⟩,
  ⟨Penal.art305, [.hecho "infringeMedidasSanitariasParaImpedirEpidemiaPlagaOEpizootia"], .afirma, "prisionDeSeisMesesADosAnios"⟩,
  ⟨Penal.art324, [.hecho "hechosDeFalsificacionRecaenEnTitulosDeCreditoNominativosOALaOrdenOLetrasDeCambio"], .afirma, "mismaPenaDeLosDosPrimerosArticulosDelCapitulo"⟩,
  ⟨Penal.art327, [.hecho "destruyeOcultaOSuprimeUnDocumentoVerdadero"], .afirma, "mismasPenasDeLosArticulosAnteriores"⟩,
  ⟨Penal.art328, [.hecho "falsificaSellosOficialesPapelSelladoEstampillasOTimbresFiscales"], .afirma, "prisionDeDosASeisAnios"⟩,
  ⟨Penal.art332, [.hecho "hacerDesaparecerElSignoDeUsoDeSellosOTimbresOUsarloInutilizados"], .afirma, "multaDeDoscientosADosMilQuetzales"⟩,
  ⟨Penal.art333, [.hecho "fabricaIntroduceORetieneInstrumentosDestinadosAFalsificar"], .afirma, "prisionDeSeisMesesADosAnios"⟩,
  ⟨Penal.art350, [.hecho "directorAdministradorOLiquidadorQueCooperoEnActosIlicitosDeLaQuiebra"], .afirma, "mismaPenaDelQuebradoFraudulentoOCulpable"⟩,
  ⟨Penal.art353, [.hecho "quiebraDeSociedadConstituidaSinLosRequisitosLegales"], .afirma, "seConsideraFraudulentaConLasSancionesDelArticuloTrescientosCincuenta"⟩,
  ⟨Penal.art354, [.hecho "concursadoNoComercianteCuyaInsolvenciaResultaDeGastosExcesivosOPerdidasEnJuego"], .afirma, "prisionDeUnoADosAnios"⟩,
  ⟨Penal.art359, [.hecho "guatemaltecoQueTomaLasArmasContraElEstadoOSeUneAlEnemigo"], .afirma, "prisionDeDiezAVeinteAnios"⟩,
  ⟨Penal.art360, [.hecho "guatemaltecoQueAtentaContraLaIntegridadIndependenciaOSoberaniaDelEstado"], .afirma, "prisionDeDiezAVeinteAnios"⟩,
  ⟨Penal.art363, [.hecho "danaInstalacionesNecesariasParaLaDefensaNacionalEnEstadoDeGuerra"], .afirma, "prisionDeDiezAVeinteAnios"⟩,
  ⟨Penal.art364, [.hecho "difundeNoticiasFalsasEnTiempoDeGuerraQueMenoscabanLaResistenciaDelEstado"], .afirma, "prisionDeCincoADiezAnios"⟩,
  ⟨Penal.art370, [.hecho "hechosDelIncisoTresDelArticuloAnteriorCometidosEnConflictoArmado"], .afirma, "dobleDeLaPena"⟩,
  ⟨Penal.art372, [.hecho "practicaActosHostilesNoAprobadosContraEstadoExtranjero"], .afirma, "prisionDeDosAOchoAnios"⟩,
  ⟨Penal.art378, [.hecho "violaDeberesHumanitariosConPrisionerosHeridosOPoblacionCivil"], .afirma, "prisionDeVeinteATreintaAnios"⟩,
  ⟨Penal.art382, [.hecho "hacePropagandaReeleccionariaDeLaPresidencia"], .afirma, "prisionDeDosASeisAnios"⟩,
  ⟨Penal.art390, [.hecho "propagaDoctrinasQueTiendenADestruirPorLaViolenciaLaOrganizacionDeLaNacion"], .afirma, "prisionDeUnoACincoAniosYMultaDeTrescientosATresMilQuetzales"⟩,
  ⟨Penal.art423, [.hecho "funcionarioQueDictaResolucionesContrariasALaConstitucionOQueNoEjecutaLasLeyes"], .afirma, "prisionDeUnoADosAnios"⟩,
  ⟨Penal.art428, [.hecho "funcionarioQuePercibioEmolumentosAntesDePoderDesempenarElCargoODespuesDeDeberCesar"], .afirma, "obligadoARestituirlosSinPerjuicioDeLaSancion"⟩,
  ⟨Penal.art432, [.hecho "funcionarioQueNombraASabiendasAPersonaQueNoReuneLosRequisitosDeLey"], .afirma, "prisionDeSeisMesesADosAniosYMultaDeDiezMilAVeinticincoMilQuetzales"⟩,
  ⟨Penal.art433, [.hecho "funcionarioQueSeArrogaASabiendasFacultadesQueNoCorrespondenASuCargo"], .afirma, "prisionDeSeisMesesADosAniosYMultaDeDiezMilAVeinticincoMilQuetzales"⟩,
  ⟨Penal.art435, [.hecho "funcionarioDeTelegrafosQueSuponeOFalsificaUnDespacho"], .afirma, "prisionDeUnoATresAnios"⟩,
  ⟨Penal.art448Quater, [.hecho "prestaSuNombreOSuRazonSocialParaColaborarEnDelitosDelTituloTrece"], .afirma, "prisionDeCincoADiezAniosYMultaDeCincuentaMilAQuinientosMilQuetzales"⟩,
  ⟨Penal.art454, [.hecho "afirmaFalsamenteHaberseCometidoUnDelitoOSimulaPruebasMateriales"], .afirma, "prisionDeSeisMesesADosAnios"⟩,
  ⟨Penal.art458, [.hecho "evitaLaCitacionOComparecenciaAJuicioDeUnTerceroMedianteColusion"], .afirma, "prisionDeUnoACuatroAniosYMultaDeCincoMilAVeinticincoMilQuetzales"⟩,
  ⟨Penal.art460, [.hecho "testigoInterpreteTraductorOPeritoQueAfirmaFalsedadOOcultaLaVerdad"], .afirma, "prisionDeSeisMesesATresAniosYMultaDeCincuentaAMilQuetzales"⟩,
  ⟨Penal.art464, [.hecho "arbitroQueCometePrevaricato"], .afirma, "mismaSancionDelPrevaricatoDeJueces"⟩,
  ⟨Penal.art466, [.hecho "abogadoOMandatarioQueRepresentaALaParteContrariaEnElMismoAsunto"], .afirma, "multaDeDoscientosADosMilQuetzalesEInhabilitacionEspecialDeUnoADosAnios"⟩,
  ⟨Penal.art486, [.hecho "introduceDePropositoAnimalesEnHeredadAjenaCercadaCausandoDano"], .afirma, "arrestoDeTreintaASesentaDias"⟩,
  ⟨Penal.art491, [.hecho "medicoOPersonaSanitariaQueNoDaParteInmediatoDeDelitoPublicoContraLasPersonas"], .afirma, "arrestoDeVeinteASesentaDias"⟩,
  ⟨Penal.art492, [.hecho "recibioDeBuenaFeMonedaFalsaYLaHaceCircular", .maximo "valorEnQuetzales" 5], .afirma, "arrestoDeCincoATreintaDias"⟩
]

end Guatemala
