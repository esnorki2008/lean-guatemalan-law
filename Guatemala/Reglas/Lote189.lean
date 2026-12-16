import Guatemala.Textos.Tributario

namespace Guatemala

/- Lote 189: Código Tributario (Decreto 6-91), artículos restantes con reglas explícitas: campo de
   aplicación, tributos, obligaciones y responsables, prescripción, infracciones, Administración
   Tributaria, domicilio fiscal, notificaciones, procedimiento y proceso económico-coactivo. -/
def reglasLote189 : List Regla := [
  ⟨Tributario.art1, [.hecho "relacionJuridicaOriginadaPorTributosDelEstado", .negativo "relacionAduaneraOMunicipal"], .afirma, "regidaPorElCodigoTributario"⟩,
  ⟨Tributario.art1, [.hecho "relacionTributariaAduaneraOMunicipal"], .afirma, "elCodigoTributarioSeAplicaSupletoriamente"⟩,
  ⟨Tributario.art11, [.hecho "tributoConHechoGeneradorDeActividadEstatalGeneralNoRelacionadaConElContribuyente"], .afirma, "impuesto"⟩,
  ⟨Tributario.art13, [.hecho "tributoPorBeneficiosDirectosDeObrasPublicasOServiciosEstatales"], .afirma, "contribucionEspecial"⟩,
  ⟨Tributario.art13, [.hecho "contribucionPorMejoras"], .afirma, "limiteElGastoTotalYElIncrementoDeValorDelInmueble"⟩,
  ⟨Tributario.art23, [.hecho "contribuyenteOResponsable"], .obliga, "pagarTributosInteresesYSancionesYCumplirDeberesFormales"⟩,
  ⟨Tributario.art23, [.hecho "exencionDelPagoDeUnTributo"], .afirma, "noLiberaDeLasDemasObligaciones"⟩,
  ⟨Tributario.art25, [.hecho "personaQueCumpleObligacionesAtribuidasAlContribuyentePorDisposicionDeLaLey"], .afirma, "responsablePorDeudaAjena"⟩,
  ⟨Tributario.art25, [.hecho "responsableQuePagaConDineroPropio"], .derecho, "accionDeRepeticionContraElContribuyente"⟩,
  ⟨Tributario.art34, [.hecho "hechoGeneradorCondicionadoPorLaLey"], .afirma, "seAplicanLasReglasDelArticuloAnterior"⟩,
  ⟨Tributario.art50, [.hecho "determinacionDeLaObligacionTributaria"], .afirma, "interrumpeLaPrescripcion"⟩,
  ⟨Tributario.art68, [.hecho "sujetoTributarioOSuRepresentanteQueDebePresentarDeclaracion"], .obliga, "presentarlaConformeAlCodigo"⟩,
  ⟨Tributario.art71, [.hecho "pagoExtemporaneoDeRetenciones"], .afirma, "infraccionTributaria"⟩,
  ⟨Tributario.art71, [.hecho "moraOOmisionDelPagoDeTributos"], .afirma, "infraccionTributaria"⟩,
  ⟨Tributario.art71, [.hecho "resistenciaALaAccionFiscalizadora"], .afirma, "infraccionTributaria"⟩,
  ⟨Tributario.art71, [.hecho "incumplimientoDeObligacionesFormales"], .afirma, "infraccionTributaria"⟩,
  ⟨Tributario.art82, [.hecho "profesionalOTecnicoQueEmiteDictamenTributario"], .obliga, "ajustarseALasNormasYPrincipiosLegalesCientificosOTecnicos"⟩,
  ⟨Tributario.art98, [.hecho "administracionTributaria"], .obliga, "verificarElCorrectoCumplimientoDeLasLeyesTributarias"⟩,
  ⟨Tributario.art113, [.hecho "personaJuridica"], .afirma, "deberesFormalesCumplidosPorSusRepresentantesLegales"⟩,
  ⟨Tributario.art114, [.hecho "lugarDesignadoParaRecibirCitacionesYNotificaciones"], .afirma, "domicilioFiscal"⟩,
  ⟨Tributario.art123, [.hecho "gestionAnteLaAdministracionTributaria"], .permite, "actuarPersonalmenteOPorRepresentanteLegalOMandatario"⟩,
  ⟨Tributario.art136, [.hecho "promotorDeExpedienteAdministrativo"], .obliga, "senalarCasaOLugarParaRecibirNotificaciones"⟩,
  ⟨Tributario.art136, [.hecho "primeraSolicitudSinLugarParaNotificaciones"], .afirma, "seSuspendeElTramiteHastaQueSeSenale"⟩,
  ⟨Tributario.art137, [.hecho "notificacionNoPersonal", .hecho "defensaDelContribuyenteGarantizada"], .permite, "administracionTributariaEstablecerOtroProcedimientoIdoneo"⟩,
  ⟨Tributario.art139, [.hecho "interesadoSabedorDeLaResolucionEnElExpediente"], .afirma, "laNotificacionSurteEfectosDesdeEseMomento"⟩,
  ⟨Tributario.art145, [.hecho "contribuyenteRequeridoQueNoCumple"], .afirma, "determinacionDeOficio"⟩,
  ⟨Tributario.art148, [.hecho "evacuadaONoLaAudiencia"], .permite, "resolverParaMejorResolver"⟩,
  ⟨Tributario.art160, [.hecho "defectosUOmisionesDeProcedimiento"], .permite, "enmendarElTramite"⟩,
  ⟨Tributario.art160, [.hecho "vicioSustancialEnLasActuaciones"], .permite, "declararLaNulidad"⟩,
  ⟨Tributario.art167, [.hecho "recursoOProcesoContenciosoAdministrativo"], .afirma, "igualSignificado"⟩,
  ⟨Tributario.art168, [.hecho "recursoContenciosoAdministrativoTributario"], .afirma, "seAplicaLaLeyDeLoContenciosoAdministrativoYSupletoriamenteElCodigoProcesalCivil"⟩,
  ⟨Tributario.art180, [.hecho "terceriaExcluyenteDeDominio"], .requiere, "interponerseAntesDeLaEscrituraTraslativaDeDominio"⟩,
  ⟨Tributario.art180, [.hecho "terceriaPreferenteDePago"], .requiere, "interponerseAntesDeEfectuarseElPago"⟩,
  ⟨Tributario.art185, [.hecho "materiaNoPrevistaEnLaSeccion"], .afirma, "seAplicanElCodigoProcesalCivilYLaLeyDelOrganismoJudicial"⟩,
  ⟨Tributario.art188, [.hecho "codigoTributarioVigente", .maximo "anosParaPublicarTextoOrdenado" 1], .obliga, "organismoEjecutivoPublicarTextoUnicoOrdenadoYActualizado"⟩
]

end Guatemala
