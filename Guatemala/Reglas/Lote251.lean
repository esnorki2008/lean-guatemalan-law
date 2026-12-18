import Guatemala.Textos.RegistroForestal

namespace Guatemala

/- Lote 251. Registro Nacional Forestal. Cada supuesto presupone el ámbito del reglamento. -/
def reglasLote251 : List Regla := [
  ⟨RegistroForestal.art1, [.hecho "objetoReglamentoRegistroForestal"], .afirma, "regulaFuncionamientoRNF"⟩,
  ⟨RegistroForestal.art2, [.hecho "materiaDeRegistroForestal", .negativo "excepcionAcuerdo198_2014"], .afirma, "ambitoNacionalReglamentoRNF"⟩,
  ⟨RegistroForestal.art3, [.hecho "modificacionORatificacionDeInscripcionRNF"], .afirma, "actualizacionRNF"⟩,
  ⟨RegistroForestal.art4, [.hecho "controlDeProcesosDeInscripcionDeActividadesForestales"], .afirma, "competenciaDelRNF"⟩,
  ⟨RegistroForestal.art5, [.hecho "personaQueRealizaActividadesForestales"], .requiere, "inscripcionDeOficioOAPeticionEnRNF"⟩,
  ⟨RegistroForestal.art6, [.hecho "registradorNacionalForestal"], .afirma, "responsableAdministracionRNF"⟩,
  ⟨RegistroForestal.art7, [.hecho "gestionDelRNF"], .afirma, "gestionDesconcentradaHaciaDireccionesRegionalesINAB"⟩,
  ⟨RegistroForestal.art8, [.hecho "directorRegionalINAB"], .afirma, "ejerceFuncionRegistradorRegionalForestal"⟩,
  ⟨RegistroForestal.art9, [.hecho "ausenciaRegistradorNacionalForestal"], .afirma, "sustitucionPorJefeInmediatoOPersonaNombrada"⟩,
  ⟨RegistroForestal.art11, [.hecho "registradorNacionalForestal"], .obliga, "administrarYMonitorearInformacionSERNAF"⟩,
  ⟨RegistroForestal.art12, [.hecho "registradorRegionalForestal", .hecho "inscripcionProcedente"], .obliga, "promoverYHacerEfectivaInscripcion"⟩,
  ⟨RegistroForestal.art13, [.hecho "bosqueNaturalParaRegistroRNF"], .afirma, "categoriaDeBosquesNaturalesYTierrasDeVocacionForestal"⟩,
  ⟨RegistroForestal.art14, [.hecho "inscripcionRNFAPeticionDeParte"], .requiere, "formularioSegunCategoriaYSubcategoria"⟩,
  ⟨RegistroForestal.art15, [.hecho "bosqueNaturalBajoManejoConPlanAprobadoINAB"], .obliga, "inscribirDeOficioEnRNF"⟩,
  ⟨RegistroForestal.art16, [.hecho "inscripcionCentroAcopioProductosForestales"], .requiere, "pertenecerAEmpresaForestalPreviamenteInscrita"⟩,
  ⟨RegistroForestal.art17, [.hecho "analisisLegalYTecnicoDocumentalDeInscripcionRNF"], .obliga, "directorDeOficinaINABEmitirResolucionDeInscripcion"⟩,
  ⟨RegistroForestal.art18, [.hecho "inscripcionOActualizacionDeSistemaAgroforestalRNF"], .requiere, "consignarGeneroYEspecieEnInformeTecnico"⟩,
  ⟨RegistroForestal.art19, [.hecho "modificacionOActualizacionDeOficioOAPeticionEnRNF"], .requiere, "anotacionEnSERNAF"⟩,
  ⟨RegistroForestal.art20, [.hecho "mantenimientoDeCondicionActivaRNF", .negativo "categoriaBosquesNaturalesYTierrasDeVocacionForestal"], .afirma, "vigenciaMaximaDeCincoAnios"⟩,
  ⟨RegistroForestal.art20, [.hecho "mantenimientoDeCondicionActivaRNF", .hecho "categoriaBosquesNaturalesYTierrasDeVocacionForestal"], .afirma, "vigenciaSegunActualizacionDeMapasTematicos"⟩,
  ⟨RegistroForestal.art21, [.hecho "actualizacionRNF"], .requiere, "formularioSegunCategoriaYSubcategoria"⟩,
  ⟨RegistroForestal.art22, [.hecho "vencimientoDeVigenciaRNF"], .afirma, "inactivacionDeOficioPorRegistradorNacional"⟩,
  ⟨RegistroForestal.art23, [.hecho "informacionDelRNF"], .afirma, "informacionPublicaParaConsulta"⟩,
  ⟨RegistroForestal.art24, [.hecho "plantacionVoluntariaInscritaGarantizaRepoblacionIncumplida"], .obliga, "cambiarDeVoluntariaAObligatoriaEnRNF"⟩,
  ⟨RegistroForestal.art26, [.hecho "inscripcionPlantacionVoluntariaConformeArticulo26RNF"], .requiere, "establecimientoDesdeVigenciaDeLeyForestal101_96"⟩,
  ⟨RegistroForestal.art27, [.hecho "gerenciaINAB"], .permite, "aprobarManualYFormulariosDelRNF"⟩,
  ⟨RegistroForestal.art28, [.hecho "personalINABIncumpleReglamentoRNF"], .afirma, "sancionSegunReglamentoInteriorYDisposicionesAdministrativas"⟩,
  ⟨RegistroForestal.art29, [.hecho "casoNoPrevistoEnReglamentoRNF"], .afirma, "resuelveJuntaDirectivaINAB"⟩,
  ⟨RegistroForestal.art30, [.hecho "inscritoRNFSinPresentarPatenteEnSuOportunidad"], .obliga, "presentarPatenteEnNoventaDiasCalendario"⟩,
  ⟨RegistroForestal.art31, [.hecho "precioDeInscripcionOActualizacionRNF"], .requiere, "propuestaGerencialAprobacionDeJuntaYActualizacionAnual"⟩,
  ⟨RegistroForestal.art32, [.hecho "destinoResolucionINAB_JD02_43_2005"], .afirma, "derogacionExpresa"⟩
]

end Guatemala
