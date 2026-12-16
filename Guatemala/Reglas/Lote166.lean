import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 166: Código Civil (Decreto Ley 106), artículos restantes del Libro I (ausencia, matrimonio,
   filiación, adopción, patria potestad y tutela) con plazos y requisitos explícitos. -/
def reglasLote166 : List Regla := [
  ⟨Civil.art2, [.hecho "hijosNacidosDeUnMismoParto"], .afirma, "igualesEnLosDerechosCivilesQueDependenDeLaEdad"⟩,
  ⟨Civil.art13, [.hecho "personaConCegueraCongenitaOSordomudo", .negativo "puedeExpresarSuVoluntadDeManeraIndubitable"], .afirma, "incapacidadCivil"⟩,
  ⟨Civil.art13, [.hecho "personaConCegueraCongenitaOSordomudo", .hecho "puedeExpresarSuVoluntadDeManeraIndubitable"], .afirma, "capacidadCivil"⟩,
  ⟨Civil.art36, [.hecho "domicilioLegal"], .afirma, "lugarQueLaLeyFijaParaElEjercicioDeDerechosYObligaciones"⟩,
  ⟨Civil.art41, [.hecho "vecindad"], .afirma, "circunscripcionMunicipalDeResidenciaConIgualesDerechosParaExtranjeros"⟩,
  ⟨Civil.art46, [.hecho "ausenteSeApersonaConApoderadoConFacultadesSuficientes"], .afirma, "terminaElCargoDeDefensorJudicial"⟩,
  ⟨Civil.art53, [.hecho "ausenteSeApersona"], .afirma, "terminaElCargoDeGuardador"⟩,
  ⟨Civil.art56, [.hecho "administracionDeBienesDelAusenteConcedidaAParientes"], .requiere, "inventarioYTasacionPrevios"⟩,
  ⟨Civil.art64, [.hecho "desaparecidoEnGuerra", .minimo "anosDesdeElFinDeLaGuerra" 1], .permite, "declararseLaMuertePresunta"⟩,
  ⟨Civil.art64, [.hecho "desaparecidoEnBuqueNaufragoOAccidenteAereo", .minimo "anosDesdeLaDesaparicion" 1], .permite, "declararseLaMuertePresunta"⟩,
  ⟨Civil.art64, [.hecho "desaparecidoPorSiniestroSinCadaverEncontrado"], .permite, "declararseLaMuertePresunta"⟩,
  ⟨Civil.art66, [.hecho "muertePresuntaDeclarada"], .afirma, "heredanLosHerederosALaFechaDeLaMuertePresunta"⟩,
  ⟨Civil.art83, [.hecho "autorizacionConjuntaDeLosPadresImposible"], .afirma, "bastaLaAutorizacionDeUnoDeLosProgenitores"⟩,
  ⟨Civil.art83, [.hecho "ningunoDeLosPadresPuedeAutorizar"], .afirma, "autorizaElJuezDePrimeraInstanciaDelDomicilioDelMenor"⟩,
  ⟨Civil.art93, [.hecho "personasCapacesQueDeseanCasarse"], .obliga, "declararBajoJuramentoAnteElFuncionarioCompetente"⟩,
  ⟨Civil.art98, [.hecho "funcionarioCercioradoDeLaCapacidad", .hecho "contrayentesLoSolicitan"], .afirma, "senalaDiaYHoraParaElMatrimonio"⟩,
  ⟨Civil.art110, [.hecho "marido"], .obliga, "protegerYAsistirALaMujerYSuministrarLoNecesarioParaElHogar"⟩,
  ⟨Civil.art121, [.hecho "capitulacionesMatrimoniales"], .requiere, "designacionDeBienesYDeudasDeCadaConyuge"⟩,
  ⟨Civil.art124, [.hecho "regimenDeComunidadDeGananciales", .hecho "disolucionDelPatrimonioConyugal"], .afirma, "frutosDeBienesPropiosYLoAdquiridoPorTrabajoSeHacenSuyosPorMitad"⟩,
  ⟨Civil.art148, [.hecho "nulidadPorImpotenciaRelativa", .maximo "mesesDesdeElMatrimonio" 6], .permite, "pedirlaCualquieraDeLosContrayentes"⟩,
  ⟨Civil.art148, [.hecho "impotenciaAbsoluta"], .prohibe, "queElConyugeImpotenteDemandeLaNulidad"⟩,
  ⟨Civil.art165, [.hecho "separacionODivorcio", .negativo "alimentacionYEducacionDeLosHijosGarantizadas"], .prohibe, "declararLaSeparacionOElDivorcio"⟩,
  ⟨Civil.art172, [.hecho "efectosDeNulidadSeparacionODivorcio"], .afirma, "regidosPorLasLeyesDelPaisDondeFueronDecretados"⟩,
  ⟨Civil.art194, [.hecho "serieDeGeneracionesDeUnAscendienteComun"], .afirma, "formaLinea"⟩,
  ⟨Civil.art205, [.hecho "hijoPostumoOPadreFallecidoAntesDelPlazo", .maximo "diasParaImpugnarLosHerederos" 60], .permite, "herederosImpugnarLaFiliacion"⟩,
  ⟨Civil.art210, [.hecho "filiacionSinMatrimonioNiUnionDeHechoRegistrada"], .afirma, "conLaMadreSeProbaPorElNacimiento"⟩,
  ⟨Civil.art211, [.hecho "reconocimientoVoluntarioDeHijo"], .permite, "hacerseEnPartidaActaEscrituraTestamentoOConfesionJudicial"⟩,
  ⟨Civil.art213, [.hecho "reconocimientoPorTestamentoNulo"], .afirma, "validoElReconocimiento"⟩,
  ⟨Civil.art223, [.hecho "hijoTratadoComoTalPorPadresOFamiliares", .hecho "proveyoSubsistenciaYEducacion"], .afirma, "posesionNotoriaDeEstado"⟩,
  ⟨Civil.art224, [.hecho "accionDeFiliacion", .negativo "padreOMadreContraQuienSeDirigeEstaVivo"], .prohibe, "entablarla"⟩,
  ⟨Civil.art227, [.hecho "reconocimientoVoluntarioOJudicial"], .afirma, "surteEfectosDesdeElNacimientoDelHijo"⟩,
  ⟨Civil.art227, [.hecho "calidadDeHijo"], .prohibe, "celebrarTransaccionOCompromiso"⟩,
  ⟨Civil.art231, [.hecho "adoptado"], .derecho, "mismosDerechosYObligacionesQueLosHijosRespectoDeSusPadres"⟩,
  ⟨Civil.art233, [.hecho "mayoriaDeEdadDelAdoptado"], .afirma, "terminaLaPatriaPotestadPeroNoLaAdopcion"⟩,
  ⟨Civil.art238, [.hecho "adoptadoMenorAlMorirElAdoptante"], .afirma, "vuelveAlPoderDeSusPadresNaturalesOTutor"⟩,
  ⟨Civil.art244, [.hecho "escrituraDeAdopcion"], .requiere, "comparecenciaDelAdoptanteYDeLosPadresOTutorDelMenor"⟩,
  ⟨Civil.art274, [.hecho "delitoDeUnPadreContraElOtroOContraUnHijo"], .afirma, "pierdeLaPatriaPotestad"⟩,
  ⟨Civil.art277, [.hecho "rehabilitacionPedidaPorHijoMayorDeCatorceAnos", .minimo "anosDeEdadDelHijo" 15, .negativo "causaDePerdidaPorDelitoContraLosHijos"], .permite, "juezRestablecerLaPatriaPotestad"⟩,
  ⟨Civil.art297, [.hecho "tutelaTestamentaria"], .afirma, "seInstituyePorTestamento"⟩,
  ⟨Civil.art299, [.hecho "tutelaLegitimaDeMenores"], .afirma, "ordenAbuelosPaternoMaternoYHermanos"⟩,
  ⟨Civil.art301, [.hecho "tutelaDeMayorDeEdadEnInterdiccion"], .afirma, "ordenConyugePadresHijosYAbuelos"⟩
]

end Guatemala
