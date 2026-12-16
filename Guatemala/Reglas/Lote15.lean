import Guatemala.Textos.MercadoValores

namespace Guatemala

/- Lote 15: Ley del Mercado de Valores y Mercancías (Decreto 34-96). Multas en «unidades de multa»
   (cada unidad entre Q100 y Q1,000, art. 90); plazos en la unidad de la clave. -/
def reglasLote15 : List Regla := [
  ⟨MercadoValores.art4, [.hecho "ofertaPublicaDeValores", .negativo "valorInscrito"], .prohibe, "hacerLaOfertaPublica"⟩,
  ⟨MercadoValores.art9, [.hecho "registradorDelMercadoDeValores"], .afirma, "periodoDeSeisAnios"⟩,
  ⟨MercadoValores.art11, [.hecho "aspiranteARegistrador", .maximo "aniosDeEdad" 29], .prohibe, "asumirElCargoDeRegistrador"⟩,
  ⟨MercadoValores.art11, [.hecho "aspiranteARegistrador", .hecho "dirigenteDeOrganizacionPolitica"], .prohibe, "asumirElCargoDeRegistrador"⟩,
  ⟨MercadoValores.art11, [.hecho "aspiranteARegistrador", .hecho "administradorOGerenteDeBancoBolsaOAgente"],
    .prohibe, "asumirElCargoDeRegistrador"⟩,
  ⟨MercadoValores.art17, [.hecho "actoODocumentoDelRegistro"], .afirma, "esPublico"⟩,
  ⟨MercadoValores.art23, [.hecho "solicitudDeBolsaDeComercioCompleta", .maximo "diasDesdeLaSolicitud" 15],
    .afirma, "resolucionEnPlazo"⟩,
  ⟨MercadoValores.art23, [.hecho "solicitudDeBolsaDeComercioCompleta", .minimo "diasDesdeLaSolicitud" 16, .negativo "resolucionDictada"],
    .niega, "resolucionEnPlazo"⟩,
  ⟨MercadoValores.art26, [.hecho "ofertaPublicaDeValores"], .afirma, "noRequiereAutorizacionPreviaSoloInscripcion"⟩,
  ⟨MercadoValores.art27, [.hecho "ofertaPublicaDeValores", .negativo "inscripcionVigente"], .prohibe, "realizarLaOferta"⟩,
  ⟨MercadoValores.art29, [.hecho "ofertaPublicaDeValores"], .requiere, "informacionVerazSobreValoresYSituacionDelEmisor"⟩,
  ⟨MercadoValores.art41, [.hecho "personaJuridica", .negativo "inscritaEnElRegistro"], .niega, "calidadDeAgente"⟩,
  ⟨MercadoValores.art42, [.hecho "inscripcionComoAgente"], .requiere, "sociedadAnonimaConAccionesNominativas"⟩,
  ⟨MercadoValores.art49, [.hecho "solicitudDeInscripcionComoAgente", .maximo "diasDesdeLaRecepcion" 15], .afirma, "resolucionEnPlazo"⟩,
  ⟨MercadoValores.art49, [.hecho "solicitudDeInscripcionComoAgente", .minimo "diasDesdeLaRecepcion" 16, .negativo "resolucionDictada"],
    .niega, "resolucionEnPlazo"⟩,
  ⟨MercadoValores.art50, [.hecho "agenteInscrito", .maximo "diasDesdeElCierreDelEjercicio" 120], .afirma, "estadosFinancierosAuditadosEnPlazo"⟩,
  ⟨MercadoValores.art50, [.hecho "agenteInscrito", .minimo "diasDesdeElCierreDelEjercicio" 121, .negativo "estadosFinancierosRemitidos"],
    .niega, "estadosFinancierosAuditadosEnPlazo"⟩,
  ⟨MercadoValores.art70, [.hecho "contratoDeBolsa", .negativo "pactoDeLasPartesEnContrario"], .afirma, "seDeemeContratoDeContado"⟩,
  ⟨MercadoValores.art83, [.hecho "suspensionDeInscripcionDeValores"], .requiere, "audienciaPorDiezDiasAlEmisor"⟩,
  ⟨MercadoValores.art86, [.hecho "suspensionDeInscripcionDeAgente"], .requiere, "audienciaPorCincoDias"⟩,
  ⟨MercadoValores.art89, [.hecho "imposicionDeSancion"], .requiere, "audienciaPorDiezDiasAlPresuntoInfractor"⟩,
  ⟨MercadoValores.art90, [.hecho "unidadDeMulta"], .afirma, "valorEntreCienYMilQuetzales"⟩,
  ⟨MercadoValores.art91, [.hecho "incumplimientoDeApercibimiento"], .afirma, "multaDeCienAQuinientasUnidades"⟩,
  ⟨MercadoValores.art92, [.hecho "ofertaPublicaIndebida"], .afirma, "multaDeMilACincoMilUnidades"⟩,
  ⟨MercadoValores.art93, [.hecho "agenteQueRegistraNegociosSimulados"], .afirma, "multaDeCincoMilACincuentaMilUnidades"⟩,
  ⟨MercadoValores.art96, [.hecho "usoIndebidoDeDenominacionPrivativa", .hecho "animoDeInducirAError"],
    .afirma, "multaDeCincoMilACincuentaMilUnidades"⟩,
  ⟨MercadoValores.art97, [.hecho "multaFirme", .maximo "diasDesdeElRequerimiento" 5], .afirma, "pagoEnPlazo"⟩,
  ⟨MercadoValores.art97, [.hecho "multaFirme", .minimo "diasDesdeElRequerimiento" 6, .negativo "multaPagada"],
    .afirma, "procedeElCobroEjecutivo"⟩
]

end Guatemala
