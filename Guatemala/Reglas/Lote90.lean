import Guatemala.Textos.Adopciones

namespace Guatemala

/- Lote 90: Ley de Adopciones (Decreto 77-2007): tipos de adopción, adoptantes y adoptados, Autoridad
   Central (Consejo Nacional de Adopciones), procedimiento administrativo y homologación judicial.
   Plazos en la unidad de la clave; diferencias de edad en años. -/
def reglasLote90 : List Regla := [
  ⟨Adopciones.art3, [.hecho "estadoDeGuatemala"], .obliga, "protegerYTutelarANinosEnProcesoDeAdopcionContraSustraccionVentaYTrafico"⟩,
  ⟨Adopciones.art6, [.hecho "situacionDePobrezaOExtremaPobrezaDeLosPadres"], .niega, "motivoSuficienteParaDarEnAdopcionAUnNino"⟩,
  ⟨Adopciones.art7, [.hecho "personaAdoptada"], .afirma, "noPierdeLaNacionalidadGuatemaltecaNiSusDerechos"⟩,
  ⟨Adopciones.art8, [.hecho "actuacionesDelProcedimientoDeAdopcion"], .afirma, "gozanDeDiscrecionYReserva"⟩,
  ⟨Adopciones.art9, [.hecho "adopcionNacional"], .afirma, "derechoPreferente"⟩,
  ⟨Adopciones.art9, [.hecho "adopcionInternacional", .negativo "agotadaLaPosibilidadDeAdopcionNacional"], .prohibe, "proceder"⟩,
  ⟨Adopciones.art10, [.hecho "obtencionDeBeneficiosIndebidosEnElProcesoDeAdopcion"], .prohibe, "obtenerlos"⟩,
  ⟨Adopciones.art12, [.hecho "ninoNinaOAdolescenteHuerfanoODesamparado"], .afirma, "puedeSerAdoptado"⟩,
  ⟨Adopciones.art12, [.hecho "padresBiologicosQueHanPerdidoLaPatriaPotestadEnSentenciaFirme"], .afirma, "elHijoPuedeSerAdoptado"⟩,
  ⟨Adopciones.art13, [.hecho "hombreYMujerEnMatrimonioOUnionDeHechoDeclarada", .hecho "ambosConformesEnConsiderarloComoHijo"], .permite, "adoptar"⟩,
  ⟨Adopciones.art13, [.hecho "personaSoltera", .hecho "loExigeElInteresSuperiorDelNino"], .permite, "adoptar"⟩,
  ⟨Adopciones.art13, [.hecho "adoptanteQueEsTutorDelAdoptado", .negativo "cuentasDeLaTutelaAprobadas"], .prohibe, "adoptar"⟩,
  ⟨Adopciones.art14, [.hecho "adoptante", .minimo "diferenciaDeEdadConElAdoptadoEnAnios" 20], .requiere, "diferenciaDeEdadNoMenorDeVeinteAnios"⟩,
  ⟨Adopciones.art15, [.hecho "adopcionDeMayorDeEdad"], .exime, "certificadoDeIdoneidad"⟩,
  ⟨Adopciones.art15, [.hecho "adopcionDelHijoDeUnConyugeODeLaFamiliaQueLoHaAlbergado"], .exime, "certificadoDeIdoneidad"⟩,
  ⟨Adopciones.art16, [.hecho "solicitanteConEnfermedadOTrastornoQueRepresenteRiesgoParaElNino"], .prohibe, "adoptar"⟩,
  ⟨Adopciones.art16, [.hecho "solicitanteCondenadoPorDelitosContraLaVidaIntegridadSexualOLibertad"], .prohibe, "adoptar"⟩,
  ⟨Adopciones.art17, [.hecho "consejoNacionalDeAdopciones"], .afirma, "autoridadCentralDeConformidadConElConvenioDeLaHaya"⟩,
  ⟨Adopciones.art19, [.hecho "representanteEnElConsejoDirectivo"], .afirma, "duraCuatroAnios"⟩,
  ⟨Adopciones.art21, [.hecho "directorGeneralDelConsejoNacionalDeAdopciones"], .afirma, "periodoDeTresAniosYUnSoloPeriodo"⟩,
  ⟨Adopciones.art22, [.hecho "consejoNacionalDeAdopciones"], .obliga, "reclutarPosiblesPadresAdoptivosYMantenerListaDeIdoneos"⟩,
  ⟨Adopciones.art26, [.hecho "miembroDelEquipoMultidisciplinario"], .requiere, "guatemaltecoDeOrigenProfesionalColegiadoYExperienciaEnNinezYAdopciones"⟩,
  ⟨Adopciones.art28, [.hecho "personaCondenadaEnJuicioDeCuentasOPorDelitoContraUnNino"], .prohibe, "serMiembroDelEquipoMultidisciplinario"⟩,
  ⟨Adopciones.art30, [.hecho "entidadPrivadaDedicadaAlAbrigoDeNinos"], .requiere, "autorizacionYRegistroDeLaAutoridadCentral"⟩,
  ⟨Adopciones.art32, [.hecho "entidadPrivadaDeCuidadoDeNinos"], .obliga, "asegurarAtencionAlimentacionEducacionYSaludDeLosNinos"⟩,
  ⟨Adopciones.art35, [.hecho "procedimientoDeProteccionConcluido"], .permite, "juezDeNinezDeclararLaAdoptabilidad"⟩,
  ⟨Adopciones.art36, [.hecho "padresBiologicosQueRatificanSuDeseoDeAdopcion"], .obliga, "autoridadCentralPresentarAlNinoAlJuezDeNinezDeInmediato"⟩,
  ⟨Adopciones.art38, [.hecho "padresBiologicosQueDeseanDarEnAdopcion", .minimo "semanasDeNacidoElHijo" 6], .permite, "acudirALaAutoridadCentralParaExpresarSuVoluntad"⟩,
  ⟨Adopciones.art43, [.hecho "adoptabilidadDeclarada", .maximo "diasParaSeleccionarLaFamilia" 10], .obliga, "autoridadCentralSeleccionarLaFamiliaIdonea"⟩,
  ⟨Adopciones.art43, [.hecho "seleccionDeFamilia"], .afirma, "prioridadALaFamiliaNacionalYSubsidiariamenteLaInternacional"⟩,
  ⟨Adopciones.art44, [.hecho "adoptantesNotificadosDeLaAsignacion", .maximo "diasParaAceptarLaAsignacion" 10], .obliga, "presentarPorEscritoLaAceptacionExpresa"⟩,
  ⟨Adopciones.art44, [.hecho "periodoDeConvivenciaYSocializacion", .minimo "diasHabilesDeSocializacion" 5], .requiere, "periodoNoMenorDeCincoDiasHabiles"⟩,
  ⟨Adopciones.art45, [.hecho "periodoDeSocializacionConcluido"], .obliga, "solicitarAlNinoRatificarPorEscritoSuDeseoDeSerAdoptado"⟩,
  ⟨Adopciones.art46, [.hecho "periodoDeSocializacionConcluido", .maximo "diasParaElInformeDeEmpatia" 3], .obliga, "equipoMultidisciplinarioEmitirElInformeDeEmpatia"⟩,
  ⟨Adopciones.art47, [.hecho "adopcionInternacional"], .requiere, "acuerdoEscritoDeLasAutoridadesCentralesDeAmbosEstados"⟩,
  ⟨Adopciones.art48, [.hecho "procesoAdministrativoConcluido", .maximo "diasParaDictaminarLaProcedencia" 5], .obliga, "autoridadCentralDictaminarLaProcedenciaDeLaAdopcion"⟩,
  ⟨Adopciones.art49, [.hecho "procedimientoAdministrativoConformeALaLeyYAlConvenioDeLaHaya", .maximo "diasHabilesParaHomologar" 3], .obliga, "juezDeFamiliaHomologarYDeclararConLugarLaAdopcion"⟩,
  ⟨Adopciones.art50, [.hecho "requisitoLegalNoRespetado"], .prohibe, "juezDeclararConLugarLaAdopcion"⟩,
  ⟨Adopciones.art50, [.hecho "adoptadoConBienes"], .obliga, "faccionarActaDeInventarioDeLosBienes"⟩,
  ⟨Adopciones.art51, [.hecho "resolucionQuePoneFinAlProcedimientoJudicial", .maximo "diasParaApelar" 3], .permite, "apelarLaResolucion"⟩,
  ⟨Adopciones.art52, [.hecho "salaDeFamiliaConExpedienteRecibido", .maximo "diasParaSenalarAudiencia" 5], .obliga, "senalarAudienciaDeLaApelacion"⟩,
  ⟨Adopciones.art52, [.hecho "audienciaDeApelacionEvacuada", .maximo "diasParaResolverElRecurso" 3], .obliga, "juezResolverEnDefinitivaElRecurso"⟩,
  ⟨Adopciones.art53, [.hecho "certificacionDeLaResolucionJudicialDeAdopcion"], .obliga, "presentarseAlRegistroJuntoConElDictamenDeLaAutoridadCentral"⟩,
  ⟨Adopciones.art55, [.hecho "adopcionInternacionalFirme", .maximo "diasParaEmitirElCertificado" 8], .obliga, "autoridadCentralEmitirElCertificadoDelConvenioDeLaHaya"⟩,
  ⟨Adopciones.art66, [.hecho "hijosBiologicosOAdoptivos"], .afirma, "heredanASusPadresPorPartesIgualesSinConservarDerechosSucesoriosConLaAntiguaFamilia"⟩
]

end Guatemala
