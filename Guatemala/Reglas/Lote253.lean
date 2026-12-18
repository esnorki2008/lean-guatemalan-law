import Guatemala.Textos.Caza

namespace Guatemala

/- Lote 253. Ley de Caza. La comparación de meses se limita a la tabla transcrita,
   sin concluir autorización ni vigencia del calendario. -/
def reglasLote253 : List Regla := [
  ⟨Caza.art1, [.hecho "objetoDecreto36_2004"], .afirma, "objetivoRegularYControlarCazaParaUsoSostenible"⟩,
  ⟨Caza.art2, [.hecho "faunaSilvestreCinegeticaDelPais"], .afirma, "recursoNaturalRenovable"⟩,
  ⟨Caza.art3, [.hecho "capturaDeAnimalesSilvestres"], .afirma, "cazaEnSentidoDelDecreto36_2004"⟩,
  ⟨Caza.art4, [.hecho "personaExtranjeraConActividadesRelacionadasConCazaEnGuatemala"], .afirma, "sujetoAlDecreto36_2004"⟩,
  ⟨Caza.art5, [.hecho "determinacionDeEspeciesDeCazaAutorizada", .negativo "excepcionLegalDeCompetencia"], .afirma, "competenciaDelConap"⟩,
  ⟨Caza.art6, [.hecho "cazaDeSubsistencia"], .afirma, "tipoDeCazaClasificadoEnDecreto36_2004"⟩,
  ⟨Caza.art8, [.hecho "duenoDeFincaPrivada"], .permite, "extenderPermisoEscritoAdicionalALicencia"⟩,
  ⟨Caza.art9, [.hecho "licenciaDeCazaDeportivaParaExtranjero"], .requiere, "costoMinimoDobleDelNacional"⟩,
  ⟨Caza.art10, [.hecho "ejercicioDeCaceria"], .requiere, "registroOficialDelCazador"⟩,
  ⟨Caza.art11, [.hecho "cazadorQueCesaDefinitivamente"], .obliga, "cancelarRegistroAnteAutoridadCorrespondiente"⟩,
  ⟨Caza.art12, [.hecho "cazadorConLicenciaParaEspeciesYFechasDeterminadas"], .obliga, "solicitarAlConapAutorizacionEspecifica"⟩,
  ⟨Caza.art13, [.hecho "licenciasYAutorizacionesEspecificasDeCaza"], .afirma, "cobroCoordinadoYEjecutadoPorConap"⟩,
  ⟨Caza.art14, [.hecho "cazadorDeportivoODeSubsistencia", .hecho "requerimientoDeAutoridadCompetenteIdentificada"], .obliga, "presentarLicenciaOriginal"⟩,
  ⟨Caza.art15, [.hecho "cazadorDeportivo", .hecho "boletaControlDePiezas", .hecho "autorizacionesEspecificas", .hecho "licenciaCaceria"], .afirma, "documentosParaTransporteInternoDePiezas"⟩,
  ⟨Caza.art16, [.hecho "piezaDeFaunaCazada"], .requiere, "tomaDeDatosParaDinamicaPoblacional"⟩,
  ⟨Caza.art17, [.hecho "fondoPrivativoProteccionYFomentoFaunaSilvestre"], .afirma, "destinoDeFormarReservasYSitiosDeReproduccion"⟩,
  ⟨Caza.art18, [.hecho "fondoPrivativoProteccionYFomentoFaunaSilvestre"], .afirma, "administracionPorConap"⟩,
  ⟨Caza.art19, [.hecho "especieOdocoileusVirginianus", .intervalo "mesCalendario" 4 9], .afirma, "mesDentroDeTablaTranscritaArticulo19"⟩,
  ⟨Caza.art20, [.hecho "entradaEnVigorDecreto36_2004"], .obliga, "conapEstablecerInventariosEnCincoAniosDesdeVigencia"⟩,
  ⟨Caza.art21, [.hecho "cumplimientoDecreto36_2004"], .obliga, "conapPublicarAnualmenteListadoDeEspeciesDeCazaAbsolutamenteProhibida"⟩,
  ⟨Caza.art22, [.hecho "animalDeCazaVivoOMuerto"], .prohibe, "comercializarEnTerritorioNacional"⟩,
  ⟨Caza.art23, [.hecho "cazaEnEspera"], .afirma, "modalidadDeCazaContempladaEnArticulo23"⟩,
  ⟨Caza.art24, [.hecho "cazaDeportivaODeSubsistencia"], .prohibe, "cazaConTrampas"⟩,
  ⟨Caza.art25, [.hecho "ejecucionDeCalendarioCinegetico"], .afirma, "controlPorFuerzasDeSeguridadEnCoordinacionConConap"⟩,
  ⟨Caza.art26, [.hecho "autoridadDeControlDeCaza", .hecho "personaPracticandoCaceria"], .permite, "requerirLicenciaAutorizacionesYBoleta"⟩,
  ⟨Caza.art27, [.hecho "autoridadDeControlDeCaza", .hecho "enEjercicioDeFunciones"], .obliga, "proporcionarNombreCompletoYMostrarIdentificacion"⟩,
  ⟨Caza.art28, [.hecho "disposicionesPenalesDecreto36_2004"], .afirma, "accionPublica"⟩,
  ⟨Caza.art29, [.hecho "ejercicioDeCaceria", .negativo "autorizacionCorrespondiente", .negativo "licenciaDeAutoridadCompetente"], .afirma, "supuestoPenalDecreto36_2004"⟩,
  ⟨Caza.art30, [.hecho "cazadorDeportivoODeSubsistencia", .hecho "reincidenciaEnFaltasDeCaza"], .afirma, "cancelacionDeLicenciaYRegistroPorCincoAnios"⟩,
  ⟨Caza.art31, [.hecho "parqueNacional"], .prohibe, "cazar"⟩,
  ⟨Caza.art32, [.negativo "densidadesPoblacionalesConocidas", .negativo "excedentesAprovechablesEstablecidos"], .obliga, "conapAutorizarCuotasSinAfectarDinamicaReproductiva"⟩,
  ⟨Caza.art33, [.hecho "promulgacionDecreto36_2004"], .obliga, "ejecutivoEmitirReglamentoViaConapEnSesentaDiasDesdePromulgacion"⟩
]

end Guatemala
