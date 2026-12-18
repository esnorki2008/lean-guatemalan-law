import Guatemala.Textos.Canteras

namespace Guatemala

/- Lote 248. Canteras. Solo los encabezados disponibles en la copia parcial.
   Las multas se comparan en quetzales enteros y las distancias en centímetros. -/
def reglasLote248 : List Regla := [
  ⟨Canteras.art12, [.hecho "licenciaExplotacionCantera", .negativo "derechosAdquiridosPreviosSobreInmuebles", .minimo "superficieTotalEnMetrosCuadrados" 50000001], .prohibe, "otorgarAreaSolicitada"⟩,
  ⟨Canteras.art13, [.hecho "titularLicenciaCantera", .hecho "dentroDelPerimetro"], .derecho, "exclusividadSobreSustanciasConcedidas"⟩,
  ⟨Canteras.art14, [.hecho "titularLicenciaCantera"], .derecho, "disponerDeSustanciasObtenidasDuranteTrabajos"⟩,
  ⟨Canteras.art15, [.hecho "condicionesIgualesDeCantera", .intervalo "porcentajeEnteroCapitalGuatemalteco" 51 100], .obliga, "darPreferenciaASociedad"⟩,
  ⟨Canteras.art16, [.hecho "licenciaExploracionCantera"], .afirma, "plazoInicialDeUnAnio"⟩,
  ⟨Canteras.art16, [.hecho "licenciaExplotacionCantera", .minimo "aniosPlazoInicial" 41], .niega, "plazoAdmitido"⟩,
  ⟨Canteras.art17, [.hecho "titularLicenciaExploracionCantera"], .obliga, "rendirInformeDentroDeQuinceDiasPreviosAVencimiento"⟩,
  ⟨Canteras.art18, [.hecho "titularLicenciaCantera"], .obliga, "vigilarTrabajosParaPrevenirAccidentes"⟩,
  ⟨Canteras.art19, [.hecho "titularLicenciaCantera"], .obliga, "impedirEntradaDeOperariosEbrios"⟩,
  ⟨Canteras.art20, [.hecho "infraccionDeCanteras", .negativo "reincidencia", .negativo "sancionEspecial", .intervalo "multaQuetzales" 5 100], .afirma, "multaDentroDeEscalaGeneral"⟩,
  ⟨Canteras.art21, [.hecho "renunciaDelTitularDeLicenciaCantera"], .afirma, "cancelacionDefinitivaLicenciaCantera"⟩,
  ⟨Canteras.art22, [.hecho "explotacionDeCantera", .negativo "licenciaDeExplotacion", .intervalo "multaQuetzales" 50 1000], .afirma, "multaDentroDeEscalaEspecialCanteras"⟩,
  ⟨Canteras.art23, [.hecho "incumplimientoInformeArticulo17Canteras", .intervalo "multaQuetzales" 50 1000], .afirma, "multaDentroDeEscalaEspecialCanteras"⟩,
  ⟨Canteras.art24, [.hecho "titularLicenciaCantera"], .afirma, "impuestoDeOtorgamientoEsTributoEspecifico"⟩,
  ⟨Canteras.art25, [.hecho "impuestoDeOtorgamientoDeLicenciaCantera"], .obliga, "pagarUnaSolaVezPorAdelantado"⟩,
  ⟨Canteras.art26, [.hecho "impuestoDeSuperficieDeCanteras"], .requiere, "licenciaDeExplotacion"⟩,
  ⟨Canteras.art27, [.hecho "extraccionDeMineralPorTitularDeLicenciaCantera"], .afirma, "regaliaDirectaYProporcional"⟩,
  ⟨Canteras.art28, [.hecho "titularLicenciaExplotacionCantera"], .obliga, "pagarISRSegunDisposicionesAplicables"⟩,
  ⟨Canteras.art29, [.hecho "titularLicenciaCantera"], .exime, "otrosImpuestosOArbitriosFueraDeEspecificosYGenerales"⟩,
  ⟨Canteras.art30, [.hecho "exploracionOExplotacionDeCantera"], .obliga, "direccionGeneralMineriaEHidrocarburosVigilarCumplimiento"⟩,
  ⟨Canteras.art31, [.hecho "excavacionDeCanteraCercaDeFerrocarril", .negativo "derechosAdquiridos", .maximo "distanciaHorizontalEnCentimetros" 2999], .prohibe, "ejecutarExcavacion"⟩,
  ⟨Canteras.art32, [.hecho "otorgamientoDeLicenciaCantera"], .afirma, "competenciaMinisterioDeEconomia"⟩,
  ⟨Canteras.art33, [.hecho "circunstanciasEspecialesPorColindanciaConOtraCanteraOConcesion"], .permite, "direccionGeneralExigirMedidaYAmojonamientoACostaDelInteresado"⟩,
  ⟨Canteras.art34, [.hecho "materiaDeCanteras", .negativo "casoPrevistoEnLeyDeCanteras"], .afirma, "resuelveMinisterioDeEconomiaPorAnalogiaConCodigoDeMineria"⟩
]

end Guatemala
