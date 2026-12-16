import Guatemala.Textos.DelincuenciaOrganizada

namespace Guatemala

/- Lote 193: Ley contra la Delincuencia Organizada (Decreto 21-2006), artículos restantes con
   reglas explícitas: objeto, operaciones encubiertas, entregas vigiladas, interceptaciones,
   medidas precautorias, colaboración eficaz y reforma al art. 398 del Código Penal. -/
def reglasLote193 : List Regla := [
  ⟨DelincuenciaOrganizada.art1, [.hecho "leyContraLaDelincuenciaOrganizada"], .afirma, "estableceConductasDelictivasMetodosEspecialesDeInvestigacionYMedidasContraLasOrganizacionesCriminales"⟩,
  ⟨DelincuenciaOrganizada.art21, [.hecho "operacionEncubierta"], .requiere, "agentesEncubiertosConControlDelMinisterioPublico"⟩,
  ⟨DelincuenciaOrganizada.art24, [.hecho "ministerioPublicoConoceGrupoDelictivoOrganizado"], .obliga, "ordenarALaPoliciaUnAnalisisDeLaOrganizacionCriminal"⟩,
  ⟨DelincuenciaOrganizada.art35, [.hecho "transporteVigiladoDeRemesasIlicitasOSospechosas"], .afirma, "entregaVigilada"⟩,
  ⟨DelincuenciaOrganizada.art40, [.hecho "autorizacionDeEntregaVigilada"], .requiere, "resolucionFundadaDelFiscalGeneral"⟩,
  ⟨DelincuenciaOrganizada.art56, [.hecho "empresaDeComunicacionesTelefonicasInformaticasOElectronicas"], .obliga, "colaborarConElMinisterioPublicoEnLasInterceptaciones"⟩,
  ⟨DelincuenciaOrganizada.art63, [.hecho "interceptacionQueRevelaHechosDelictivosNoPrevistosEnLaAutorizacion"], .obliga, "fiscalPonerloEnConocimientoInmediatoDelJuezContralorYSolicitarNuevaAutorizacion"⟩,
  ⟨DelincuenciaOrganizada.art64, [.hecho "juezDePrimeraInstanciaPenal"], .obliga, "llevarLibroDeRegistroDeLasSolicitudesDeInterceptacion"⟩,
  ⟨DelincuenciaOrganizada.art64, [.hecho "solicitudDeInterceptacion"], .prohibe, "suministrarInformacionAPersonasDistintasDelFiscalDelCaso"⟩,
  ⟨DelincuenciaOrganizada.art73, [.hecho "persecucionPenalDeMiembroDeGrupoDelictivoOrganizado"], .permite, "arraigoSecuestroYEmbargoInmovilizacionDeCuentasYSuspensionDePatentes"⟩,
  ⟨DelincuenciaOrganizada.art77, [.hecho "reclamanteConLegitimoDerechoSobreLosBienes", .negativo "senaladoComoAutorOPartipe"], .permite, "juezDisponerLaDevolucionDeBienesDeLicitoComercio"⟩,
  ⟨DelincuenciaOrganizada.art82, [.hecho "personaJuridicaUsadaParaCometerUnHechoIlicitoDeLaLey", .hecho "autorizacionJudicial"], .permite, "suspenderProvisionalmenteInscripcionesPatentesPermisosYLicencias"⟩,
  ⟨DelincuenciaOrganizada.art91, [.hecho "informacionQueEvitaLaContinuidadDeDelitos"], .afirma, "colaboracionEficaz"⟩,
  ⟨DelincuenciaOrganizada.art91, [.hecho "informacionQueIdentificaACabecillasOIntegrantesDeLaOrganizacion"], .afirma, "colaboracionEficaz"⟩,
  ⟨DelincuenciaOrganizada.art97, [.hecho "informacionProporcionadaPorElColaborador"], .obliga, "fiscalDisponerActosDeInvestigacionParaCorroborarla"⟩,
  ⟨DelincuenciaOrganizada.art97, [.hecho "corroboracionDeLaInformacionDelColaborador"], .obliga, "fiscalGarantizarLaSeguridadPersonalDelColaborador"⟩,
  ⟨DelincuenciaOrganizada.art108, [.hecho "recursoDeApelacionDeLaLeyDeDelincuenciaOrganizada"], .afirma, "seAplicanLasNormasDelCodigoProcesalPenalSobreApelacion"⟩,
  ⟨DelincuenciaOrganizada.art110, [.hecho "organizarConstituirODirigirAgrupacionesDeGenteArmadaQueNoSeanLasDelEstado", .intervalo "anosDePrision" 6 8], .afirma, "agrupacionesIlegalesDeGenteArmada"⟩
]

end Guatemala
