import Guatemala.Textos.ProcesalCivilMercantil

namespace Guatemala

/- Lote 179: Código Procesal Civil y Mercantil (Decreto Ley 107), artículos aún no cubiertos:
   prueba (posiciones y testigos), embargo, concurso, quiebra y proceso sucesorio. -/
def reglasLote179 : List Regla := [
  ⟨ProcesalCivilMercantil.art25, [.hecho "juez"], .afirma, "obligacionesYAtribucionesSegunCodigoLeyDelOrganismoJudicialYReglamentoDeTribunales"⟩,
  ⟨ProcesalCivilMercantil.art29, [.hecho "secretarioDelTribunal"], .obliga, "expedirCertificacionesYConservarLosExpedientesPorOrden"⟩,
  ⟨ProcesalCivilMercantil.art52, [.hecho "personaQueNoEsDemandante", .negativo "jactancia"], .prohibe, "obligarlaADemandar"⟩,
  ⟨ProcesalCivilMercantil.art61, [.hecho "primeraSolicitudALosTribunales"], .requiere, "designacionDelJuezNombresEdadYResidenciaDelSolicitante"⟩,
  ⟨ProcesalCivilMercantil.art82, [.hecho "exhortoDespachoOSuplicatorio"], .obliga, "secretarioONotificadorPonerRazonFirmadaEnLosAutos"⟩,
  ⟨ProcesalCivilMercantil.art122, [.hecho "reconvencion"], .afirma, "tramitadaComoLaDemanda"⟩,
  ⟨ProcesalCivilMercantil.art125, [.hecho "terminoExtraordinarioDePrueba"], .afirma, "empiezaACorrerJuntoConElOrdinario"⟩,
  ⟨ProcesalCivilMercantil.art128, [.hecho "declaracionDePartesTestigosExpertosReconocimientoDocumentosCienciaOPresunciones"], .afirma, "mediosDePrueba"⟩,
  ⟨ProcesalCivilMercantil.art132, [.hecho "parteConPosiciones", .negativo "apoderadoConClausulaEspecial"], .obliga, "absolverPersonalmenteLasPosiciones"⟩,
  ⟨ProcesalCivilMercantil.art132, [.hecho "absolventeMenorDeEdad"], .afirma, "declaranSusRepresentantesLegales"⟩,
  ⟨ProcesalCivilMercantil.art133, [.hecho "posiciones"], .requiere, "hechosPersonalesControvertidosClarosYEnSentidoAfirmativo"⟩,
  ⟨ProcesalCivilMercantil.art134, [.hecho "obligadoADeclarar"], .obliga, "prestarJuramentoDeDecirLaVerdadYSerAdvertidoDelPerjurio"⟩,
  ⟨ProcesalCivilMercantil.art136, [.hecho "absolvente", .hecho "posicionesAbsueltas"], .derecho, "dirigirPreguntasAlArticulante"⟩,
  ⟨ProcesalCivilMercantil.art136, [.hecho "absolventeExigePresenciaDelArticulante", .intervalo "horasDeAnticipacion" 24 24], .afirma, "laDiligenciaNoSeLlevaACaboSiElArticulanteNoComparece"⟩,
  ⟨ProcesalCivilMercantil.art137, [.hecho "declaracionDeLasPartes"], .requiere, "levantarActaConIdentificacionJuramentoYContestaciones"⟩,
  ⟨ProcesalCivilMercantil.art138, [.hecho "enfermedadLegalmenteComprobadaDelDeclarante"], .afirma, "elTribunalSeTrasladaAlLugarDondeSeEncuentra"⟩,
  ⟨ProcesalCivilMercantil.art142, [.hecho "personaConConocimientoDeLosHechos", .negativo "justaCausa"], .obliga, "declararComoTestigo"⟩,
  ⟨ProcesalCivilMercantil.art142, [.hecho "litigante", .maximo "testigosPorHecho" 5], .permite, "presentarTestigosSobreCadaHechoAcreditable"⟩,
  ⟨ProcesalCivilMercantil.art147, [.hecho "incomparecenciaDeTestigos", .hecho "acuerdoDelProponente"], .permite, "practicarLaDiligenciaConLosQueConcurran"⟩,
  ⟨ProcesalCivilMercantil.art147, [.hecho "transferenciaDelDiaDeLasDeclaraciones", .maximo "vecesQueSePuedeConceder" 1], .permite, "concedersePorUnaSolaVez"⟩,
  ⟨ProcesalCivilMercantil.art151, [.hecho "repreguntasAlTestigo"], .requiere, "versarSobreLosHechosRelatadosPorElTestigo"⟩,
  ⟨ProcesalCivilMercantil.art159, [.hecho "audienciaDeTestigosSinTerminar"], .afirma, "seTieneHabilitadoTodoElTiempoNecesario"⟩,
  ⟨ProcesalCivilMercantil.art306, [.hecho "ejidoOParcelaConConcesionQueLoProhibe"], .afirma, "inembargable"⟩,
  ⟨ProcesalCivilMercantil.art306, [.hecho "pensionAlimenticiaPresenteOFutura"], .afirma, "inembargable"⟩,
  ⟨ProcesalCivilMercantil.art306, [.hecho "sumaDebidaAContratistaDeObraPublica", .negativo "obraConcluida"], .afirma, "inembargable"⟩,
  ⟨ProcesalCivilMercantil.art371, [.hecho "deudorQueSuspendioElPagoCorriente", .hecho "convenioPrevioRechazadoODesaprobado"], .afirma, "procedeElConcursoNecesario"⟩,
  ⟨ProcesalCivilMercantil.art371, [.hecho "deudorQueSuspendioElPagoCorriente", .hecho "bienesInsuficientesYLibres", .minimo "ejecucionesPendientes" 3], .afirma, "procedeElConcursoNecesario"⟩,
  ⟨ProcesalCivilMercantil.art379, [.hecho "convenioPrevioNoAprobado", .hecho "concursoNecesarioSinAvenimiento"], .afirma, "procedeLaDeclaratoriaDeQuiebra"⟩,
  ⟨ProcesalCivilMercantil.art392, [.hecho "creditoPorAlimentosPresentesOTrabajoPersonal"], .afirma, "gradoPrimeroDeLaGraduacionDeCreditos"⟩,
  ⟨ProcesalCivilMercantil.art392, [.hecho "creditoPorGastosDeUltimaEnfermedadFunerarYSucesion"], .afirma, "gradoSegundoDeLaGraduacionDeCreditos"⟩,
  ⟨ProcesalCivilMercantil.art392, [.hecho "creditoEstablecidoEnEscrituraPublica"], .afirma, "gradoTerceroSegunElOrdenDeSusFechas"⟩,
  ⟨ProcesalCivilMercantil.art392, [.hecho "creditoComun"], .afirma, "gradoCuartoDeLaGraduacionDeCreditos"⟩,
  ⟨ProcesalCivilMercantil.art417, [.hecho "heredero", .hecho "ausenciaContinuada", .hecho "muerteDelAusenteDeclarada"], .derecho, "obtenerLaPosesionDeLosBienes"⟩,
  ⟨ProcesalCivilMercantil.art459, [.hecho "testamentariaOIntestado"], .permite, "serConcursados"⟩,
  ⟨ProcesalCivilMercantil.art462, [.hecho "aperturaDelProcesoSucesorioConParteLegitima"], .obliga, "juezConvocarAJuntaDeHerederos"⟩,
  ⟨ProcesalCivilMercantil.art473, [.hecho "objecionesALaCubiertaDelTestamentoCerrado"], .prohibe, "tramitarElProcesoSucesorioEnFormaExtrajudicial"⟩
]

end Guatemala
