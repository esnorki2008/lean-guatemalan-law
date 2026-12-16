import Guatemala.Textos.Salud

namespace Guatemala

/- Lote 95: Código de Salud (Decreto 90-97), arts. 92–175: excretas y aguas residuales, desechos,
   construcciones, cementerios, alimentos, establecimientos de salud y medicamentos. -/
def reglasLote95 : List Regla := [
  ⟨Salud.art92, [.hecho "municipalidadOEstablecimientoPublicoOPrivado"], .obliga, "dotarOPromoverSistemasDeEliminacionSanitariaDeExcretasYAguasResiduales"⟩,
  ⟨Salud.art96, [.hecho "municipalidadOUsuarioDeCuencaAfectada"], .obliga, "construirObrasDeTratamientoDeAguasNegrasYServidas"⟩,
  ⟨Salud.art98, [.hecho "licenciaDeConstruccionDeObrasDeExcretasOAguasResiduales"], .requiere, "dictamenFavorableDelMinisterioDeSalud"⟩,
  ⟨Salud.art100, [.hecho "sistemaPrivadoDeDisposicionDeExcretas"], .requiere, "disenoYConstruccionSegunElMinisterioDeSalud"⟩,
  ⟨Salud.art104, [.hecho "depositoDeDesechosSolidosQueNoCumpleRequisitos"], .obliga, "trasladarloALugarQueCumplaLosRequisitosSanitarios"⟩,
  ⟨Salud.art106, [.hecho "hospitalPublicoOPrivadoQueGeneraDesechosToxicosOPatogenos"], .obliga, "tratarYDisponerSusDesechosSegunLaNormaSanitaria"⟩,
  ⟨Salud.art107, [.hecho "empresaIndustrialOComercialConResiduosPeligrosos"], .obliga, "contarConSistemasAdecuadosDeAlmacenamientoTransporteYDisposicion"⟩,
  ⟨Salud.art108, [.hecho "desechoSolidoAgricolaOPecuario"], .requiere, "recoleccionTransporteYEliminacionSegunNormasYReglamentos"⟩,
  ⟨Salud.art110, [.hecho "viviendaEdificioOConstruccionDeficienteConRiesgoParaLaVida"], .permite, "municipalidadOrdenarModificacionesOReparaciones"⟩,
  ⟨Salud.art113, [.hecho "cementerio"], .afirma, "construccionYAdministracionACargoDeLasMunicipalidades"⟩,
  ⟨Salud.art115, [.hecho "inhumacionOIncineracion"], .requiere, "constanciaPreviaDeInscripcionDeLaDefuncionYCementerioAutorizado"⟩,
  ⟨Salud.art118, [.hecho "trasladoInternacionalDeCadaveres"], .requiere, "permisoPrevioDeLaAutoridadSanitariaDeLosPaisesInvolucrados"⟩,
  ⟨Salud.art119, [.hecho "ingresoDeCadaverDePersonaFallecidaEnElExtranjero"], .requiere, "cumplirLasNormasInternacionalesDeTrasladoDeCadaveres"⟩,
  ⟨Salud.art120, [.hecho "cadaverOrganoOTejidoParaFinesTerapeuticosEducativosOCientificos"], .permite, "utilizarlosSegunLaLeyEspecifica"⟩,
  ⟨Salud.art122, [.hecho "oficinaFiscalQueExtiendeOReNuevaPatente"], .requiere, "licenciaSanitariaDelMinisterioDeSalud"⟩,
  ⟨Salud.art128, [.hecho "habitante"], .derecho, "consumirAlimentosInocuosYDeCalidadAceptable"⟩,
  ⟨Salud.art132, [.hecho "productoAlimenticioConNombreComercialDestinadoAlComercio"], .requiere, "evaluacionDeInocuidadYCalidadDelMinisterioDeSalud"⟩,
  ⟨Salud.art133, [.hecho "productorODistribuidorDeAlimentos"], .afirma, "responsableDelCumplimientoDeLasNormasSanitarias"⟩,
  ⟨Salud.art135, [.hecho "etiquetaDeAlimento"], .requiere, "contenidoEnEspanolYRequisitosSanitariosDelMinisterio"⟩,
  ⟨Salud.art137, [.hecho "envaseOEmpaqueDeAlimentos", .negativo "compatibleConElAlimento"], .prohibe, "usarElMaterial"⟩,
  ⟨Salud.art138, [.hecho "ausenciaOInsuficienciaDeNormasNacionalesEnAlimentos"], .afirma, "seAplicaSupletoriamenteElCodexAlimentarius"⟩,
  ⟨Salud.art141, [.hecho "modificacionDeEstablecimientoDeAlimentosAutorizado"], .requiere, "solicitudDeAutorizacionPrevia"⟩,
  ⟨Salud.art143, [.hecho "personalDeEstablecimientoDeAlimentos"], .obliga, "observarLasNormasYReglamentosSanitarios"⟩,
  ⟨Salud.art144, [.hecho "propietarioOEncargadoDeEstablecimientoDeAlimentos"], .obliga, "permitirLaEntradaDeLaAutoridadSanitariaIdentificadaACualquierHoraDeFuncionamiento"⟩,
  ⟨Salud.art145, [.hecho "mercadoMunicipalFeriaOVentaCallejera"], .afirma, "sujetoAVigilanciaSanitariaPermanenteDelMinisterioYLaMunicipalidad"⟩,
  ⟨Salud.art148, [.hecho "alimentoDonado"], .requiere, "periodoDeConservacionQuePermitaSuDistribucionYConsumo"⟩,
  ⟨Salud.art149, [.hecho "recepcionYDistribucionDeDonacionDeAlimentos"], .requiere, "autorizacionDelMinisterioDeSaludConComprobacionDeInocuidad"⟩,
  ⟨Salud.art153, [.hecho "ministerioDeSalud"], .obliga, "crearYNormalizarLaRedDeReferenciaYContrarreferencia"⟩,
  ⟨Salud.art157, [.hecho "establecimientoDeAtencionParaLaSaludPublicoOPrivado"], .requiere, "autorizacionYSupervisionDelMinisterioDeSalud"⟩,
  ⟨Salud.art161, [.hecho "estado"], .obliga, "incorporarRegularYFortalecerLosSistemasAlternativosDeSalud"⟩,
  ⟨Salud.art165, [.hecho "ministerioDeSalud"], .obliga, "controlarYVigilarLaAccionDeProductosFarmaceuticosSegunElRiesgo"⟩,
  ⟨Salud.art166, [.hecho "publicidadDeProductoFarmaceuticoOCosmetico"], .requiere, "criteriosEticosEInformacionFidedignaExactaYActualizada"⟩,
  ⟨Salud.art168, [.hecho "productoFarmaceuticoOAfin"], .requiere, "inscripcionConEmpresaYProfesionalResponsable"⟩,
  ⟨Salud.art170, [.hecho "fabricanteOImportadorDeProductoFarmaceutico"], .afirma, "directamenteResponsableDeSuSeguridadYCalidad"⟩,
  ⟨Salud.art172, [.hecho "ministerioDeSalud"], .obliga, "establecerUnProgramaNacionalDeMedicamentos"⟩,
  ⟨Salud.art173, [.hecho "ministerioDeSalud"], .obliga, "normarSuministroPrescripcionPromocionYUsoDeMedicamentos"⟩,
  ⟨Salud.art174, [.hecho "medicamentoEnElMercado"], .permite, "someterloAEvaluacionDeCalidadEficaciaYSeguridad"⟩
]

end Guatemala
