import Guatemala.Textos.Descentralizacion
import Guatemala.Textos.Idiomas
import Guatemala.Textos.DignificacionMujer

namespace Guatemala

/- Lote 199: Ley General de Descentralización (Decreto 14-2002), Ley de Idiomas Nacionales
   (Decreto 19-2003) y Ley de Dignificación y Promoción Integral de la Mujer (Decreto 7-99). -/
def reglasLote199 : List Regla := [
  ⟨Descentralizacion.art2, [.hecho "procesoDeDescentralizacion"], .afirma, "transfiereDelOrganismoEjecutivoALasMunicipalidadesElPoderDeDecisionYLaTitularidadDeLaCompetencia"⟩,
  ⟨Descentralizacion.art3, [.hecho "leyGeneralDeDescentralizacion"], .afirma, "deOrdenPublicoYAplicacionGeneral"⟩,
  ⟨Descentralizacion.art6, [.hecho "procesoDeDescentralizacion", .hecho "acuerdoConLasMunicipalidades"], .afirma, "trasladoGradualYProgresivoDeRecursosTecnicosYFinancieros"⟩,
  ⟨Descentralizacion.art8, [.hecho "ejecucionDeProgramasDescentralizados"], .requiere, "convenioConLasDependenciasCompetentesDelOrganismoEjecutivo"⟩,
  ⟨Descentralizacion.art9, [.hecho "presidenteDeLaRepublica"], .obliga, "designarElOrganoDeGobiernoResponsableDeLaDescentralizacion"⟩,
  ⟨Descentralizacion.art11, [.hecho "dependenciaDelOrganismoEjecutivo"], .obliga, "coordinarSusAccionesConElOrganoResponsableDeLaDescentralizacion"⟩,
  ⟨Descentralizacion.art12, [.hecho "informeAnualDelOrganismoEjecutivoAlCongreso"], .requiere, "informePormenorizadoDelEstadoDeLaDescentralizacion"⟩,
  ⟨Descentralizacion.art15, [.hecho "municipalidadOInstitucionDelEstado"], .obliga, "equilibrioEntreIngresosEgresosYNivelDeEndeudamiento"⟩,
  ⟨Descentralizacion.art16, [.hecho "municipalidad"], .obliga, "adecuarPresupuestoDeInversionALaMetodologiaDelSectorPublico"⟩,
  ⟨Descentralizacion.art19, [.hecho "comunidadOrganizadaConformeALaLey"], .derecho, "auditoriaSocialDeLosProgramasDeDescentralizacion"⟩,
  ⟨Idiomas.art1, [.hecho "idiomaOficialDeGuatemala"], .afirma, "espanol"⟩,
  ⟨Idiomas.art1, [.hecho "idiomasMayasGarifunaYXinka"], .afirma, "reconocidosPromovidosYRespetadosPorElEstado"⟩,
  ⟨Idiomas.art8, [.hecho "idiomaMayaGarifunaOXinkaEnSuComunidadLinguistica"], .permite, "utilizarseSinRestriccionesEnElAmbitoPublicoYPrivado"⟩,
  ⟨Idiomas.art9, [.hecho "leyInstruccionAvisoOResolucionDeCualquierNaturaleza"], .obliga, "traducirseYDivulgarseEnLosIdiomasMayasGarifunaYXinka"⟩,
  ⟨Idiomas.art10, [.hecho "entidadDelEstado"], .obliga, "llevarRegistrosDeLaPertenenciaSociolinguisticaDeLosUsuarios"⟩,
  ⟨Idiomas.art11, [.hecho "actoRegistralConNombresPropiosOLugaresIndigenas"], .requiere, "respetarLasNormasDeEscrituraDelIdiomaIndigena"⟩,
  ⟨Idiomas.art12, [.hecho "usoPeyorativoODiscriminatorioDeIdiomasIndigenas"], .afirma, "sancionableConLaLegislacionContraLaDiscriminacion"⟩,
  ⟨Idiomas.art15, [.hecho "serviciosDeSaludEducacionJusticiaYSeguridad"], .obliga, "atenderAlaPoblacionEnElIdiomaDeSuComunidadLinguistica"⟩,
  ⟨Idiomas.art16, [.hecho "postulanteAPuestoPublicoEnComunidadLinguistica"], .afirma, "debePreferentementeHablarLeerYEscribirElIdiomaDeLaComunidad"⟩,
  ⟨Idiomas.art21, [.hecho "presupuestoGeneralDeIngresosYEgresos"], .obliga, "asignarAnualmenteRecursosParaLosIdiomasMayasGarifunaYXinka"⟩,
  ⟨DignificacionMujer.art4, [.hecho "actoAccionOOmisionPorCondicionDeGeneroQueLesionaALaMujer"], .afirma, "violenciaContraLaMujer"⟩,
  ⟨DignificacionMujer.art10, [.hecho "entidadDeCapacitacionTecnica"], .obliga, "garantizarALasMujeresIgualdadDeAccesoALaFormacionProfesional"⟩,
  ⟨DignificacionMujer.art12, [.hecho "estado"], .obliga, "garantizarElTrabajoEnCondicionesDeIgualdad"⟩,
  ⟨DignificacionMujer.art13, [.hecho "empresaConCapacidadFinanciera"], .afirma, "estadoVelaPorCentrosDeDesarrolloInfantilEnElCentroLaboral"⟩,
  ⟨DignificacionMujer.art14, [.hecho "ninasYNinosTrabajadores"], .obliga, "organosDeTrabajoEstablecerMecanismosEspecialesDeSupervision"⟩,
  ⟨DignificacionMujer.art25, [.hecho "mujer"], .afirma, "capacidadJuridicaIdenticaALaDelHombreParaContratarYAdministrarBienes"⟩,
  ⟨DignificacionMujer.art26, [.hecho "congresoDeLaRepublica"], .obliga, "revisarSistematicamenteLaNormativaParaEliminarContenidosDiscriminatorios"⟩
]

end Guatemala
