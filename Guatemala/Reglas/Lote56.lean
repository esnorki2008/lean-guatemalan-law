import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 56: Código Civil, arts. 1191–1250: registros especiales (prenda, testamentos, propiedad horizontal,
   obras públicas, minas, muebles), organización del Registro de la Propiedad, responsabilidad de los
   registradores y rectificación de errores. Multas del art. 1238 en quetzales. -/
def reglasLote56 : List Regla := [
  ⟨Civil.art1191, [.hecho "cancelacionDePrendaSinInstrumentoPublicoNiSentenciaFirme", .hecho "solicitudEscritaDeAcreedorYDeudor"], .afirma, "bastaLaSolicitudAnteElRegistrador"⟩,
  ⟨Civil.art1192, [.hecho "ventaJudicialDeBienesPignorados"], .obliga, "registradorCancelarLaInscripcionPrendariaYLaAnotacion"⟩,
  ⟨Civil.art1194, [.hecho "muerteDelTestadorDeTestamentoAbierto"], .requiere, "presentarTestimonioConDuplicadoYCertificacionDeDefuncion"⟩,
  ⟨Civil.art1195, [.hecho "propiedadHorizontal"], .requiere, "inscribirComoTantasFincasSeparadasComoUnidadesTenga"⟩,
  ⟨Civil.art1197, [.hecho "inscripcionDelEdificioComoFincaMatriz"], .requiere, "practicarseEnLaFincaDelTerreno"⟩,
  ⟨Civil.art1198, [.hecho "pisoDepartamentoOHabitacionConRequisitosLegales"], .requiere, "inscribirseComoFincaIndependiente"⟩,
  ⟨Civil.art1202, [.hecho "inscripcionIndependienteDePisoODepartamento"], .requiere, "construccionTerminadaConConstanciaMunicipalOProfesional"⟩,
  ⟨Civil.art1202, [.hecho "construccionNoConcluida"], .afirma, "inscripcionProvisional"⟩,
  ⟨Civil.art1203, [.hecho "porcentajeEnElementosComunesDeUnaUnidad"], .afirma, "seTransmiteOGravaConjuntamenteConLaUnidad"⟩,
  ⟨Civil.art1207, [.hecho "buquesNavesAereasCanalesMuellesFerrocarrilesYObrasPublicasSemejantes"], .requiere, "inscripcionEnElRegistroCentralDeLaPropiedad"⟩,
  ⟨Civil.art1208, [.hecho "inscripcionDeObraPublica"], .requiere, "escrituraConstitutivaDeLaConcesionAprobada"⟩,
  ⟨Civil.art1211, [.hecho "estacionesAlmacenesPresasPuentesYAcueductosParteIntegranteDeLaVia"], .exime, "inscripcionSeparada"⟩,
  ⟨Civil.art1212, [.hecho "dominioDelEstadoSobreHidrocarburosCarbonesYSustanciasMinerales"], .afirma, "inalienableEImprescriptible"⟩,
  ⟨Civil.art1214, [.hecho "inscripcionDeBienMuebleIdentificable"], .requiere, "libroEspecial"⟩,
  ⟨Civil.art1215, [.hecho "primeraInscripcionDeBuqueONaveParticular"], .afirma, "esLaDePropiedad"⟩,
  ⟨Civil.art1216, [.hecho "registroDeLaZonaCentral"], .afirma, "controlYVigilanciaGeneralDeLosDemasRegistros"⟩,
  ⟨Civil.art1218, [.hecho "juezDePrimeraInstancia"], .obliga, "visitarElRegistroDeSuJurisdiccion"⟩,
  ⟨Civil.art1220, [.hecho "registro"], .obliga, "llevarLibrosDeEntregaInscripcionesCuadrosEstadisticosEIndices"⟩,
  ⟨Civil.art1222, [.hecho "librosDelRegistro"], .afirma, "publicosYNoSePuedenSacarDeLaOficina"⟩,
  ⟨Civil.art1223, [.hecho "librosDelRegistroLlevadosLegalmente"], .afirma, "hacenFe"⟩,
  ⟨Civil.art1224, [.hecho "librosDestruidosODeterioradosDificilesDeConsultar", .hecho "autorizacionJudicial"], .permite, "reponerlosBajoResponsabilidadDelRegistrador"⟩,
  ⟨Civil.art1225, [.hecho "registro"], .afirma, "aCargoDeRegistradorPropietarioNombradoPorElPresidente"⟩,
  ⟨Civil.art1226, [.hecho "nombramientoDeRegistrador"], .requiere, "guatemaltecoDeOrigenNotarioYAbogadoColegiadoActivo"⟩,
  ⟨Civil.art1227, [.hecho "cargoDeRegistrador"], .afirma, "incompatibleConAbogadoNotarioYCargoPublico"⟩,
  ⟨Civil.art1228, [.hecho "registradorAntesDeEjercer"], .obliga, "garantizarConHipotecaOFianza"⟩,
  ⟨Civil.art1229, [.hecho "garantiaDelRegistrador", .maximo "mesesDesdeElCeseDelRegistrador" 12], .niega, "cancelacionDeLaGarantia"⟩,
  ⟨Civil.art1230, [.hecho "garantiaHipotecariaConSaldoInsolutoAlRematar"], .afirma, "registradorRespondeConSusDemasBienes"⟩,
  ⟨Civil.art1233, [.hecho "cadaRegistro"], .afirma, "tieneRegistradorSustituto"⟩,
  ⟨Civil.art1234, [.hecho "registradorSuConyugeOParientesIntervienenEnDocumentoInscribible"], .afirma, "sustitutoHaceLasVecesDelPropietario"⟩,
  ⟨Civil.art1235, [.hecho "litigioSobreValidezONulidadDeUnaInscripcion", .negativo "responsabilidadPorAbusosODefectoDeFormalidad"], .niega, "registradorEsParte"⟩,
  ⟨Civil.art1236, [.hecho "personaIndebidamenteExoneradaPorCulpaDelRegistrador"], .afirma, "quedaResponsableSolidariamenteConElRegistrador"⟩,
  ⟨Civil.art1237, [.hecho "demandaDeDaniosYPerjuiciosContraRegistrador"], .afirma, "competenteElJuezDePrimeraInstanciaDelRegistro"⟩,
  ⟨Civil.art1238, [.hecho "infraccionDeLaLeyOReglamentosDelRegistroPorElRegistrador", .intervalo "multaEnQuetzales" 5 50], .afirma, "multaAlRegistrador"⟩,
  ⟨Civil.art1239, [.hecho "registradorConDelito"], .afirma, "seImponeAdemasLaPenaDelDelito"⟩,
  ⟨Civil.art1240, [.hecho "registradorCondenadoADaniosYMulta"], .afirma, "sePaganDePreferenciaLosDanios"⟩,
  ⟨Civil.art1241, [.hecho "registrador"], .obliga, "costearLosGastosOrdinariosDeOficina"⟩,
  ⟨Civil.art1242, [.hecho "asientoDelRegistroAntesDeFirmarse"], .obliga, "registradorRevisarloParaSalvarPalabrasTestadasOIntercaladas"⟩,
  ⟨Civil.art1243, [.hecho "asientoYaFirmado"], .prohibe, "corregirErroresConTachasOIntercalaciones"⟩,
  ⟨Civil.art1244, [.hecho "errorMaterialEnElRegistro", .negativo "consentimientoDelInteresado"], .prohibe, "registradorRectificarlo"⟩,
  ⟨Civil.art1245, [.hecho "errorDeConcepto", .negativo "acuerdoUnanimeDeLosInteresados", .negativo "resolucionJudicial"], .prohibe, "rectificarlo"⟩,
  ⟨Civil.art1246, [.hecho "palabraEnLaInscripcionQueAlteraSuVerdaderoSentido"], .afirma, "errorDeConcepto"⟩,
  ⟨Civil.art1248, [.hecho "errorDeConceptoReconocidoPorElRegistradorOElJuez"], .afirma, "seRectificaPorNuevoAsiento"⟩,
  ⟨Civil.art1249, [.hecho "erroresQueAnulenUnaInscripcion"], .requiere, "declaracionJudicialParaRectificar"⟩
]

end Guatemala
