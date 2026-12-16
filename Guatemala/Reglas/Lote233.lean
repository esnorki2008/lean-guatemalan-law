import Guatemala.Textos.PropiedadIndustrial

namespace Guatemala

/- Lote 233: Ley de Propiedad Industrial (Decreto 57-2000), artículos restantes con
   plazos, cifras y mandatos expresos (trato nacional, medidas judiciales, transitorios y
   reformas penales). -/
def reglasLote233 : List Regla := [
  ⟨PropiedadIndustrial.art3, [.hecho "nacionalDeEstadoConTratadoDeTratoNacional"], .derecho, "tratoNoMenosFavorableQueElDeLosGuatemaltecos"⟩,
  ⟨PropiedadIndustrial.art3, [.hecho "personaConEstablecimientoRealEnEstadoConTratadoDeTratoNacional"], .derecho, "tratoNoMenosFavorableQueElDeLosGuatemaltecos"⟩,
  ⟨PropiedadIndustrial.art75, [.hecho "registroDeNombreComercial"], .afirma, "sigueElProcedimientoDeRegistroDeMarcas"⟩,
  ⟨PropiedadIndustrial.art80, [.hecho "comercianteQueIndicaNombreYDomicilioEnLosProductos", .hecho "nombreDelFabricanteEnCaracteresDestacados"], .permite, "indicarSuNombreYDomicilioAunConProductosDeOtroPais"⟩,
  ⟨PropiedadIndustrial.art187, [.hecho "procesoPorInfraccionDeDerechosOCompetenciaDesleal"], .permite, "juezOrdenarCesacionYComisoDeLosProductosInfractores"⟩,
  ⟨PropiedadIndustrial.art192, [.hecho "resolucionQueOrdenaLaSuspensionEnFrontera"], .obliga, "notificarInmediatamenteAlSolicitante"⟩,
  ⟨PropiedadIndustrial.art208, [.hecho "acuerdoEntreTitularYResponsableConResarcimientoOGarantiaDeLosPerjuicios", .hecho "autorizacionJudicial"], .permite, "ministerioPublicoAbstenerseDeContinuarLaAccionPenal"⟩,
  ⟨PropiedadIndustrial.art208, [.hecho "ministerioPublicoSeAbstieneDeLaAccionPenalPorAcuerdo"], .obliga, "juezLevantarLasMedidasCautelaresYArchivarElExpediente"⟩
]

end Guatemala
