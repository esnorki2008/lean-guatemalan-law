import Guatemala.Textos.Orden

namespace Guatemala.Orden

/- Lecturas parciales. Cada fila enlaza una consecuencia con su artículo fuente.
   Las condiciones de una fila se evalúan en conjunción para el mismo caso. -/

private def grupo1 : List Regla := [
  ⟨art1, [.hecho "invasion"], .afirma, "aplicaOrdenPublico"⟩,
  ⟨art1, [.hecho "perturbacionGraveDePaz"], .afirma, "aplicaOrdenPublico"⟩,
  ⟨art1, [.hecho "calamidadPublica"], .afirma, "aplicaOrdenPublico"⟩,
  ⟨art1, [.hecho "actividadContraSeguridadEstado"], .afirma, "aplicaOrdenPublico"⟩,
  ⟨art2, [.hecho "supuestoOrdenPublico"], .obliga, "presidenteCalificaEnConsejo"⟩,
  ⟨art6, [.hecho "decretoAlarma"], .obliga, "darCuentaInmediataAlCongreso"⟩,
  ⟨art6, [.hecho "decretoCalamidad"], .obliga, "darCuentaInmediataAlCongreso"⟩,
  ⟨art6, [.hecho "decretoSitio"], .obliga, "darCuentaInmediataAlCongreso"⟩,
  ⟨art6, [.hecho "decretoPrevencion"], .exime, "intervencionCongreso"⟩,
  ⟨art8, [.hecho "decretoPrevencion"], .exime, "aprobacionCongreso"⟩,
  ⟨art8, [.hecho "decretoPrevencion"], .requiere, "vigenciaHasta15Dias"⟩,
  ⟨art8, [.hecho "decretoPrevencion", .minimo "diasVigencia" 16], .afirma, "excedePlazoPrevencion"⟩,
  ⟨art13, [.hecho "decretoAlarma"], .obliga, "ejecutivoSeñalaTerritorio"⟩,
  ⟨art14, [.hecho "prevenirDañosCalamidad"], .permite, "ejecutivoDecretaCalamidad"⟩,
  ⟨art15, [.hecho "estadoCalamidad"], .permite, "presidenteCentralizaServiciosSegunDecreto"⟩,
  ⟨art16, [.hecho "rebelionParaCambioInstitucionalViolento"], .permite, "ejecutivoDecretaSitio"⟩,
  ⟨art17, [.hecho "estadoSitio"], .afirma, "presidenteGobiernaPorMinistroDefensa"⟩,
  ⟨art18, [.hecho "estadoSitio", .hecho "entidadEstatal", .hecho "auxilioRequeridoDeSuCompetencia"], .obliga, "cooperar"⟩,
  ⟨art19, [.hecho "estadoSitio"], .afirma, "aplicanMedidasPrevencionYAlarma"⟩,
  ⟨art23, [.hecho "declaracionGuerra"], .requiere, "solicitudEjecutivo"⟩,
  ⟨art23, [.hecho "declaracionGuerra"], .requiere, "decretoCongreso"⟩,
  ⟨art24, [.hecho "estadoGuerra"], .afirma, "ordenPublicoSupletoria"⟩]

private def grupo2 : List Regla := [
  ⟨art25, [.hecho "providenciaAutoridadOrdenPublico"], .afirma, "caracterEjecutivo"⟩,
  ⟨art26, [.hecho "impugnacionOrdenPublico", .negativo "excepcionArt27"], .afirma, "soloRecursoResponsabilidad"⟩,
  ⟨art27, [.hecho "aplicacionOrdenPublico", .hecho "violaGarantiaNoLimitable"], .permite, "recurrirAmparo"⟩,
  ⟨art27, [.hecho "aplicacionOrdenPublico"], .permite, "exhibicionParaComprobarTrato"⟩,
  ⟨art28, [.hecho "detencionArt28"], .requiere, "duracionIndispensable"⟩,
  ⟨art28, [.hecho "detencionArt28", .minimo "horasTrasCese" 25], .afirma, "excedePlazoDetencion"⟩,
  ⟨art29, [.hecho "infraccionGeneralArt29"], .requiere, "multaDe5A100Quetzales"⟩,
  ⟨art30, [.hecho "multaOrdenPublico"], .requiere, "plazoMinimo48Horas"⟩,
  ⟨art30, [.hecho "multaOrdenPublico", .hecho "enPlazoPago"], .permite, "pedirReconsideracion"⟩,
  ⟨art30, [.hecho "reconsideracionMulta"], .obliga, "resolverEnDosDiasHabiles"⟩,
  ⟨art31, [.hecho "aplicacionOrdenPublico"], .prohibe, "afectarOrganismosEstado"⟩,
  ⟨art32, [.hecho "ceseDecretoRestriccion"], .obliga, "presidenteInformaCongresoEnUnMes"⟩,
  ⟨art33, [.hecho "infraccionDisposicionEmergencia"], .permite, "detencionArt33"⟩,
  ⟨art33, [.hecho "detencionArt33"], .obliga, "ponerInmediatamenteADisposicionJuezTurno"⟩,
  ⟨art34, [.hecho "decretoRestriccion"], .obliga, "publicacionInmediataYAmplia"⟩,
  ⟨art35, [.hecho "emergencia", .hecho "organoPublicidad"], .obliga, "evitarPublicacionesQueAgravarianSituacion"⟩,
  ⟨art35, [.hecho "emergencia", .hecho "organoPublicidad", .hecho "reincidenciaTrasAmonestacionArt35"], .permite, "censuraPrevia"⟩,
  ⟨art36, [.hecho "auxilioRequeridoConformeLey"], .obliga, "prestarAuxilio"⟩,
  ⟨art37, [.hecho "disolucionObligada", .negativo "casoArt10"], .obliga, "dosPrevencionesAIntervalosPrudentes"⟩,
  ⟨art38, [.hecho "garantiaArt58Restringida", .hecho "sospechaFundadaConspiracionRelacionada"], .permite, "retenerCorrespondencia"⟩,
  ⟨art39, [.hecho "documentosIncautadosOrdenPublico", .hecho "hechosAjenos"], .niega, "feEnJuicio"⟩,
  ⟨art40, [.hecho "emergencia", .hecho "partido", .hecho "cooperaConCausa"], .permite, "suspenderFuncionamientoPartido"⟩,
  ⟨art40, [.hecho "emergencia", .hecho "partido", .lectura "calificativoSoloParaOtrasEntidades"], .permite, "suspenderFuncionamientoPartido"⟩,
  ⟨art42, [.hecho "ingresoArt42"], .obliga, "presentarOrdenEscritaFuncionario"⟩]

private def grupo3 : List Regla := [
  ⟨art43, [.hecho "reformaOrdenPublico"], .requiere, "dosTerciosTotalDiputados"⟩,
  ⟨art43, [.minimo "diputadosSolicitantes" 20], .afirma, "iniciativaReformaOrdenPublico"⟩,
  ⟨art43, [.hecho "iniciativaEjecutivoEnConsejo"], .afirma, "iniciativaReformaOrdenPublico"⟩,
  ⟨art44, [.hecho "disposicionOpuestaAOrdenPublico"], .afirma, "derogacionSegunOrdenPublico"⟩,
  ⟨art45, [], .afirma, "inicioOrdenPublico19660505"⟩]

def reglas : List Regla :=
  grupo1 ++ grupo2 ++ grupo3

end Guatemala.Orden
