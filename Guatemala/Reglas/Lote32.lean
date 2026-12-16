import Guatemala.Textos.ServicioCivico

namespace Guatemala

/- Lote 32: Ley del Servicio Cívico (Decreto 20-2003). Plazos en la unidad del nombre. -/
def reglasLote32 : List Regla := [
  ⟨ServicioCivico.art1, [.hecho "servicioCivico"], .afirma, "noGeneraRelacionLaboral"⟩,
  ⟨ServicioCivico.art1, [.hecho "servicioCivico"], .afirma, "remuneradoPorLaPrestacion"⟩,
  ⟨ServicioCivico.art1, [.hecho "ciudadanoGuatemalteco"], .derecho, "prestarServicioCivico"⟩,
  ⟨ServicioCivico.art1, [.hecho "ciudadanoGuatemalteco"], .obliga, "prestarServicioCivico"⟩,
  ⟨ServicioCivico.art4, [.hecho "servicioCivico"], .afirma, "rectoriaDelMinisterioDeGobernacion"⟩,
  ⟨ServicioCivico.art6, [.hecho "juntaNacionalDelServicioCivico"], .requiere, "sesionOrdinariaCadaMes"⟩,
  ⟨ServicioCivico.art6, [.hecho "juntaNacionalDelServicioCivico", .hecho "convocatoriaDelPresidenteOSolicitudDeTresMiembros"], .permite, "sesionExtraordinaria"⟩,
  ⟨ServicioCivico.art6, [.hecho "miembroSuplenteConTitularPresente"], .afirma, "vozSinVotoNiDietas"⟩,
  ⟨ServicioCivico.art7, [.hecho "juntaNacionalDelServicioCivico"], .afirma, "sedeEnElDepartamentoDeGuatemala"⟩,
  ⟨ServicioCivico.art9, [.hecho "juntaLocalDelServicioCivico"], .afirma, "competenciaEnElAmbitoMunicipal"⟩,
  ⟨ServicioCivico.art11, [.hecho "secretarioEjecutivoDelServicioCivico"], .requiere, "profesionalUniversitarioDeReconocidaHonorabilidad"⟩,
  ⟨ServicioCivico.art13, [.hecho "mesDeNoviembre"], .afirma, "presidenteEnConsejoDeMinistrosDeterminaElNumeroDeCiudadanos"⟩,
  ⟨ServicioCivico.art14, [.hecho "alistamientoParaElServicioCivico"], .afirma, "puedeSerVoluntarioOPorSorteoPublico"⟩,
  ⟨ServicioCivico.art15, [.hecho "ciudadanoInteresadoSinConvocatoriaAbierta"], .permite, "solicitarIncorporacionAnteLaJuntaLocal"⟩,
  ⟨ServicioCivico.art16, [.hecho "convocatoriaAnual"], .afirma, "primerosQuinceDiasDeEnero"⟩,
  ⟨ServicioCivico.art16, [.intervalo "edadDelCiudadano" 18 24], .afirma, "convocadoAlServicioCivico"⟩,
  ⟨ServicioCivico.art17, [.hecho "alistamientoVoluntarioEnLaConvocatoria"], .derecho, "optarLibrementePorServicioMilitarOSocialSinRazonar"⟩,
  ⟨ServicioCivico.art19, [.hecho "transcurridoPlazoDeCincoMesesSinCubrirElNumero"], .afirma, "designacionPorSorteoPublico"⟩,
  ⟨ServicioCivico.art21, [.hecho "alistamientoPorCoaccionAmenazaOEngano"], .afirma, "alistamientoNuloQueNoObliga"⟩,
  ⟨ServicioCivico.art21, [.hecho "alistamientoPorCoaccionAmenazaOEngano"], .afirma, "autorPenalmenteResponsable"⟩,
  ⟨ServicioCivico.art23, [.hecho "enfermedadCronicaOContagiosaIncurable"], .exime, "servicioCivico"⟩,
  ⟨ServicioCivico.art23, [.hecho "incapacidadFisicaOInterdiccion"], .exime, "servicioCivico"⟩,
  ⟨ServicioCivico.art24, [.hecho "principalSostenEconomicoDeLaFamiliaConHorarioIncompatible"], .permite, "excepcionTemporal"⟩,
  ⟨ServicioCivico.art24, [.hecho "enfermedadOImpedimentoFisicoCurable"], .permite, "excepcionTemporal"⟩,
  ⟨ServicioCivico.art24, [.hecho "ministroDeCualquierReligionOCulto"], .permite, "excepcionTemporal"⟩,
  ⟨ServicioCivico.art25, [.hecho "mujerEnEstadoDeGravidez"], .afirma, "terminacionAnticipadaDelServicio"⟩,
  ⟨ServicioCivico.art26, [.hecho "suspensionProvisionalPorRazonJustificada"], .obliga, "terminarElServicioEnSeisMeses"⟩,
  ⟨ServicioCivico.art26, [.hecho "suspensionProvisionalPorRazonJustificada"], .afirma, "tiempoPrestadoSeComputaAFavor"⟩,
  ⟨ServicioCivico.art28, [.hecho "cesaCausaDeExcepcionTemporal"], .obliga, "comunicarALaJuntaLocalEnTreintaDias"⟩,
  ⟨ServicioCivico.art29, [.hecho "ciudadanoQuePrestaServicioCivico"], .derecho, "tratoJustoYRespetuoso"⟩,
  ⟨ServicioCivico.art31, [.hecho "guatemaltecoMayorDeEdad"], .obliga, "inscribirseEnElRegistroDeCiudadanosEnSeisMeses"⟩,
  ⟨ServicioCivico.art33, [.hecho "trabajadorConObligacionesDelServicioCivico"], .derecho, "permisoSinMenoscaboDeSalario"⟩,
  ⟨ServicioCivico.art33, [.hecho "trabajadorConObligacionesDelServicioCivico"], .obliga, "patronoAutorizarElTiempoNecesario"⟩,
  ⟨ServicioCivico.art35, [.hecho "servicioSocial"], .afirma, "actividadAFavorDelPais"⟩,
  ⟨ServicioCivico.art37, [.hecho "servicioSocial"], .afirma, "complementarioDeLaFuncionDelEstado"⟩,
  ⟨ServicioCivico.art40, [.hecho "servicioSocialOrdinario"], .afirma, "setecientasVeintiochoHoras"⟩,
  ⟨ServicioCivico.art40, [.hecho "servicioSocialPermanente"], .afirma, "duracionHastaDieciochoMeses"⟩,
  ⟨ServicioCivico.art42, [.minimo "edadDelCiudadano" 17, .hecho "estudiosDeEducacionMedia"], .permite, "servicioSocialAnticipado"⟩,
  ⟨ServicioCivico.art42, [.maximo "edadDelCiudadano" 16], .niega, "servicioSocialAnticipado"⟩,
  ⟨ServicioCivico.art43, [.hecho "afectadoPorResolucionDeJuntaLocal"], .permite, "pedirRevocatoriaEnCincoDias"⟩,
  ⟨ServicioCivico.art44, [.hecho "recursoContraJuntaLocal"], .obliga, "elevarActuacionesEnCincoDias"⟩,
  ⟨ServicioCivico.art45, [.hecho "resolucionDeLaJuntaNacional"], .permite, "reposicionEnCincoDias"⟩,
  ⟨ServicioCivico.art46, [.hecho "recursoDeRevocatoriaOReposicion"], .requiere, "tramiteSegunLeyDeLoContenciosoAdministrativo"⟩
]

end Guatemala
