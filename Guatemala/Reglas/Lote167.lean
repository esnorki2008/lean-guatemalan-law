import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 167: Código Civil, tutela, patrimonio familiar, Registro Civil y bienes (arts. 302–517
   seleccionados con reglas explícitas). -/
def reglasLote167 : List Regla := [
  ⟨Civil.art302, [.hecho "tutorLegitimoOJudicialEnEjercicio", .hecho "apareceTutorTestamentario"], .afirma, "laTutelaSeTransfiereAlTestamentario"⟩,
  ⟨Civil.art304, [.hecho "protutor"], .afirma, "intervieneEnLaTutelaParaAsegurarSuRectoEjercicio"⟩,
  ⟨Civil.art307, [.hecho "tutorYProtutorSinNombrarNiDiscernir"], .obliga, "juezDictarProvidenciasParaElCuidadoDelMenorYSusBienes"⟩,
  ⟨Civil.art311, [.hecho "tutelaDiscernidaEnPaisExtranjero"], .afirma, "reconocidaEnLaRepublica"⟩,
  ⟨Civil.art318, [.hecho "personaNoPariente", .hecho "existenPersonasLlamadasPorLaLeySinExcusa"], .exime, "aceptarLaTutelaOProtutela"⟩,
  ⟨Civil.art321, [.hecho "inventarioPracticado", .hecho "existenBienes"], .obliga, "tutorYProtutorPromoverLaGarantiaSolidariamente"⟩,
  ⟨Civil.art323, [.hecho "garantiaDeLaTutela"], .afirma, "aseguraBienesMueblesRentaDeTresAnosYUtilidadesDeUnAno"⟩,
  ⟨Civil.art326, [.hecho "garantiaPrendariaDelTutor"], .requiere, "depositoEnInstitucionDeCreditoAutorizada"⟩,
  ⟨Civil.art327, [.hecho "pensionAlimenticiaDelPupilo"], .afirma, "fijadaPorElJuezSegunElInventario"⟩,
  ⟨Civil.art329, [.hecho "alhajasBonosAccionesOValoresDelPupilo"], .obliga, "depositarlosEnEstablecimientoAutorizado"⟩,
  ⟨Civil.art336, [.hecho "tutor"], .prohibe, "contratarConElPupiloODisponerATituloGratuitoDeSusBienes"⟩,
  ⟨Civil.art336, [.hecho "tutor"], .prohibe, "hacerRemisionVoluntariaDeDerechosDelPupilo"⟩,
  ⟨Civil.art342, [.hecho "tutor"], .obliga, "llevarContabilidadComprobadaEnLibrosAutorizados"⟩,
  ⟨Civil.art346, [.hecho "tutorQueSustituyeAOtro"], .obliga, "exigirEntregaDeBienesYRendicionDeCuentas"⟩,
  ⟨Civil.art353, [.hecho "casaPredioOEstablecimientoDeExplotacionFamiliar", .negativo "valorExcedeElMaximoLegal"], .permite, "constituirPatrimonioDeFamilia"⟩,
  ⟨Civil.art360, [.hecho "obligadoAAlimentosDilapidaSusBienes"], .derecho, "acreedoresAlimentistasExigirPatrimonioFamiliar"⟩,
  ⟨Civil.art364, [.hecho "patrimonioFamiliarATerminoFijo", .minimo "anosDeTermino" 10], .requiere, "terminoMinimoDeDiezAnos"⟩,
  ⟨Civil.art365, [.hecho "terminadoElDerechoAlPatrimonioFamiliar"], .afirma, "bienesVuelvenAQuienLoConstituyoOSusHerederos"⟩,
  ⟨Civil.art374, [.hecho "agenteConsularEnElExtranjero"], .obliga, "llevarRegistroDeNacimientosMatrimoniosYDefuncionesDeGuatemaltecos"⟩,
  ⟨Civil.art378, [.hecho "interesadoComparecePorAvisoDeInscripcion"], .obliga, "registradorInscribirEnElMomento"⟩,
  ⟨Civil.art381, [.hecho "errorDePalabraSinAlterarElConcepto", .hecho "partesYRegistradorDeAcuerdo"], .permite, "rectificarEnNuevoAsientoConRazonAlMargen"⟩,
  ⟨Civil.art382, [.hecho "errorQueAfectaElFondoDelActo"], .requiere, "ordenDelJuezConAudienciaDelRegistradorYDelMinisterioPublico"⟩,
  ⟨Civil.art386, [.hecho "omisionDelAvisoParaInscribir", .intervalo "quetzalesDeMulta" 2 10], .afirma, "multaGraduadaPorElRegistrador"⟩,
  ⟨Civil.art387, [.hecho "multaPorIncumplimientoDeLaLeyDelRegistro"], .afirma, "laPercibenLasMunicipalidades"⟩,
  ⟨Civil.art393, [.hecho "duenoOAdministradorDeFincaRustica"], .obliga, "darPorteDeLosNacimientos"⟩,
  ⟨Civil.art403, [.hecho "recienNacidoConHermanoDelMismoNombre"], .obliga, "hacerConstarLaCircunstanciaEnLaPartida"⟩,
  ⟨Civil.art406, [.hecho "defuncionEnCasaOEstablecimiento", .maximo "horasParaDarAviso" 24], .obliga, "darAvisoAlRegistroCivil"⟩,
  ⟨Civil.art416, [.hecho "muerteABordoDeBuqueEnAguasDeLaRepublica"], .obliga, "capitanPonerloEnConocimientoDeLaAutoridadDelPrimerPuerto"⟩,
  ⟨Civil.art422, [.hecho "certificacionDelActaDeMatrimonio"], .obliga, "registradorInscribirInmediatamente"⟩,
  ⟨Civil.art430, [.hecho "tutorProtutorOGuardador"], .obliga, "presentarAlRegistroCivilElDocumentoDeSuCargo"⟩,
  ⟨Civil.art436, [.hecho "certificacionDelActaDeUnionDeHecho"], .afirma, "seInscribeEnElRegistroCivil"⟩,
  ⟨Civil.art445, [.hecho "sueloSubsueloOArbolesUnidosALaTierra"], .afirma, "bienInmueble"⟩,
  ⟨Civil.art451, [.hecho "bienTrasladableSinMenoscabo"], .afirma, "bienMueble"⟩,
  ⟨Civil.art453, [.hecho "materialesDeEdificioDestruidoOReunidosParaConstruir", .negativo "empleadosEnLaConstruccion"], .afirma, "bienesMuebles"⟩,
  ⟨Civil.art456, [.hecho "bienes"], .afirma, "delDominioDelPoderPublicoODePropiedadDeParticulares"⟩,
  ⟨Civil.art458, [.hecho "callesParquesPlazasCaminosYPuentesNoPrivados"], .afirma, "bienesNacionalesDeUsoPublicoComun"⟩,
  ⟨Civil.art462, [.hecho "bienesDelEstadoMunicipiosYEntidadesDescentralizadas"], .afirma, "sujetosALeyesEspecialesYSubsidiariamenteAlCodigoCivil"⟩,
  ⟨Civil.art480, [.hecho "paredMedianeraEntreDosPredios"], .prohibe, "acumularBasuraTierraOEstiercolQueDaneLaSalubridad"⟩,
  ⟨Civil.art495, [.hecho "deudaContraidaPorUnCondominoEnProComunidad"], .afirma, "soloLoObligaAlQueLaContrajoConAccionDeReembolso"⟩,
  ⟨Civil.art497, [.hecho "comuneroQueSacaIndebidamenteDeLaComunidad"], .obliga, "reintegrarloConInteresesLegales"⟩,
  ⟨Civil.art501, [.hecho "divisionConsumadaDeLaCosaComun", .negativo "fraudeOSinConcursoDeLosAcreedores"], .prohibe, "acreedoresImpugnarLaDivision"⟩,
  ⟨Civil.art514, [.hecho "duenoDeEdificioApoyadoEnParedMedianera", .hecho "derribaElEdificio"], .permite, "renunciarOMantenerLaMedianeria"⟩
]

end Guatemala
