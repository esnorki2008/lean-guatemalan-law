import Guatemala.Textos.Educacion

namespace Guatemala

/- Lote 11: Ley de Educación Nacional (Decreto Legislativo 12-91). Texto mayormente programático:
   solo se modelan obligaciones, definiciones con cifras y requisitos explícitos. -/
def reglasLote11 : List Regla := [
  ⟨Educacion.art4, [.hecho "sistemaEducativoNacional"], .afirma, "participativoRegionalizadoDescentralizadoYDesconcentrado"⟩,
  ⟨Educacion.art33, [.hecho "estado"], .obliga, "garantizarLibertadDeEnsenanzaYCriterioDocente"⟩,
  ⟨Educacion.art33, [.hecho "estado"], .obliga, "propiciarEducacionGratuitaYObligatoriaEnLosLimitesDeEdad"⟩,
  ⟨Educacion.art34, [.hecho "educando"], .obliga, "participarActivaRegularYPuntualmenteEnElProcesoEducativo"⟩,
  ⟨Educacion.art43, [.hecho "educacionInicial", .maximo "aniosDeEdad" 4], .afirma, "dentroDeLaEducacionInicial"⟩,
  ⟨Educacion.art43, [.hecho "educacionInicial", .minimo "aniosDeEdad" 5], .niega, "dentroDeLaEducacionInicial"⟩,
  ⟨Educacion.art50, [.hecho "educacionEspecialEnCentroPublicoOPrivado"], .requiere, "autorizacionSupervisionYEvaluacionDelMinisterio"⟩,
  ⟨Educacion.art61, [.hecho "nivelCicloOGradoDelSistemaEducativo"], .obliga, "aplicarLaEducacionFisica"⟩,
  ⟨Educacion.art70, [.hecho "sistemaEducativoNacional"], .obliga, "evaluarseDeFormaPermanente"⟩,
  ⟨Educacion.art79, [.hecho "educandoDeNivelObligatorio", .hecho "inicioDelCicloEscolar"], .derecho, "utilesEscolaresGratuitos"⟩,
  ⟨Educacion.art83, [.hecho "textoDeEnsenanzaDeParticularesOEntidadInternacional"], .requiere, "autorizacionDelMinisterioDeEducacion"⟩,
  ⟨Educacion.art83, [.hecho "textoDeEnsenanza", .hecho "contravieneFinesPrincipiosOContenidoDeLaLey"], .prohibe, "autorizarloParaElSistemaEducativo"⟩,
  ⟨Educacion.art89, [.hecho "financiamientoDeLaEducacionNacional", .minimo "porcentajeDeIngresosOrdinariosDelEstado" 35],
    .afirma, "recursoMinimoCumplido"⟩,
  ⟨Educacion.art89, [.hecho "financiamientoDeLaEducacionNacional", .maximo "porcentajeDeIngresosOrdinariosDelEstado" 34],
    .niega, "recursoMinimoCumplido"⟩,
  ⟨Educacion.art89, [.hecho "transferenciaPrivadaAEducacion"], .afirma, "deducibleDelImpuestoSobreLaRenta"⟩,
  ⟨Educacion.art94, [.hecho "propietarioDeLotificacion"], .obliga, "otorgarTerrenoAlEstadoParaEscuelasYAreasRecreativas"⟩,
  ⟨Educacion.art98, [.hecho "empresaIndustrialAgricolaPecuariaOComercial", .negativo "escuelaGuarderiaOCentroCulturalEstablecidos"],
    .afirma, "sujetaASancionesDelMinisterio"⟩,
  ⟨Educacion.art101, [.hecho "otorgamientoDePlazas"], .obliga, "aplicarLaLeyDeDignificacionYCatalogacionDelMagisterio"⟩,
  ⟨Educacion.art102, [.hecho "asignacionPresupuestariaAEducacion", .maximo "porcentajeDelProductoInternoBruto" 6],
    .obliga, "incrementarlaHastaElSietePorCiento"⟩,
  ⟨Educacion.art104, [.hecho "ministerioDeEducacion", .maximo "aniosDesdeLaVigenciaDeLaLey" 2], .afirma, "plazoParaCumplirArt41NConforme"⟩
]

end Guatemala
