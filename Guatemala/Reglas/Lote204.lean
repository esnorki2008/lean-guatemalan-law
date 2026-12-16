import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 204: Código Civil (Decreto Ley 106), ocupación, posesión, accesión, usufructo,
   servidumbres, hipoteca, prenda y sucesión testamentaria. -/
def reglasLote204 : List Regla := [
  ⟨Civil.art606, [.hecho "animalNoDomesticoOPezQuePasaDeUnCriaderoAOtro", .negativo "atraidoPorArtificioOEngano"], .afirma, "propiedadDelDuenoDelCriaderoAlQuePaso"⟩,
  ⟨Civil.art606, [.hecho "animalOPezAtraidoPorArtificioOEngano"], .obliga, "aprehensorIndemnizarElPerjuicioYDevolverLaPieza"⟩,
  ⟨Civil.art609, [.hecho "animalSinMarcaEnTierraExplotadaEnComun", .negativo "pruebaEnContrario"], .afirma, "seReputaDelDuenoDeLaCriaDeLaMismaEspecieYRaza"⟩,
  ⟨Civil.art621, [.hecho "tituloTraslativoDeDominioIneficazPorSiSoloParaEnajenar"], .afirma, "justoTituloParaLaUsucapion"⟩,
  ⟨Civil.art626, [.hecho "poseedorQueReclamaGastos"], .obliga, "justificarElImporteDeLosGastos"⟩,
  ⟨Civil.art647, [.hecho "poseedorANombreAjenoQueComienzaAPoseerANombrePropio"], .afirma, "laPrescripcionCorreDesdeElDiaDelCambioDeCausa"⟩,
  ⟨Civil.art667, [.hecho "materialesDeTerceroDeBuenaFeEmpleadosDeMalaFe", .hecho "empleadorSinBienesParaResponder", .hecho "lasObrasAprovechanAlDuenoDelTerreno"], .afirma, "duenoDelTerrenoResponsableSubsidiariamenteDelValor"⟩,
  ⟨Civil.art675, [.hecho "cauceDeslindadoPorTrabajosConConcesionEspecial", .negativo "condicionDistintaEnLaConcesion"], .afirma, "formaParteDeLaConcesion"⟩,
  ⟨Civil.art677, [.hecho "porcionDeTerrenoSegregadaDeUnaRiberaAisladaEnElCauce"], .afirma, "perteneceAlDuenoDelTerrenoDeLaRiberaSegregada"⟩,
  ⟨Civil.art694, [.hecho "duenoDeLaMateriaEmpleadaConDerechoAIndemnizacion"], .permite, "exigirCosaIgualEnValorOElPrecioFijadoPorExpertos"⟩,
  ⟨Civil.art699, [.hecho "meritoArtisticoDeLaObraInferiorEnPrecioALaMateria"], .afirma, "duenoDeLaMateriaHaceSuyaLaNuevaEspecieConIndemnizacion"⟩,
  ⟨Civil.art733, [.hecho "usufructuarioDeUnPatrimonioOParteDeEl"], .obliga, "pagarLasAnualidadesDeRentasVitaliciasYLosInteresesDeLasDeudasOLegados"⟩,
  ⟨Civil.art733, [.hecho "usufructuarioQueAdelantaElCapitalDeUnaDeuda"], .derecho, "restitucionSinInteresesAlTerminarElUsufructo"⟩,
  ⟨Civil.art736, [.hecho "pleitoQueInteresaAlDuenoYAlUsufructuario", .hecho "usufructoATituloGratuito"], .afirma, "contribuyenALosGastosEnProporcionASusDerechos"⟩,
  ⟨Civil.art743, [.hecho "usufructuarioYPropietarioContribuyenAlSeguro"], .afirma, "propietarioPercibeElPrecioYElUsufructuarioContinuaEnElGoce"⟩,
  ⟨Civil.art743, [.hecho "propietarioSeNegoAContribuirAlSeguro", .hecho "seguroConstituidoSoloPorElUsufructuario"], .afirma, "usufructuarioPercibeElPrecioYDebeInvertirloEnLaReconstruccion"⟩,
  ⟨Civil.art761, [.hecho "servidumbreForzosaDeAcueductoParaInteresPrivado", .hecho "sobreEdificiosJardinesOHuertasExistentes"], .prohibe, "imponerLaServidumbre"⟩,
  ⟨Civil.art761, [.hecho "duenoDelTerrenoSirviente", .hecho "acequiaDescubiertaPerjudicialPorLaCalidadDelAgua"], .permite, "oponerseALaServidumbreDeAcueducto"⟩,
  ⟨Civil.art763, [.hecho "acequiaDescubiertaNoPeligrosa"], .permite, "constituirServidumbreForzosaDeAcueducto"⟩,
  ⟨Civil.art783, [.hecho "servidumbreDeAbrevaderoOSacaDeAgua"], .obliga, "predioSirvienteDarPasoAPersonasYGanados"⟩,
  ⟨Civil.art808, [.hecho "faltaDeTitulosDeServidumbreNoAdquiriblePorPrescripcion", .hecho "confesionJudicialOEscrituraDelDuenoSirvienteOSentenciaFirme"], .afirma, "suplenLaFaltaDeTitulo"⟩,
  ⟨Civil.art815, [.hecho "oposicionDelDuenoDelPredioDominanteALasObras"], .afirma, "controversiaResueltaSumariamente"⟩,
  ⟨Civil.art829, [.hecho "hipotecaSobreBienConDerechoEventualInscritoEnElRegistro"], .afirma, "seConstituyeConLasCondicionesOLimitacionesDeEseDerecho"⟩,
  ⟨Civil.art842, [.hecho "hipotecasYOtrasGarantiasConstituidasJuntas"], .requiere, "determinarLaParteDeGravamenAsignadaAcadaBien"⟩,
  ⟨Civil.art842, [.hecho "pendienteSaldoInsolutoDeLaPrendaGarantizadoPorHipoteca"], .afirma, "noHayResponsabilidadPersonalDelDeudor"⟩,
  ⟨Civil.art850, [.hecho "ventaJudicialDeBienesGravados"], .afirma, "seCubrenPrimeroConservacionContribucionesDeCincoAnosSegurosYGastosDelProcedimiento"⟩,
  ⟨Civil.art854, [.hecho "creditoSubhipotecadoOAnotado", .negativo "acuerdoEntreInteresados"], .requiere, "pagoConIntervencionJudicial"⟩,
  ⟨Civil.art862, [.hecho "propiedadProIndiviso"], .requiere, "consentimientoExpresoDeLosCopropietariosParaGravarToda"⟩,
  ⟨Civil.art862, [.hecho "nudaPropiedadYUsufructoDeDiversasPersonas"], .requiere, "consentimientoDelUsufructuarioParaElGravamen"⟩,
  ⟨Civil.art868, [.hecho "cedulaHipotecaria"], .requiere, "numeroDeOrdenSerieResumenCuponesFechaYFirmas"⟩,
  ⟨Civil.art878, [.hecho "cancelacionDeLaHipotecaDeCedulas"], .afirma, "porEscrituraPublicaSolicitudEscritaOSentenciaFirme"⟩,
  ⟨Civil.art888, [.hecho "garantiaEnFacturasPorCobrar"], .obliga, "depositarioCobrarRetenerElValorYAvisarAInteresados"⟩,
  ⟨Civil.art908, [.hecho "nuevoGravamenSobreBienesPignorados", .hecho "primerAcreedorNoQuiereONoPuedeConcederNuevoCredito"], .permite, "darlosEnGarantiaAOtraPersona"⟩,
  ⟨Civil.art911, [.hecho "nuevaMaquinariaVehiculosOSemovientesAdquiridosConFrutosEnPrenda"], .afirma, "garantiaPrendariaExtendidaALosNuevosBienes"⟩,
  ⟨Civil.art951, [.hecho "testamentoQueDesignaParteDeterminadaSinSenalarLaDeLosCoherederos"], .afirma, "losCoherederosDistribuyenConIgualdadElRestante"⟩,
  ⟨Civil.art953, [.hecho "vacanciaPorNoAceptacionDeLaHerencia", .negativo "derechoDeRepresentacion"], .afirma, "bienesPasanAlHeredoUniversalTestamentario"⟩,
  ⟨Civil.art967, [.hecho "testamentoEnBuqueDeGuerra"], .requiere, "contadorDosTestigosQueSepanLeerYEscribirYVistoBuenoDelComandante"⟩,
  ⟨Civil.art967, [.hecho "testamentoEnBuqueMercante"], .requiere, "autorizacionDelCapitanConDosTestigos"⟩,
  ⟨Civil.art997, [.hecho "herenciaConCondicion"], .afirma, "administracionConfiadaAHerederoSinCondicion"⟩,
  ⟨Civil.art999, [.hecho "herenciaOLegadoDesdeDiaDeterminado", .negativo "disposicionDelTestadorSobreFrutos"], .afirma, "frutosHastaEseDiaCorrespondenALosHerederosLegales"⟩,
  ⟨Civil.art1019, [.hecho "herederoEntraEnPosesionDeLaHerencia"], .derecho, "legatariosPedirLaEntregaDelLegadoConFrutosEIntereses"⟩
]

end Guatemala
