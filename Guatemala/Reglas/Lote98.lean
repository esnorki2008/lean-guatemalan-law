import Guatemala.Textos.Ninez

namespace Guatemala

/- Lote 98: Ley PINA (Decreto 27-2003), arts. 91–199: órganos, medidas de protección, proceso de
   protección, y principios y garantías del proceso de adolescentes en conflicto con la ley penal.
   Edades en años; plazos en días. -/
def reglasLote98 : List Regla := [
  ⟨Ninez.art91, [.hecho "defensoriaDeLosDerechosDeLaNinezYAdolescencia"], .afirma, "dependeDirectamenteDelProcuradorDeLosDerechosHumanos"⟩,
  ⟨Ninez.art95, [.hecho "unidadDeProteccionALaAdolescenciaTrabajadora"], .obliga, "coordinarAccionesConLaInspeccionDeTrabajo"⟩,
  ⟨Ninez.art100, [.hecho "aspiranteAJuezOMagistradoDeNinezYAdolescencia"], .requiere, "requisitosConstitucionalesYExperienciaEnDerechosHumanos"⟩,
  ⟨Ninez.art109, [.hecho "derechoDeNinoNinaOAdolescenteAmenazadoOViolado"], .afirma, "procedenLasMedidasDeProteccion"⟩,
  ⟨Ninez.art110, [.hecho "medidaDeProteccion"], .permite, "adoptarseSeparadaOConjuntamenteYSustituirseEnCualquierTiempo"⟩,
  ⟨Ninez.art113, [.hecho "violacionDeDerechosEconomicosSocialesYCulturales"], .permite, "organizacionesDeDerechosHumanosIntervenirComoParte"⟩,
  ⟨Ninez.art114, [.hecho "abrigo"], .afirma, "medidaProvisionalYExcepcionalDeTransicion"⟩,
  ⟨Ninez.art115, [.hecho "maltratoOAbusoSexualPorPadresOResponsables"], .permite, "retirarAlAgresorDelHogarOSepararALaVictimaComoMedidaCautelar"⟩,
  ⟨Ninez.art116, [.hecho "ninoNinaOAdolescenteEnProcesoDeProteccion"], .derecho, "serEscuchadoEnSuIdiomaEnTodasLasEtapas"⟩,
  ⟨Ninez.art120, [.hecho "procesoDeProteccionEnCurso"], .permite, "juezOrdenarALaProcuraduriaDiligenciasDeInvestigacion"⟩,
  ⟨Ninez.art122, [.hecho "continuacionDeLaAudienciaDeProtecciones", .maximo "diasAntesParaPresentarInformeDePruebas" 5], .obliga, "partesYProcuraduriaPresentarInformeDeMediosDePrueba"⟩,
  ⟨Ninez.art124, [.hecho "resolucionFinalDeProteccion", .maximo "mesesEntreInformesDeCumplimiento" 2], .obliga, "juezSolicitarInformesDeCumplimientoDeLasMedidas"⟩,
  ⟨Ninez.art125, [.hecho "medidaDeLaComisionMunicipalDeNinez", .hecho "peticionDeParteInteresada"], .permite, "juezRevisarLaMedida"⟩,
  ⟨Ninez.art132, [.hecho "personaCuyaConductaViolaLaLeyPenal", .intervalo "edadEnAnios" 13 17], .afirma, "adolescenteEnConflictoConLaLeyPenal"⟩,
  ⟨Ninez.art133, [.hecho "personaQueIncurreEnAccionEnConflictoConLaLeyPenal", .intervalo "edadAlMomentoDelHechoEnAnios" 13 17], .afirma, "sujetoDeLaLeyDeAdolescentesEnConflicto"⟩,
  ⟨Ninez.art134, [.hecho "adolescenteEnConflictoQueCumpleMayoriaDeEdadDuranteElProceso"], .afirma, "seguiraSujetoALaLeyDeAdolescentes"⟩,
  ⟨Ninez.art137, [.hecho "edadNoComprobableDePersonaPresumiblementeMenorDeDieciocho"], .afirma, "seConsideraMenorYSujetaALaLey"⟩,
  ⟨Ninez.art141, [.hecho "materiaNoRegulada", .hecho "normaNoContradice"], .afirma, "seAplicaSupletoriamenteLaLegislacionPenalYElCodigoProcesalPenal"⟩,
  ⟨Ninez.art144, [.hecho "aplicacionDeLaLeyDeAdolescentesEnProcesoYEjecucion"], .requiere, "organosEspecializadosEnDerechosHumanos"⟩,
  ⟨Ninez.art145, [.hecho "adolescenteSometidoAProceso", .negativo "hechoViolaLaLeyPenal"], .prohibe, "someterloAProceso"⟩,
  ⟨Ninez.art146, [.hecho "medidaALAdolescente", .negativo "conductaDanaOPoneEnPeligroBienJuridico"], .prohibe, "imponerlaMedida"⟩,
  ⟨Ninez.art147, [.hecho "adolescenteSometidoAProceso", .negativo "participacionComprobada"], .afirma, "seLePresumeInocente"⟩,
  ⟨Ninez.art150, [.hecho "adolescentePerseguidoPorUnHecho"], .prohibe, "perseguirloDeNuevoPorElMismoHecho"⟩,
  ⟨Ninez.art151, [.hecho "dosLeyesAplicablesAlAdolescente"], .afirma, "seAplicaLaMasFavorableASusDerechos"⟩,
  ⟨Ninez.art152, [.hecho "adolescenteSometidoAProceso"], .prohibe, "divulgarSuIdentidad"⟩,
  ⟨Ninez.art154, [.hecho "adolescenteEnInvestigacionOMedida"], .derecho, "asistenciaDeDefensorDesdeElInicioDeLaInvestigacion"⟩,
  ⟨Ninez.art155, [.hecho "adolescenteSometidoAProceso"], .prohibe, "juzgarloEnAusencia"⟩,
  ⟨Ninez.art157, [.hecho "sancionAAdolescente"], .requiere, "racionalidadYProporcionalidadALaTransgresion"⟩,
  ⟨Ninez.art159, [.hecho "adolescenteConSancionPrivativaDeLibertad"], .derecho, "centroExclusivoParaAdolescentes"⟩,
  ⟨Ninez.art162, [.hecho "adolescenteQueNoComparece", .negativo "impedimentoGraveYLegitimo"], .afirma, "declaradoRebelde"⟩,
  ⟨Ninez.art163, [.hecho "padresTutoresOResponsablesDelAdolescente"], .permite, "intervenirComoCoadyuvantesEnLaDefensaOComoTestigosCalificados"⟩,
  ⟨Ninez.art173, [.hecho "edadDelAdolescente"], .requiere, "certificacionDeInscripcionDeNacimientoEnElRegistroCivil"⟩,
  ⟨Ninez.art174, [.hecho "imputadoMayorDeEdadAlMomentoDelHecho"], .obliga, "juezDeAdolescentesDeclararseIncompetenteYRemitir"⟩,
  ⟨Ninez.art177, [.hecho "medioProbatorioDelCodigoProcesalPenal", .negativo "afectaLosFinesYDerechosDeLaLey"], .permite, "admitirloEnElProceso"⟩,
  ⟨Ninez.art178, [.hecho "accionCivilEnProcesoDeAdolescentes"], .permite, "iniciarlaYResolverlaSegunElCodigoProcesalPenal"⟩,
  ⟨Ninez.art181, [.hecho "medidaDeCoercionImpuestaAAdolescente"], .permite, "juezConminarAInstitucionesAHacerlaCumplir"⟩,
  ⟨Ninez.art185, [.hecho "transgresionALaLeyPenal", .negativo "violenciaGraveContraLasPersonas"], .permite, "conciliacion"⟩,
  ⟨Ninez.art187, [.hecho "indiciosDeParticipacionDelAdolescente", .negativo "causalExcluyenteDeResponsabilidad"], .permite, "conciliacion"⟩,
  ⟨Ninez.art189, [.hecho "acuerdoConciliatorioEnAudiencia"], .requiere, "actaFirmadaPorLosComparecientes"⟩,
  ⟨Ninez.art190, [.hecho "actaDeConciliacion"], .requiere, "obligacionesPactadasConReparacionDelDanoYPlazoDeCumplimiento"⟩,
  ⟨Ninez.art193, [.hecho "accionSancionadaConPrisionDeMinimoInferiorATresAnios", .maximo "aniosMinimosDePrisionDelDelito" 2], .permite, "juezExaminarNoContinuarElProceso"⟩,
  ⟨Ninez.art197, [.hecho "faltaODelitoConPrisionQueNoSuperaTresAnios", .maximo "aniosDePrisionMaxima" 3], .afirma, "procedimientoAbreviadoDeFaltas"⟩
]

end Guatemala
