import Guatemala.Textos.AccesoInformacion

namespace Guatemala

/- Lote 165: Ley de Acceso a la Información Pública (Decreto 57-2008), arts. 3–72 seleccionados:
   principios, reserva, hábeas data, plazos de respuesta, recurso de revisión y delitos. -/
def reglasLote165 : List Regla := [
  ⟨AccesoInformacion.art5, [.hecho "personaIndividualOJuridica"], .derecho, "solicitarYObtenerInformacionPublica"⟩,
  ⟨AccesoInformacion.art7, [.hecho "cambioEnLaInformacionDelSujetoObligado", .maximo "diasParaActualizar" 30], .obliga, "actualizarLaInformacion"⟩,
  ⟨AccesoInformacion.art15, [.hecho "interesadoQueUsaInformacionPublica"], .afirma, "respondePenalYCivilmentePorSuUso"⟩,
  ⟨AccesoInformacion.art18, [.hecho "consultaEnLasOficinasDelSujetoObligado"], .afirma, "gratuita"⟩,
  ⟨AccesoInformacion.art19, [.hecho "sujetoObligado"], .obliga, "designarUnaUnidadDeInformacionPublica"⟩,
  ⟨AccesoInformacion.art24, [.hecho "investigacionDeViolacionesDeDerechosHumanosOLesaHumanidad"], .prohibe, "clasificarlaComoConfidencialOReservada"⟩,
  ⟨AccesoInformacion.art25, [.hecho "clasificacionDeInformacionReservada"], .requiere, "resolucionDeLaMaximaAutoridadPublicadaEnElDiarioOficial"⟩,
  ⟨AccesoInformacion.art27, [.hecho "informacionReservada", .minimo "anosDeReserva" 8], .afirma, "dejaDeSerReservada"⟩,
  ⟨AccesoInformacion.art28, [.hecho "persistenciaDeLasCausasDeReserva", .intervalo "anosDeAmpliacion" 1 5, .maximo "anosTotalesDeReserva" 12], .permite, "ampliarElPlazoDeReserva"⟩,
  ⟨AccesoInformacion.art29, [.hecho "informacionReservadaOConfidencial", .hecho "ordenJudicial", .hecho "indispensableEnUnProceso"], .obliga, "ponerlaADisposicionDeLaJusticia"⟩,
  ⟨AccesoInformacion.art31, [.hecho "difusionDeDatosPersonales", .negativo "consentimientoExpresoPorEscrito"], .prohibe, "difundirDistribuirOComercializarlos"⟩,
  ⟨AccesoInformacion.art33, [.hecho "solicitudDeDatosPersonalesDelTitular", .maximo "diasHabilesDeEntrega" 10], .obliga, "entregarLosDatosEnFormatoComprensible"⟩,
  ⟨AccesoInformacion.art35, [.hecho "negativaDeEntregarOCorregirDatosPersonales"], .permite, "recursoDeRevision"⟩,
  ⟨AccesoInformacion.art36, [.hecho "informacionPublicaEnArchivosAdministrativos", .negativo "actoJuridicamenteJustificado"], .prohibe, "destruirAlterarMutilarOOcultarla"⟩,
  ⟨AccesoInformacion.art38, [.hecho "solicitudDeInformacion"], .permite, "formularlaVerbalEscritaOElectronica"⟩,
  ⟨AccesoInformacion.art42, [.hecho "solicitudAdmitida", .maximo "diasParaResolver" 10], .obliga, "unidadDeInformacionEmitirResolucion"⟩,
  ⟨AccesoInformacion.art43, [.hecho "volumenYExtensionJustificanAmpliacion", .maximo "diasDeProrroga" 10], .permite, "ampliarElPlazoDeRespuesta"⟩,
  ⟨AccesoInformacion.art44, [.hecho "sujetoObligadoSinRespuestaEnPlazo", .maximo "diasPosterioresAlVencimiento" 10], .obliga, "otorgarLaInformacionSinCosto"⟩,
  ⟨AccesoInformacion.art45, [.hecho "solicitudDeInformacionPublica"], .obliga, "resolucionPorEscrito"⟩,
  ⟨AccesoInformacion.art46, [.hecho "derechoDeAccesoALaInformacion"], .afirma, "protegidoPorElProcuradorDeLosDerechosHumanos"⟩,
  ⟨AccesoInformacion.art48, [.hecho "sujetoObligado"], .obliga, "presentarInformeAnualAlProcuradorAntesDeFinalizarEnero"⟩,
  ⟨AccesoInformacion.art50, [.hecho "autoridadEducativa"], .obliga, "incluirElDerechoDeAccesoEnLaCurriculaDeEstudios"⟩,
  ⟨AccesoInformacion.art54, [.hecho "solicitanteConInformacionNegada", .maximo "diasDesdeLaNotificacion" 15], .permite, "recursoDeRevisionAnteLaMaximaAutoridad"⟩,
  ⟨AccesoInformacion.art58, [.hecho "recursoDeRevisionInterpuesto", .maximo "diasParaResolver" 5], .obliga, "maximaAutoridadResolverEnDefinitiva"⟩,
  ⟨AccesoInformacion.art58, [.hecho "resolucionDeLaMaximaAutoridad"], .afirma, "resolucionPublica"⟩,
  ⟨AccesoInformacion.art60, [.hecho "resolucionDelRecursoDeRevision", .maximo "diasParaCumplir" 5], .obliga, "cumplirExactamenteLoResuelto"⟩,
  ⟨AccesoInformacion.art60, [.hecho "procedimientoDeRevisionAgotado"], .permite, "accionDeAmparo"⟩,
  ⟨AccesoInformacion.art64, [.hecho "comercializacionDeDatosPersonalesSinAutorizacion", .intervalo "anosDePrision" 5 8, .intervalo "quetzalesDeMulta" 50000 100000], .afirma, "prisionMultaYComiso"⟩,
  ⟨AccesoInformacion.art65, [.hecho "alteracionODestruccionDeDatosPersonalesEnArchivosPublicos", .intervalo "anosDePrision" 5 8, .intervalo "quetzalesDeMulta" 50000 100000], .afirma, "prisionYMulta"⟩,
  ⟨AccesoInformacion.art66, [.hecho "retencionArbitrariaDeInformacion", .intervalo "anosDePrision" 1 3, .intervalo "quetzalesDeMulta" 10000 50000], .afirma, "prisionInhabilitacionEspecialYMulta"⟩,
  ⟨AccesoInformacion.art67, [.hecho "revelacionDeInformacionConfidencialOReservada", .intervalo "anosDePrision" 5 8, .intervalo "quetzalesDeMulta" 50000 100000], .afirma, "prisionInhabilitacionEspecialYMulta"⟩,
  ⟨AccesoInformacion.art68, [.hecho "sujetoObligado", .maximo "diasDesdeLaVigencia" 180], .obliga, "conformarUnidadesDeInformacionYActualizarObligacionesDeOficio"⟩,
  ⟨AccesoInformacion.art70, [.hecho "creacionDeUnidadesDeInformacion"], .afirma, "sinErogacionesAdicionalesSalvoCasosJustificados"⟩
]

end Guatemala
