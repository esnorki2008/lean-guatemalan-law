import Guatemala.Textos.OrganismoLegislativo

namespace Guatemala

/- Lote 230: Ley Orgánica del Organismo Legislativo (Decreto 63-94), artículos restantes
   con mandatos, plazos y prohibiciones expresos (patrimonio, comisiones, sesiones,
   interpelaciones, personal y auditoría externa). -/
def reglasLote230 : List Regla := [
  ⟨OrganismoLegislativo.art5, [.hecho "aplicacionDeLaLeyOrganicaDelOrganismoLegislativo"], .obliga, "interpretarlaConformeALaConstitucionYLaLeyDelOrganismoJudicial"⟩,
  ⟨OrganismoLegislativo.art6, [.hecho "funcionLegislativaDelCongreso"], .afirma, "seEjerceMedianteElPlenoLaJuntaDirectivaYLasDemasComisiones"⟩,
  ⟨OrganismoLegislativo.art32, [.hecho "comisionExtraordinariaOEspecificaCreadaPorElCongreso"], .afirma, "funcionaPorTiempoDeterminadoYFinConcreto"⟩,
  ⟨OrganismoLegislativo.art33, [.hecho "sesionDeComisionOrdinariaExtraordinariaOEspecifica"], .obliga, "registrarlaPorSistemasElectronicosDeAudioYAudiovisuales"⟩,
  ⟨OrganismoLegislativo.art41, [.hecho "dictamenOInformeDeComision"], .obliga, "entregarloALaDireccionLegislativaPorMediosEscritosYElectronicos"⟩,
  ⟨OrganismoLegislativo.art48, [.hecho "bloquesLegislativosConRepresentacion"], .derecho, "identicosDerechos"⟩,
  ⟨OrganismoLegislativo.art67, [.hecho "diputadoQueFaltaALaEticaOIrrespetaAOtroRepresentante", .negativo "accionConstitutivaDeDelitoOFaltaConAntejuicio"], .permite, "juntaDirectivaSancionarlo"⟩,
  ⟨OrganismoLegislativo.art90, [.hecho "cuestionPreviaAprobada"], .afirma, "laDiscusionDelNegocioOriginalQuedaSujetaAlaDecision"⟩,
  ⟨OrganismoLegislativo.art90, [.hecho "cuestionPrevia"], .prohibe, "proponerCuestionesPreviasALasCuestionesPrevias"⟩,
  ⟨OrganismoLegislativo.art90, [.hecho "cuestionPrevia"], .requiere, "formalizarseInmediatamentePorEscrito"⟩,
  ⟨OrganismoLegislativo.art103, [.hecho "sistemaElectronicoDeVotacionSinFuncionar"], .requiere, "eleccionNominalYAVivaVozCandidatoPorCandidato"⟩,
  ⟨OrganismoLegislativo.art141, [.hecho "interpelacionPlanteada", .maximo "sesionesParaRealizarla" 5], .requiere, "celebrarseDentroDeLasCincoSesionesInmediatasSiguientes"⟩,
  ⟨OrganismoLegislativo.art141, [.hecho "preguntasBasicasDeInterpelacion", .minimo "horasDeAnticipacion" 48], .requiere, "comunicarseAlMinistroInterpelado"⟩,
  ⟨OrganismoLegislativo.art151, [.hecho "memorialOExpedienteSometidoAlCongreso"], .requiere, "calificacionDeDespachoPorLaJuntaDirectivaOLaComisionPermanente"⟩,
  ⟨OrganismoLegislativo.art154, [.hecho "asesorDeBloqueLegislativoOJuntaDirectiva"], .afirma, "cargoSinOposicion"⟩,
  ⟨OrganismoLegislativo.art163, [.hecho "auditoriaExternaDelCongreso"], .requiere, "firmaDeContadoresPublicosYAuditoresIndependientesAcreditadaYTernaDeLaJuntaDeJefesDeBloque"⟩,
  ⟨OrganismoLegislativo.art171, [.hecho "leyOrganicaDelOrganismoLegislativo"], .exime, "promulgacionYSancionDelOrganismoEjecutivo"⟩,
  ⟨OrganismoLegislativo.art172, [.hecho "reformaQueRestringeLosDerechosDeLosDiputados"], .afirma, "modificacionNoValida"⟩
]

end Guatemala
