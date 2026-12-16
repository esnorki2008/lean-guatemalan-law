import Guatemala.Textos.AreasProtegidas

namespace Guatemala

/- Lote 17: Ley de Áreas Protegidas (Decreto 4-89). Multas en quetzales. -/
def reglasLote17 : List Regla := [
  ⟨AreasProtegidas.art9, [.hecho "reservaTerritorialOFincaDeLaNacionConCaracteristicasAdecuadas"], .obliga, "dedicarsePreferentementeAConservacionBajoManejo"⟩,
  ⟨AreasProtegidas.art11, [.hecho "declaratoriaDeAreaProtegida"], .requiere, "estudioTecnicoDeLaUnidadDeEstudiosYPlaneamiento"⟩,
  ⟨AreasProtegidas.art11, [.hecho "estudioElaboradoPorEntidadPrivada"], .requiere, "evaluacionDeLaUnidadDeEstudiosYPlaneamiento"⟩,
  ⟨AreasProtegidas.art14, [.hecho "reservaNaturalPrivada", .hecho "requisitosDeLaLeyCumplidos"], .permite, "administrarlaDirectamenteOPorMandato"⟩,
  ⟨AreasProtegidas.art22, [.hecho "personaAsentadaDentroDeAreaProtegida"], .obliga, "adecuarSuPermanenciaALasNormasDeOperacion"⟩,
  ⟨AreasProtegidas.art24, [.hecho "conap"], .obliga, "elaborarAnualmenteListadosDeEspeciesAmenazadas"⟩,
  ⟨AreasProtegidas.art26, [.hecho "especieAmenazadaExtraidaDeLaNaturaleza"], .prohibe, "exportarlaYComercializarla"⟩,
  ⟨AreasProtegidas.art26, [.hecho "especieAmenazadaReproducidaPorPersonaAutorizada", .minimo "generacion" 2], .permite, "exportarla"⟩,
  ⟨AreasProtegidas.art30, [.hecho "especieExogenaEnEcosistemaProtegido", .negativo "aprobacionDelConap"], .prohibe, "introducirla"⟩,
  ⟨AreasProtegidas.art31, [.hecho "reservaNaturalPrivada", .hecho "informeFavorableAnualDelConap"], .exime, "impuestoTerritorialDeLaFincaOPorcion"⟩,
  ⟨AreasProtegidas.art35, [.hecho "aprovechamientoDeProductosDeVidaSilvestre"], .requiere, "autorizacionDelConap"⟩,
  ⟨AreasProtegidas.art36, [.hecho "colectaDePlantasYAnimalesEnAprovechamientoForestal"], .requiere, "permisoPreviodelConap"⟩,
  ⟨AreasProtegidas.art37, [.hecho "captureOCazaDeAnimales"], .requiere, "licenciaRespectiva"⟩,
  ⟨AreasProtegidas.art38, [.hecho "licenciaDeAprovechamientoDeFaunaOFlora"], .niega, "autorizarActividadesEnAreasNoIndicadasNiEnPropiedadesParticulares"⟩,
  ⟨AreasProtegidas.art41, [.hecho "licenciaDeCaza"], .niega, "autorizarPortarArmaContundenteBlancaODeFuego"⟩,
  ⟨AreasProtegidas.art42, [.hecho "cazaOPescaDeportivaConArtesOArmasNoAprobadas"], .prohibe, "practicarlas"⟩,
  ⟨AreasProtegidas.art43, [.hecho "licenciaDeCazaOPesca"], .afirma, "validaSoloEnLaEpocaOficialAnual"⟩,
  ⟨AreasProtegidas.art44, [.hecho "licenciaDeCazaOPescaFamiliar", .maximo "personasCubiertas" 3], .afirma, "licenciaUnicaValida"⟩,
  ⟨AreasProtegidas.art46, [.hecho "licenciaDeCazaOPescaParaInvestigacionOSubsistencia"], .exime, "pagoDeLicenciaYDePorEjemplar"⟩,
  ⟨AreasProtegidas.art48, [.hecho "cazaORecoleccionEnAreaProtegidaOZonaDeAmortiguamiento", .negativo "permitidoPorPlanMaestroYOperativo"],
    .prohibe, "cazarORecolectar"⟩,
  ⟨AreasProtegidas.art50, [.hecho "importacionDeFloraOFaunaSilvestre"], .requiere, "aprobacionExpresa"⟩,
  ⟨AreasProtegidas.art53, [.hecho "reproduccionComercialDeAnimalesOPlantasSilvestres"], .requiere, "cumplirRequisitosDelReglamento"⟩,
  ⟨AreasProtegidas.art54, [.hecho "empresaDeReproduccionYComercializacionDeVidaSilvestre"], .requiere, "regenciaDeProfesionalEspecializado"⟩,
  ⟨AreasProtegidas.art71, [.hecho "aspiranteASecretarioEjecutivoDelConap", .hecho "guatemalteco", .hecho "profesionalUniversitarioConLicenciatura"],
    .afirma, "cumpleCalidadesParaSecretarioEjecutivo"⟩,
  ⟨AreasProtegidas.art76, [.hecho "licenciaDeAprovechamientoCazaPescaTransporteOExportacionDeVidaSilvestre"], .afirma, "laEmiteElConap"⟩,
  ⟨AreasProtegidas.art81, [.hecho "transporteOComercioDeEjemplaresNoAutorizadosEnLicencia", .intervalo "quetzalesDeMulta" 25 500],
    .afirma, "multaConComisoDeArmasVehiculosYEquipo"⟩,
  ⟨AreasProtegidas.art81, [.hecho "negativaADevolverLicenciaPrescrita", .intervalo "quetzalesDeMulta" 25 500], .afirma, "multaAplicable"⟩,
  ⟨AreasProtegidas.art83, [.hecho "infraccionDeEmpresaAutorizada"], .afirma, "dobleDeLaMultaLaPrimeraVez"⟩,
  ⟨AreasProtegidas.art83, [.hecho "infraccionDeEmpresaAutorizada", .hecho "reincidencia"], .afirma, "cierreDeLaEmpresa"⟩,
  ⟨AreasProtegidas.art85, [.hecho "personaAfectadaPorHechosContraLaVidaSilvestre"], .derecho, "recurrirAlConapParaQueSeInvestigue"⟩
]

end Guatemala
