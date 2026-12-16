import Guatemala.Textos.Ninez

namespace Guatemala

/- Lote 97: Ley de Protección Integral de la Niñez y Adolescencia (Decreto 27-2003), arts. 1–90:
   derechos, familia, salud, educación, protección, adolescentes trabajadores y políticas. -/
def reglasLote97 : List Regla := [
  ⟨Ninez.art6, [.hecho "derechoDeLaNinezYAdolescencia"], .afirma, "ordenPublicoIrrenunciableYDeProteccionJuridicaPreferente"⟩,
  ⟨Ninez.art7, [.hecho "hechosDenunciadosInfundadosQueDeSerCiertosSeriaDelitoDeOficio"], .obliga, "autoridadCertificarAlMinisterioPublicoPorDenunciaFalsa"⟩,
  ⟨Ninez.art9, [.hecho "ninoNinaOAdolescente"], .derecho, "vidaYProteccionCuidadoYAsistencia"⟩,
  ⟨Ninez.art10, [.hecho "ninoNinaOAdolescente"], .derecho, "mismosDerechosSinDiscriminacion"⟩,
  ⟨Ninez.art11, [.hecho "ninoNinaOAdolescente"], .derecho, "proteccionContraDescuidoAbandonoViolenciaYTortura"⟩,
  ⟨Ninez.art14, [.hecho "ninoNinaOAdolescente"], .derecho, "identidadNacionalidadNombreYConocerASusPadres"⟩,
  ⟨Ninez.art18, [.hecho "ninoNinaOAdolescente"], .derecho, "serCriadoYEducadoEnElSenoDeSuFamilia"⟩,
  ⟨Ninez.art21, [.hecho "carenciaDeRecursosMaterialesDeLosPadres", .negativo "otroMotivoQueAutoriceLaMedida"], .niega, "motivoParaPerderOSuspenderLaPatriaPotestad"⟩,
  ⟨Ninez.art23, [.hecho "adopcionDeNinoNinaOAdolescente"], .requiere, "determinacionDeAdmisibilidadPorAutoridadCompetente"⟩,
  ⟨Ninez.art27, [.hecho "hospitalOEstablecimientoDeAtencionAEmbarazadas"], .obliga, "identificarAlRecienNacidoConImpresionPlantarYDigital"⟩,
  ⟨Ninez.art28, [.hecho "ninoNinaOAdolescente"], .derecho, "atencionMedicaEnElSistemaDeSaludPublica"⟩,
  ⟨Ninez.art31, [.hecho "autoridadSanitaria"], .obliga, "realizarCampanasDeVacunacionParaNinosYAdolescentes"⟩,
  ⟨Ninez.art33, [.hecho "ninoOninaDeHastaSeisAnios", .maximo "edadEnAnios" 6], .derecho, "atencionIntegralYSaludPreventiva"⟩,
  ⟨Ninez.art35, [.hecho "centroDeAtencionALaSaludPublicoOPrivado"], .obliga, "posibilitarContactoYAlojamientoConjuntoDelRecienNacidoConLaMadre"⟩,
  ⟨Ninez.art36, [.hecho "ninoNinaOAdolescente"], .derecho, "educacionIntegralSegunLasOpcionesEticasReligiosasYCulturalesDeSuFamilia"⟩,
  ⟨Ninez.art38, [.hecho "poblacionMayoritariamenteMayaGarifunaOXinka"], .derecho, "educacionMulticulturalYMultilingue"⟩,
  ⟨Ninez.art39, [.hecho "ninoNinaOAdolescenteDelAreaRural"], .derecho, "accesoALaEducacionAdecuadaASuRealidadGeograficaEtnicaYCultural"⟩,
  ⟨Ninez.art43, [.hecho "centroEducativoPublicoOPrivado"], .obliga, "fomentarLaDisciplinaConRespetoALaIntegridadYDignidadDelEducando"⟩,
  ⟨Ninez.art44, [.hecho "abusoFisicoMentalOSexualContraAlumno"], .obliga, "autoridadesDelEstablecimientoComunicarloALaAutoridadCompetente"⟩,
  ⟨Ninez.art44, [.hecho "faltasInjustificadasReiteradasOEvasionEscolar", .hecho "agotadosLosMediosAdministrativosEscolares"], .obliga, "autoridadesDelEstablecimientoComunicarloALaAutoridadCompetente"⟩,
  ⟨Ninez.art45, [.hecho "ninoNinaOAdolescente"], .derecho, "descansoEsparcimientoJuegoYActividadesDeportivas"⟩,
  ⟨Ninez.art46, [.hecho "ninoNinaOAdolescenteConDiscapacidad"], .derecho, "vidaPlenaYDigna"⟩,
  ⟨Ninez.art48, [.hecho "ninoNinaOAdolescenteConDiscapacidad"], .derecho, "accesoAInformacionComunicacionYAccesosArquitectonicos"⟩,
  ⟨Ninez.art51, [.hecho "ninoNinaOAdolescente"], .derecho, "proteccionContraExplotacionEconomicaYTrabajoPeligrosoOQueImpidaEducarse"⟩,
  ⟨Ninez.art52, [.hecho "ninoNinaOAdolescente"], .derecho, "proteccionContraSustanciasQueProducenDependencia"⟩,
  ⟨Ninez.art55, [.hecho "personalDeInstitucionPublicaOPrivadaOCentroEducativoOServicioDeSalud", .hecho "casoDeMaltratoDetectadoOAtendido"], .obliga, "denunciarloALaAutoridadCompetente"⟩,
  ⟨Ninez.art56, [.hecho "ninoNinaOAdolescente"], .derecho, "proteccionContraExplotacionOAbusoSexual"⟩,
  ⟨Ninez.art58, [.hecho "ninoNinaOAdolescenteRefugiadoRetornadoODesarraigado"], .derecho, "proteccionYAsistenciaHumanitaria"⟩,
  ⟨Ninez.art59, [.hecho "ninoNinaOAdolescente"], .derecho, "proteccionContraInformacionYMaterialPerjudicial"⟩,
  ⟨Ninez.art63, [.hecho "adolescenteTrabajador"], .requiere, "remuneracionEquitativa"⟩,
  ⟨Ninez.art65, [.hecho "adolescenteTrabajadorDelSectorInformal", .minimo "edadEnAnios" 15], .afirma, "mayorDeCatorceAnios"⟩,
  ⟨Ninez.art70, [.hecho "adolescenteAprendizMayorDeCatorceAnios", .minimo "edadEnAnios" 15], .derecho, "derechosLaboralesYDePrevisionSocial"⟩,
  ⟨Ninez.art71, [.hecho "adolescenteConDiscapacidad"], .derecho, "trabajoProtegido"⟩,
  ⟨Ninez.art77, [.hecho "personaEnElMunicipio"], .obliga, "participarEnProgramasEnFavorDeNinosAmenazadosOViolados"⟩,
  ⟨Ninez.art83, [.hecho "formulacionDePoliticasDeProteccionIntegral"], .afirma, "correspondeALaComisionNacionalYALasComisionesMunicipales"⟩,
  ⟨Ninez.art87, [.hecho "decisionDeLaComisionNacionalDeNinezYAdolescencia", .hecho "empate"], .afirma, "quienPresideTieneDobleVoto"⟩,
  ⟨Ninez.art90, [.hecho "defensoriaDeLosDerechosDeLaNinezYAdolescencia"], .afirma, "defensaProteccionYDivulgacionDeLosDerechosDeNinosYAdolescentes"⟩
]

end Guatemala
