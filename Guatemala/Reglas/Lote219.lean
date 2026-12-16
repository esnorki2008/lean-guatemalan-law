import Guatemala.Textos.DesarrolloSocial

namespace Guatemala

/- Lote 219: Ley de Desarrollo Social (Decreto 42-2001), artículos restantes con mandatos
   o plazos expresos. Las declaraciones programáticas sin sujeto obligado o sin condición
   verificable no se modelan. -/
def reglasLote219 : List Regla := [
  ⟨DesarrolloSocial.art4, [.hecho "politicaDeDesarrolloSocialYPoblacion"], .obliga, "estadoPromoverLaEquidadDeGeneroYLaPaternidadYMaternidadResponsable"⟩,
  ⟨DesarrolloSocial.art8, [.hecho "grupoEnSituacionDeVulnerabilidad"], .obliga, "politicaDeDesarrolloSocialPreverAtencionEspecial"⟩,
  ⟨DesarrolloSocial.art14, [.hecho "politicaDeDesarrolloSocialYPoblacion"], .obliga, "incluirMedidasParaOrganizarProtegerYFortalecerALaFamilia"⟩,
  ⟨DesarrolloSocial.art15, [.hecho "personaQueDecideElNumeroYEspaciamientoDeSusHijos"], .derecho, "decidirLibreInformadaYEticamente"⟩,
  ⟨DesarrolloSocial.art20, [.hecho "organismoEjecutivo"], .obliga, "promoverCondicionesParaFuentesDeTrabajoYSalariosJustos"⟩,
  ⟨DesarrolloSocial.art22, [.hecho "estadoPorMedioDeLosMinisteriosCompetentes"], .obliga, "evaluarImpactoSobreElAmbienteYLosVinculosConLaPoblacion"⟩,
  ⟨DesarrolloSocial.art26, [.hecho "ministerioDeSaludConElMinisterioDeEducacion"], .obliga, "disenarCoordinarEjecutarYPromoverElProgramaDeSaludReproductiva"⟩,
  ⟨DesarrolloSocial.art29, [.hecho "ministerioDeEducacionYOtrasEntidadesPublicas"], .obliga, "incluirLaMateriaDePoblacionEnLosNivelesEducativos"⟩,
  ⟨DesarrolloSocial.art32, [.hecho "gruposFamiliaresDelAreaRural"], .afirma, "elEstadoPromueveSuDesarrolloIntegral"⟩,
  ⟨DesarrolloSocial.art35, [.hecho "trabajadorMigranteYSuFamilia"], .derecho, "accesoAServiciosDeSaludEducacionYBasicos"⟩,
  ⟨DesarrolloSocial.art38, [.hecho "vigenciaDeLaLey", .maximo "mesesParaDesarrollarLaEstrategiaDeProteccion" 3], .obliga, "seplanDesarrollarLaEstrategiaDeProteccion"⟩,
  ⟨DesarrolloSocial.art40, [.hecho "programaDeComunicacionSocialEnPoblacionYDesarrollo"], .obliga, "observarLaLeyYLaPoliticaNacionalDeDesarrolloSocial"⟩,
  ⟨DesarrolloSocial.art41, [.hecho "programaOMensajeDeComunicacionSocial"], .prohibe, "perpetuarElMachismoOLaSubordinacionYExplotacionDeLaMujer"⟩,
  ⟨DesarrolloSocial.art44, [.hecho "ministerioDeFinanzasYSeplan", .maximo "diasParaHacerEfectivaLaCoordinacion" 60], .obliga, "coordinarActividadesYCompartirSistemasInformaticos"⟩,
  ⟨DesarrolloSocial.art45, [.hecho "politicaNacionalDeDesarrolloSocialYPoblacion"], .obliga, "seplanDarSeguimientoTecnicoYEvaluacionCuantitativaYCualitativa"⟩,
  ⟨DesarrolloSocial.art49, [.hecho "cambioDeNombreDesaparicionOSustitucionDeUnaInstitucion"], .afirma, "laSustitutaAsumeLosMismosDerechosObligacionesYResponsabilidades"⟩
]

end Guatemala
