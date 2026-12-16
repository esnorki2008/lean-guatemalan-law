import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 203: Código Civil (Decreto Ley 106), Registro Civil, clasificación de los bienes,
   copropiedad, medianería, propiedad horizontal, aguas y ocupación. -/
def reglasLote203 : List Regla := [
  ⟨Civil.art404, [.hecho "modificacionDelEstadoCivilIdentificacionCambioDeNombreOReconocimiento"], .afirma, "seAnotaAlMargenDeLaPartidaDeNacimiento"⟩,
  ⟨Civil.art409, [.hecho "constanciaMedicaDeDefuncion"], .requiere, "nombreDomicilioCausaInmediataYDiaYHoraDeLaMuerte"⟩,
  ⟨Civil.art410, [.hecho "registradorQueDudaDeLaAutenticidadDeLaCertificacion"], .permite, "hacerComparecerAlFacultativoParaQueLaRatifique"⟩,
  ⟨Civil.art411, [.hecho "partidaDeDefuncion"], .requiere, "firmaDeQuienesDieronElAvisoSiSabenFirmarYDelRegistrador"⟩,
  ⟨Civil.art415, [.hecho "encargadoDeCementerio"], .obliga, "llevarLibroMensualDeInhumacionesYEnviarCopiaAlRegistro"⟩,
  ⟨Civil.art415, [.hecho "diferenciasEntreElLibroDeInhumacionesYElRegistro"], .obliga, "registradorDarParteAlJuezParaInvestigarLaCausa"⟩,
  ⟨Civil.art417, [.hecho "muertesEnCampanaOCombate"], .obliga, "quienTengaElMandoPonerloEnConocimientoDeSuJefeParaInscribirlas"⟩,
  ⟨Civil.art423, [.hecho "sentenciaDeNulidadInsubsistenciaSeparacionDivorcioOReconciliacion"], .afirma, "seTranscribeEnElLibroCorrespondienteSinPerjuicioDeLaAnotacionMarginal"⟩,
  ⟨Civil.art428, [.hecho "reconocimientoPorEscrituraPublicaOTestamento"], .afirma, "inscripcionEnElRegistroEnVistaDelTestimonio"⟩,
  ⟨Civil.art431, [.hecho "remocionOSuspensionDeTutorProtutorOGuardador"], .afirma, "seAnotaAlMargenDeLaPartidaDelDiscernimiento"⟩,
  ⟨Civil.art431, [.hecho "remocionOSuspensionDeTutorProtutorOGuardador", .maximo "horasParaAvisarAlRegistrador" 48], .obliga, "juezDarAvisoAlRegistradorQueCorresponda"⟩,
  ⟨Civil.art433, [.hecho "extranjeroQueAdquiereLaNacionalidadGuatemalteca"], .obliga, "inscribirseEnElRegistroConElAcuerdoDeConcesion"⟩,
  ⟨Civil.art435, [.hecho "adopcion"], .requiere, "inscripcionEnLibroEspecialConTestimonioDeLaEscrituraPublica"⟩,
  ⟨Civil.art435, [.hecho "revocacionDeAdopcionORehabilitacionDelAdoptante"], .afirma, "seAnotaAlMargenDeLaPartidaRespectiva"⟩,
  ⟨Civil.art441, [.hecho "inscripcionRealizada", .hecho "solicitudDeCertificacion"], .permite, "registradorOAuxiliarExtenderCertificacionDeLaPartida"⟩,
  ⟨Civil.art463, [.hecho "traspasoDeBienesDeDominioPublicoDeUsoComunAlPatrimonioDelEstadoOMunicipios"], .requiere, "tramitesDeLasLeyesYReglamentosRespectivos"⟩,
  ⟨Civil.art496, [.hecho "comuneroEnUnaTierra"], .permite, "pedirQueSeAcoteUnaParteProporcionalASuCuota"⟩,
  ⟨Civil.art496, [.hecho "comuneroQueObtieneLaParcela"], .afirma, "gastosYFrutosLePertenecenExclusivamente"⟩,
  ⟨Civil.art498, [.hecho "explotacionDeLaCosaComun", .hecho "igualdadDeCondicionesConOferenteExterno"], .derecho, "comuneroDerechoPreferenteAObtenerla"⟩,
  ⟨Civil.art498, [.hecho "variosComunerosPidenArriendoSinAcuerdo"], .afirma, "adjudicacionATodosEnProporcionASusCuotas"⟩,
  ⟨Civil.art500, [.hecho "divisionEntreParticipesEnLaComunidad"], .afirma, "seAplicanLasReglasDeLaParticionDeLaHerencia"⟩,
  ⟨Civil.art500, [.hecho "comuneros"], .obliga, "saneamientoReciprocoEnProporcionALaParteDeCadaUno"⟩,
  ⟨Civil.art507, [.hecho "signosExterioresAFavorDeUnaFinca"], .afirma, "presuncionDePropiedadExclusivaDelDuenoDeEsaFinca"⟩,
  ⟨Civil.art511, [.hecho "inclinacionDelTerrenoObligaAEcharLaTierraDeUnSoloLado"], .afirma, "cesaLaPresuncionDeZanjaPropia"⟩,
  ⟨Civil.art517, [.hecho "duenoDeParedDivisoriaConServidumbreDeLuzOVista"], .afirma, "vecinoSoloAdquiereMedianeriaHastaLaParteInferiorDeLasVentanas"⟩,
  ⟨Civil.art518, [.hecho "deterioroPorMayorAlturaOEspesorDeLaPared"], .obliga, "duenoQueLaAlzoCostearLasObrasDeConservacion"⟩,
  ⟨Civil.art520, [.hecho "paredReconstruidaAExpensasDeUnSoloMedianero"], .afirma, "continuaMedianeraHastaLaAlturaAnterior"⟩,
  ⟨Civil.art525, [.hecho "fincaContiguaAParedConVentanasOHuecos"], .permite, "construirParedContiguaOApoyarseEnLaMedianera"⟩,
  ⟨Civil.art544, [.hecho "obrasOReparacionesQuePerjudicanElEdificioOLimitanElUso"], .permite, "interesadoAcudirAlJuezEjercitandoLasAccionesProcedentes"⟩,
  ⟨Civil.art549, [.hecho "administradorDeLaPropiedadHorizontal"], .afirma, "facultadesGeneralesDelMandatarioYLasEspecialesDelReglamento"⟩,
  ⟨Civil.art550, [.hecho "asuntoDeInteresComunFueraDeLasFacultadesDelAdministrador"], .afirma, "resueltoPorLaMayoriaDeLosPropietarios"⟩,
  ⟨Civil.art585, [.hecho "aguasAlumbradasAbandonadasAlCursoNaturalAprovechadasPorPredioInferior", .minimo "anosDeAprovechamientoIninterrumpido" 5], .afirma, "predioInferiorAdquiereElDerechoDeDisfrutarlas"⟩,
  ⟨Civil.art591, [.hecho "piedrasOConchasEnRiberasSinSenalesDeDominioAnterior"], .permite, "ocupacion"⟩,
  ⟨Civil.art591, [.hecho "cosaAbandonadaVoluntariamentePorSuDueno"], .permite, "ocupacion"⟩
]

end Guatemala
