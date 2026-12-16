import Guatemala.Textos.Tributario

namespace Guatemala

/- Lote 93: Código Tributario (Decreto 6-91): hecho generador, responsables, pago, exenciones,
   infracciones y responsabilidad. Montos en quetzales y plazos en días. -/
def reglasLote93 : List Regla := [
  ⟨Tributario.art16, [.hecho "invalidezJuridicaDelActoGenerador"], .exime, "obligacionTributariaNacida"⟩,
  ⟨Tributario.art19, [.hecho "administracionTributaria"], .obliga, "planificarDirigirYControlarLaAplicacionRecaudacionYFiscalizacionDeTributos"⟩,
  ⟨Tributario.art24, [.hecho "contribuyenteFallecido"], .afirma, "albaceaHerederosOLegatariosCumplenSusObligaciones"⟩,
  ⟨Tributario.art28, [.hecho "personaDesignadaPorLaLeyParaRetenerOPercibirElTributo"], .obliga, "efectuarLaRetencionOPercepcionYEnterarla"⟩,
  ⟨Tributario.art31, [.hecho "realizacionDelHechoGenerador"], .afirma, "nacimientoDeLaObligacionTributaria"⟩,
  ⟨Tributario.art33, [.hecho "actoJuridicoCondicionadoConCondicionResolutoria"], .afirma, "produceEfectosTributariosDesdeSuCelebracion"⟩,
  ⟨Tributario.art33, [.hecho "actoJuridicoCondicionadoConCondicionSuspensiva"], .afirma, "produceEfectosTributariosAlCumplirseLaCondicion"⟩,
  ⟨Tributario.art41, [.hecho "propietarioDeEmpresaInscritaEnRegistroMercantilOCivil"], .obliga, "retenerLosPorcentajesQueDisponeLaLeyYEnterarlos"⟩,
  ⟨Tributario.art42, [.hecho "prorrogaOFacilidadesDePagoConcedidas", .minimo "cuotasConsecutivasIncumplidas" 2], .afirma, "terminaLaProrrogaOFacilidad"⟩,
  ⟨Tributario.art44, [.hecho "contribuyenteConCreditosTributariosLiquidosYExigibles"], .permite, "compensarSusDeudasTributariasAnteElMinisterioDeFinanzas"⟩,
  ⟨Tributario.art53, [.hecho "prescripcionTributaria"], .permite, "interponerlaComoAccionOComoExcepcion"⟩,
  ⟨Tributario.art54, [.hecho "ajusteDeAuditoriaATributosDeclarados", .maximo "montoDelAjusteEnQuetzalesPorPeriodo" 1000], .permite, "noIniciarElProcedimientoAdministrativo"⟩,
  ⟨Tributario.art59, [.hecho "interesResarcitorioAFavorDelFisco"], .afirma, "secomputaDesdeElDiaFijadoParaPagarHastaElPagoEfectivo"⟩,
  ⟨Tributario.art62, [.hecho "actoConPartesExentasYNoExentas"], .afirma, "seCumpleLaObligacionEnProporcionALaParteNoExenta"⟩,
  ⟨Tributario.art64, [.hecho "exencionOtorgada", .negativo "disposicionEnContrarioDeLaLey"], .prohibe, "extenderlaATributosPosteriores"⟩,
  ⟨Tributario.art65, [.hecho "contribuyenteQueRealizaEfectivaYDirectamenteLaActividadExenta", .hecho "cumpleRequisitosLegales"], .derecho, "exencionOBeneficioTributario"⟩,
  ⟨Tributario.art66, [.hecho "normaTributariaSancionatoria"], .afirma, "rigeParaElFuturo"⟩,
  ⟨Tributario.art66, [.hecho "normaQueSuprimeInfraccionesOEstableceSancionesMasBenignas", .hecho "favoreceAlInfractor", .negativo "afectaResolucionesOSentenciasFirmes"], .afirma, "tieneEfectoRetroactivo"⟩,
  ⟨Tributario.art70, [.hecho "presuncionDeDelitoTributario"], .obliga, "administracionTributariaDenunciarDeInmediatoALaAutoridadJudicialPenal"⟩,
  ⟨Tributario.art72, [.hecho "presuncionEnMateriaDeInfraccionesYSanciones"], .afirma, "admitePruebaEnContrario"⟩,
  ⟨Tributario.art73, [.hecho "hechoQueConstituyeMasDeUnaInfraccion"], .afirma, "seSancionaCadaUna"⟩,
  ⟨Tributario.art77, [.hecho "responsabilidadPorInfracciones"], .afirma, "esPersonalSalvoExcepcionesDelCodigo"⟩,
  ⟨Tributario.art78, [.hecho "incapacidadLegalYAbsoluta"], .exime, "responsabilidadPorInfraccion"⟩,
  ⟨Tributario.art78, [.hecho "casoFortuitoOFuerzaMayor"], .exime, "responsabilidadPorInfraccion"⟩,
  ⟨Tributario.art79, [.hecho "autorDeInfraccionTributaria"], .afirma, "responsableDeLaInfraccion"⟩,
  ⟨Tributario.art80, [.hecho "participaDirectamenteInduceOParticipaEnHechosSinLosCualesNoHabriaInfraccion"], .afirma, "seConsideraAutor"⟩,
  ⟨Tributario.art81, [.hecho "sujetoPasivoConRepresentante"], .afirma, "responsableAnteLaAdministracionPorActosDeSusRepresentantes"⟩,
  ⟨Tributario.art83, [.hecho "sujetoPasivoConPersonalDependiente"], .afirma, "responsableAnteLaAdministracionPorActosDeSuPersonal"⟩,
  ⟨Tributario.art88, [.hecho "faltaODeterminacionIncorrectaDeLaObligacionDetectadaPorLaAdministracion", .negativo "constituyeDelito"], .afirma, "omisionDePagoDeTributos"⟩,
  ⟨Tributario.art95, [.hecho "profesionalOTecnicoQueCumpleObligacionesTributariasDeUnSujetoPasivo", .hecho "incumplimientoPorDolo"], .afirma, "responsableDelIncumplimiento"⟩
]

end Guatemala
