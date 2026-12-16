import Guatemala.Textos.OrganismoJudicial

namespace Guatemala

/- Lote 236: Ley del Organismo Judicial (Decreto 2-89), artículos restantes con plazos y
   mandatos expresos (supletoriedad, protocolización, comisiones, declinatoria, incidentes
   y disposiciones finales). -/
def reglasLote236 : List Regla := [
  ⟨OrganismoJudicial.art23, [.hecho "deficienciaDeOtraLey"], .afirma, "seSuplePorLaLeyDelOrganismoJudicial"⟩,
  ⟨OrganismoJudicial.art32, [.hecho "actoOContratoCelebradoEnElExteriorConEfectosEnGuatemala"], .permite, "partesSometerloALasFormalidadesDeLasLeyesNacionales"⟩,
  ⟨OrganismoJudicial.art41, [.hecho "documentoDelExtranjeroAntesDeLaProtocolizacion"], .obliga, "pagarElImpuestoDePapelSelladoYTimbresConTimbresFiscales"⟩,
  ⟨OrganismoJudicial.art99, [.hecho "juezDePrimeraInstanciaConDiligenciaDentroDeLaPoblacion"], .obliga, "practicarlaPersonalmente"⟩,
  ⟨OrganismoJudicial.art114, [.hecho "comisionAJuezDeLaMismaCategoria"], .afirma, "seDirigePorExhorto"⟩,
  ⟨OrganismoJudicial.art114, [.hecho "comisionAJuezInferior"], .afirma, "seDirigePorDespacho"⟩,
  ⟨OrganismoJudicial.art114, [.hecho "comisionASuperiorOAOtroEstado"], .afirma, "seDirigePorSuplicatorioOCartaRogatoria"⟩,
  ⟨OrganismoJudicial.art117, [.hecho "demandadoProcesadoORequeridoAnteJuezIncompetente", .maximo "diasParaInterponerLaDeclinatoria" 3], .permite, "pedirleQueSeInhibaYRemitaLoActuado"⟩,
  ⟨OrganismoJudicial.art117, [.hecho "resolucionSobreLaDeclinatoria"], .afirma, "apelable"⟩,
  ⟨OrganismoJudicial.art139, [.hecho "incidenteSobreCuestionesDeHecho", .maximo "audienciasDePrueba" 2, .maximo "diasHabilesParaLasAudiencias" 10], .obliga, "juezRecibirLasPruebasOfrecidas"⟩,
  ⟨OrganismoJudicial.art170, [.hecho "diligenciaComisionadaALugarDistintoDeLaResidencia"], .prohibe, "comisionarlaASecretariosOAPersonasSinJurisdiccion"⟩,
  ⟨OrganismoJudicial.art176, [.hecho "originalUnicoODocumentoQueNoPuedeReponerse"], .prohibe, "devolverlo"⟩
]

end Guatemala
