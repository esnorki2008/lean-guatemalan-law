import Guatemala.Textos.GarantiasMobiliarias

namespace Guatemala

/- Lote 140: Ley de Garantías Mobiliarias (Decreto 51-2007), arts. 1–80 seleccionados: constitución,
   publicidad, Registro, prelación y ejecución. Plazos en horas, días hábiles y años. -/
def reglasLote140 : List Regla := [
  ⟨GarantiasMobiliarias.art1, [.hecho "garantiasMobiliarias"], .afirma, "reguladasPorLaLeyYPorElRegistroDeGarantiasMobiliarias"⟩,
  ⟨GarantiasMobiliarias.art3, [.hecho "garantiaMobiliaria"], .afirma, "derechoRealDeGarantiaConstituidoPorElDeudorGaranteAFavorDelAcreedor"⟩,
  ⟨GarantiasMobiliarias.art8, [.hecho "materiaNoDispuestaPorLaLey"], .afirma, "seAplicaLaLegislacionMercantilYCivilYLosUsos"⟩,
  ⟨GarantiasMobiliarias.art10, [.hecho "garantiaMobiliaria"], .afirma, "seConstituyePorContratoDeGarantiaOPorDisposicionDeLaLey"⟩,
  ⟨GarantiasMobiliarias.art11, [.hecho "garantiaMobiliariaSinPosesion"], .requiere, "contratoPorEscrito"⟩,
  ⟨GarantiasMobiliarias.art11, [.hecho "garantiaMobiliariaSinPosesion", .negativo "pactoEnContrario"], .afirma, "surteEfectosEntrePartesDesdeLaFirma"⟩,
  ⟨GarantiasMobiliarias.art12, [.hecho "contratoDeGarantiaNoPosesoria"], .requiere, "escrituraPublicaDocumentoPrivadoConFirmasLegalizadasOFormaElectronica"⟩,
  ⟨GarantiasMobiliarias.art13, [.hecho "deudorGaranteEntregaLaPosesionOControlDeLosBienes"], .afirma, "garantiaPosesoriaSurteEfectosEntrePartes"⟩,
  ⟨GarantiasMobiliarias.art15, [.hecho "garantiaMobiliariaSinPublicidad"], .niega, "oponibilidadFrenteATerceros"⟩,
  ⟨GarantiasMobiliarias.art19, [.hecho "garantiaMobiliariaSobreCreditosDelDeudorGarante"], .afirma, "publicidadPorInscripcionRegistral"⟩,
  ⟨GarantiasMobiliarias.art23, [.hecho "variasGarantiasNotificadasSobreElMismoCredito"], .obliga, "deudorPagarConformeALaPrimeraNotificacionRecibida"⟩,
  ⟨GarantiasMobiliarias.art37, [.hecho "garantiaSobreDerechosDePropiedadIntelectual"], .afirma, "publicidadPorInscripcionEnElRegistroDeGarantiasMobiliarias"⟩,
  ⟨GarantiasMobiliarias.art39, [.hecho "garantiaPosesoriaConInscripcionRegistral"], .permite, "convertirseEnGarantiaSinPosesionManteniendoSuPrelacion"⟩,
  ⟨GarantiasMobiliarias.art40, [.hecho "registroDeGarantiasMobiliarias"], .afirma, "dependenciaPublicaDelMinisterioDeEconomia"⟩,
  ⟨GarantiasMobiliarias.art44, [.hecho "inscripcionEnElRegistro", .negativo "otroPlazoPactado"], .afirma, "vigenciaDeCincoAnosRenovablePorPeriodosDeTres"⟩,
  ⟨GarantiasMobiliarias.art44, [.hecho "inscripcionRenovada"], .afirma, "conservaLaFechaDePrelacionOriginal"⟩,
  ⟨GarantiasMobiliarias.art47, [.hecho "cualquierPersona"], .derecho, "accesoAlRegistroYCopiaDeLasInscripciones"⟩,
  ⟨GarantiasMobiliarias.art49, [.hecho "garantiaSobreBienesInscritosEnOtrosRegistros"], .obliga, "anotarlaSimultaneamenteEnEsosRegistros"⟩,
  ⟨GarantiasMobiliarias.art52, [.hecho "subregistrador"], .afirma, "nombradoPorElMinistroDeEconomiaPorAcuerdoMinisterial"⟩,
  ⟨GarantiasMobiliarias.art54, [.hecho "prelacionDeLaGarantiaMobiliaria"], .afirma, "seDeterminaPorElMomentoDeSuPublicidad"⟩,
  ⟨GarantiasMobiliarias.art55, [.hecho "compradorEnElCursoNormalDeLosNegocios"], .derecho, "recibirLosBienesLibresDeGravamen"⟩,
  ⟨GarantiasMobiliarias.art59, [.hecho "demandaDeEjecucionPresentada", .maximo "horasParaRequerirAlDeudor" 24], .obliga, "juezRequerirAlDeudorGaranteElPago"⟩,
  ⟨GarantiasMobiliarias.art60, [.hecho "deudorGaranteNotificadoORequerido", .maximo "diasHabilesParaOponerse" 3], .permite, "oponerseALaEjecucion"⟩,
  ⟨GarantiasMobiliarias.art60, [.hecho "oposicionDelDeudorGarante"], .afirma, "soloAdmisiblesLasExcepcionesDePagoTotalYPrescripcion"⟩,
  ⟨GarantiasMobiliarias.art61, [.hecho "garantiaSinPosesionSobreBienesCorporalesTrasElPlazoDeOposicion"], .permite, "acreedorPedirOrdenDeDesapoderamientoConFuerzaPublica"⟩,
  ⟨GarantiasMobiliarias.art62, [.hecho "deudorOTerceroPagaElMontoAdeudadoYLosGastos"], .afirma, "terminaLaEjecucion"⟩,
  ⟨GarantiasMobiliarias.art63, [.hecho "bienesQueSeCotizanHabitualmenteEnElMercado"], .permite, "acreedorVenderlosDirectamenteAPrecioDeMercado"⟩,
  ⟨GarantiasMobiliarias.art66, [.hecho "abusoDelAcreedorGarantizadoEnElEjercicioDeSusDerechos"], .derecho, "deudorGaranteReclamarDanosYPerjuicios"⟩,
  ⟨GarantiasMobiliarias.art67, [.hecho "acreedorGarantizadoSubsiguientePagaLaObligacionDelPrimero"], .afirma, "seSubrogaEnLosDerechosDelPrecedente"⟩,
  ⟨GarantiasMobiliarias.art68, [.hecho "deudorGaranteNotificadoDelInicioDeLaEjecucion"], .afirma, "suspendidoSuDerechoDeVentaEnElCursoNormalDeNegocios"⟩,
  ⟨GarantiasMobiliarias.art70, [.hecho "contratoDeGarantiaMobiliaria"], .permite, "incorporarClausulaCompromisoria"⟩,
  ⟨GarantiasMobiliarias.art71, [.hecho "garantiaSinPosesionSobreBienesCorporales"], .afirma, "seRigePorLaLeyDelLugarDeUbicacionDeLosBienes"⟩,
  ⟨GarantiasMobiliarias.art79, [.hecho "garantiaMobiliariaYRegistro"], .exime, "escrituraPublicaDelArticulo1576DelCodigoCivil"⟩
]

end Guatemala
