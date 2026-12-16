import Guatemala.Textos.SanidadVegetalAnimal

namespace Guatemala

/- Lote 156: Ley de Sanidad Vegetal y Animal (Decreto 36-98), arts. 1–50 seleccionados: competencia del
   MAGA, cuarentena, regentes, multas en quetzales e impugnación. -/
def reglasLote156 : List Regla := [
  ⟨SanidadVegetalAnimal.art2, [.hecho "leyDeSanidadVegetalYAnimal"], .afirma, "observanciaGeneralEnTodoElTerritorioNacionalYLaZonaEconomicaExclusiva"⟩,
  ⟨SanidadVegetalAnimal.art3, [.hecho "maga"], .afirma, "entidadResponsableDeAplicarLaLeyYSusReglamentos"⟩,
  ⟨SanidadVegetalAnimal.art4, [.hecho "serviciosDelMagaDelegados"], .permite, "magaCancelarlosSiNoSonSatisfactorios"⟩,
  ⟨SanidadVegetalAnimal.art5, [.hecho "estadoDeEmergenciaSanitaria"], .obliga, "magaAsignarAnualmenteUnFondoDeEmergencia"⟩,
  ⟨SanidadVegetalAnimal.art7, [.hecho "medidaFitozoosanitariaDeOtroPais", .hecho "demostracionObjetivaDeNivelAdecuadoDeProteccion"], .permite, "magaAceptarlaComoEquivalente"⟩,
  ⟨SanidadVegetalAnimal.art10, [.hecho "diagnosticoDePlagasYAnalisisDeResiduos"], .permite, "magaDelegarEnLaboratoriosPrivadosBajoSuSupervision"⟩,
  ⟨SanidadVegetalAnimal.art12, [.hecho "inspeccionDeMediosDeTransporteEnPuertosDeEntrada"], .requiere, "participacionDeUnDelegadoDelMaga"⟩,
  ⟨SanidadVegetalAnimal.art13, [.hecho "profesionalDeAgronomiaCapacitadoYAutorizado"], .permite, "ejercerLaFuncionOficialDeCuarentenaVegetal"⟩,
  ⟨SanidadVegetalAnimal.art15, [.hecho "partidaVegetalParaExportacion"], .afirma, "inspeccionadaYCertificadaPorElMaga"⟩,
  ⟨SanidadVegetalAnimal.art17, [.hecho "propietarioOPoseedorDeFinca"], .obliga, "permitirIngresoALasAutoridadesFitosanitarias"⟩,
  ⟨SanidadVegetalAnimal.art18, [.hecho "plagaODeEnfermedadEnFincaPrivada"], .permite, "magaOrdenarAlPropietarioSuCombate"⟩,
  ⟨SanidadVegetalAnimal.art19, [.hecho "aparecimientoDePlagasOResiduosToxicos"], .obliga, "denunciarloInmediatamenteAlMaga"⟩,
  ⟨SanidadVegetalAnimal.art21, [.hecho "animalOProductoQueRepresentaRiesgoSanitario"], .permite, "magaOrdenarTratamientoCuarentenaSacrificioODestruccion"⟩,
  ⟨SanidadVegetalAnimal.art24, [.hecho "magaDeSaludAnimal"], .obliga, "monitorearDetectarYDiagnosticarEnfermedadesEnTodoElTerritorio"⟩,
  ⟨SanidadVegetalAnimal.art25, [.hecho "profesionalDeMedicinaVeterinariaCapacitadoYAutorizado"], .permite, "ejercerLaFuncionOficialDeCuarentenaAnimal"⟩,
  ⟨SanidadVegetalAnimal.art26, [.hecho "productoVeterinarioOInsumoParaAlimentacionAnimal"], .requiere, "registroDelMaga"⟩,
  ⟨SanidadVegetalAnimal.art28, [.hecho "profesionalQueIncumpleLosRequisitosDeLaDelegacion"], .permite, "magaCancelarLaDelegacion"⟩,
  ⟨SanidadVegetalAnimal.art33, [.hecho "recomendacionDelRegente"], .afirma, "obligatoriaParaQuienContratoSusServicios"⟩,
  ⟨SanidadVegetalAnimal.art34, [.hecho "profesionalRegente"], .prohibe, "ocuparCargoPublicoQueLoVinculeAlLibreEjercicioDeSuFuncion"⟩,
  ⟨SanidadVegetalAnimal.art36, [.hecho "violacionALaLeyDeSanidad"], .afirma, "sancionadaPorElMagaSinPerjuicioDeLasPenasDelDelito"⟩,
  ⟨SanidadVegetalAnimal.art37, [.hecho "importacionSinAutorizacionDeVegetalesAnimalesOSuelo", .intervalo "quetzalesDeMulta" 10000 25000], .afirma, "decomisoYMulta"⟩,
  ⟨SanidadVegetalAnimal.art38, [.hecho "obstaculizarLaInspeccionOElCombateDePlagas", .intervalo "quetzalesDeMulta" 10000 25000], .afirma, "multa"⟩,
  ⟨SanidadVegetalAnimal.art39, [.hecho "infraccionDeDisposicionesCuarentenarias", .intervalo "quetzalesDeMulta" 25000 50000], .afirma, "multa"⟩,
  ⟨SanidadVegetalAnimal.art40, [.hecho "introducirOPropagarPlagaCuarentenaria", .intervalo "quetzalesDeMulta" 25000 50000], .afirma, "multa"⟩,
  ⟨SanidadVegetalAnimal.art41, [.hecho "funcionarioQuePermiteIngresoSinRequisitos", .intervalo "quetzalesDeMulta" 5000 10000], .afirma, "remocionInhabilitacionDeSeisAnosYMulta"⟩,
  ⟨SanidadVegetalAnimal.art42, [.hecho "reenvaseSinAutorizacionDeSustanciasQuimicasOBiologicas", .intervalo "quetzalesDeMulta" 3000 5000], .afirma, "decomisoYMulta"⟩,
  ⟨SanidadVegetalAnimal.art43, [.hecho "sustanciaSinRegistroDelMaga", .intervalo "quetzalesDeMulta" 25000 50000], .afirma, "decomisoYMulta"⟩,
  ⟨SanidadVegetalAnimal.art44, [.hecho "registroConDocumentosFalsos", .intervalo "quetzalesDeMulta" 25000 50000], .afirma, "multa"⟩,
  ⟨SanidadVegetalAnimal.art45, [.hecho "sustanciaQuimicaExpresamenteProhibida", .intervalo "quetzalesDeMulta" 25000 50000], .afirma, "decomisoYMulta"⟩,
  ⟨SanidadVegetalAnimal.art46, [.hecho "ventaDolosaDeSustanciasQueContaminanElAmbiente", .intervalo "quetzalesDeMulta" 25000 50000], .afirma, "decomisoYMulta"⟩,
  ⟨SanidadVegetalAnimal.art47, [.hecho "multasYSancionesDeLaLey"], .afirma, "fondosPrivativosDelMagaParaProgramasFitozoosanitarios"⟩,
  ⟨SanidadVegetalAnimal.art48, [.hecho "resolucionDelMaga"], .permite, "impugnarseConLaLeyDeLoContenciosoAdministrativo"⟩,
  ⟨SanidadVegetalAnimal.art49, [.hecho "registroAutorizacionOCertificadoLegalAnterior"], .afirma, "plenaValidez"⟩,
  ⟨SanidadVegetalAnimal.art50, [.hecho "reglamentosDeLaLey", .maximo "diasDespuesDeLaPublicacion" 90], .obliga, "emitirse"⟩
]

end Guatemala
