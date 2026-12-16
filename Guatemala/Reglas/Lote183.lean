import Guatemala.Textos.OrganismoLegislativo

namespace Guatemala

/- Lote 183: Ley Orgánica del Organismo Legislativo (Decreto 63-94), artículos restantes con reglas
   explícitas: interpretación, instalación, comisiones, derechos de los diputados, licencias,
   debates, votación, veto, interpelaciones, actas y personal. -/
def reglasLote183 : List Regla := [
  ⟨OrganismoLegislativo.art5, [.hecho "leyOrganicaDelOrganismoLegislativo"], .afirma, "seInterpretaConLaConstitucionLaLeyDelOrganismoJudicialYLosPrecedentesDelPleno"⟩,
  ⟨OrganismoLegislativo.art5, [.hecho "disposicionInterpretativaDelPlenoEnDebatesYSesiones"], .afirma, "precedenteInvocableComoFuenteDeDerecho"⟩,
  ⟨OrganismoLegislativo.art8, [.hecho "sesionConstitutivaDelCongreso"], .afirma, "presididaPorJuntaDeDebatesDelDiputadoConMasPeriodosOMayorEdad"⟩,
  ⟨OrganismoLegislativo.art29, [.hecho "presidenteDeComision", .maximo "sesionesParaInformarLaIntegracion" 3], .obliga, "informarPorEscritoALaJuntaDirectivaLosIntegrantes"⟩,
  ⟨OrganismoLegislativo.art30, [.hecho "diputadoNoIntegranteDeLaComision"], .derecho, "asistirALasSesionesConVozPeroSinVoto"⟩,
  ⟨OrganismoLegislativo.art55, [.hecho "diputado", .maximo "diasDeLaAdministracionParaResponder" 30], .derecho, "recabarDatosInformesODocumentosDeLaAdministracionPublica"⟩,
  ⟨OrganismoLegislativo.art56, [.hecho "diputado"], .prohibe, "desempenarElCargoDeAsesorEnOrganismosDelEstadoMunicipalidadesOEntidadesAutonomas"⟩,
  ⟨OrganismoLegislativo.art64, [.hecho "licenciaDeDiputado", .maximo "mesesDeLicencia" 2], .afirma, "laOtorgaLaJuntaDirectivaOLaComisionPermanente"⟩,
  ⟨OrganismoLegislativo.art64, [.hecho "licenciaDeDiputado", .minimo "mesesDeLicencia" 3], .afirma, "laOtorgaElPleno"⟩,
  ⟨OrganismoLegislativo.art87, [.hecho "alusionPersonalConJuicioDeValorOInexactitud"], .derecho, "elAludidoUsarLaPalabraEnFormaBreve"⟩,
  ⟨OrganismoLegislativo.art87, [.hecho "aludidoQueExcedeLosLimites"], .afirma, "presidenteLeRetiraLaPalabra"⟩,
  ⟨OrganismoLegislativo.art111, [.hecho "iniciativaDeLeyDelOrganismoEjecutivoOJudicial"], .afirma, "despuesDeSuLecturaPasaALaComisionCorrespondiente"⟩,
  ⟨OrganismoLegislativo.art111, [.hecho "iniciativaDelOrganismoEjecutivo"], .permite, "ministroDeEstadoHacerUsoDeLaPalabraParaExplicarla"⟩,
  ⟨OrganismoLegislativo.art121, [.hecho "articuloSuficientementeDiscutido"], .afirma, "sePasaAVotarSeguidamente"⟩,
  ⟨OrganismoLegislativo.art121, [.hecho "votacionDeEnmiendas"], .requiere, "primeroSupresionTotalLuegoSupresionParcialSustitucionYAdicion"⟩,
  ⟨OrganismoLegislativo.art122, [.hecho "articuloEnmendado", .negativo "enmiendaPorSupresionTotal"], .afirma, "seDiscuteYVotaSoloSuAceptacionORechazo"⟩,
  ⟨OrganismoLegislativo.art130, [.hecho "vetoDelDecreto"], .afirma, "elPlenoPuedeAceptarloRechazarloORemitirloAComision"⟩,
  ⟨OrganismoLegislativo.art142, [.hecho "debateSobreVotoDeFaltaDeConfianza"], .afirma, "cadaDiputadoPuedeTomarLaPalabraHastaDosVeces"⟩,
  ⟨OrganismoLegislativo.art142, [.hecho "ministroAfectadoPorLaInterpelacion"], .permite, "participarSinLimiteDeVecesEnElDebate"⟩,
  ⟨OrganismoLegislativo.art148, [.hecho "sesionDelCongresoODeSusComisiones"], .requiere, "versionTaquigraficaTextualYLiteral"⟩,
  ⟨OrganismoLegislativo.art148, [.hecho "actaDeSesion", .maximo "horasDespuesDeLaSesion" 72], .afirma, "actasADisposicionDeDiputadosYPublicoALas72Horas"⟩,
  ⟨OrganismoLegislativo.art150, [.hecho "comunicacionAlPresidenteDeLaRepublica"], .afirma, "firmadaPorElPresidenteDelCongreso"⟩,
  ⟨OrganismoLegislativo.art155, [.hecho "asesorParlamentarioParaProyectoEspecificoTemporal"], .afirma, "relacionDeNaturalezaCivilAPlazoFijoYNoLaboral"⟩,
  ⟨OrganismoLegislativo.art156, [.hecho "empleadoDelCongreso", .hecho "ordenManifiestamenteIlegal"], .exime, "obligacionDeAcatarla"⟩,
  ⟨OrganismoLegislativo.art165, [.hecho "tomaDePosesionDeDiputados"], .obliga, "presidenteTomarElJuramentoDeLeyFrenteAlPabellonNacional"⟩,
  ⟨OrganismoLegislativo.art167, [.hecho "ministroDeEstadoQueConcurreAlCongresoPorInterpelacion"], .exime, "comisionDeEtiquetaParaRecibirlo"⟩
]

end Guatemala
