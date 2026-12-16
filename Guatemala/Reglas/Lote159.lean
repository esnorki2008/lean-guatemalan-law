import Guatemala.Textos.AnimalesPeligrosos

namespace Guatemala

/- Lote 159: Ley para el Control de Animales Peligrosos (Decreto 22-2003), arts. 1–43 seleccionados:
   licencias, registro, traslados, infracciones, multas y reporte de ataques. -/
def reglasLote159 : List Regla := [
  ⟨AnimalesPeligrosos.art3, [.hecho "leyDeAnimalesPeligrosos"], .afirma, "aplicadaPorElMinisterioDeGobernacionPorLasGobernacionesDepartamentales"⟩,
  ⟨AnimalesPeligrosos.art4, [.hecho "animalSalvajeConTenenciaDomesticaOCompania", .hecho "ponenEnRiesgoVidaSeguridadOBienes"], .afirma, "animalPotencialmentePeligroso"⟩,
  ⟨AnimalesPeligrosos.art8, [.hecho "perroConEpisodiosDeAgresion"], .afirma, "perroPeligrosoAunqueSuRazaNoEsteEnLaLista"⟩,
  ⟨AnimalesPeligrosos.art8, [.hecho "perroAdiestradoParaAtaqueYDefensa"], .afirma, "perroPeligrosoAunqueSuRazaNoEsteEnLaLista"⟩,
  ⟨AnimalesPeligrosos.art9, [.hecho "tenenciaDeAnimalPeligroso"], .requiere, "licenciaDeLaGobernacionDepartamental"⟩,
  ⟨AnimalesPeligrosos.art10, [.hecho "animalAdultoAdquirido"], .obliga, "obtenerLicenciaAlMomentoDeLaAdquisicion"⟩,
  ⟨AnimalesPeligrosos.art10, [.hecho "animalPeligroso", .minimo "mesesDeEdad" 18], .obliga, "obtenerLicencia"⟩,
  ⟨AnimalesPeligrosos.art11, [.hecho "solicitanteDeLicencia"], .requiere, "mayorDeEdadSinIncapacidadParaCuidarAlAnimal"⟩,
  ⟨AnimalesPeligrosos.art11, [.hecho "solicitanteDeLicencia", .negativo "sancionadoPorTenenciaDeAnimalesPeligrosos"], .requiere, "noHaberSidoSancionado"⟩,
  ⟨AnimalesPeligrosos.art11, [.hecho "solicitanteDeLicencia", .minimo "quetzalesDePolizaDeResponsabilidadCivil" 100000], .requiere, "polizaDeSeguroDeResponsabilidadCivil"⟩,
  ⟨AnimalesPeligrosos.art11, [.hecho "solicitanteDeLicencia"], .requiere, "certificadoDeSaludYVacunacionDeMedicoVeterinarioColegiado"⟩,
  ⟨AnimalesPeligrosos.art12, [.hecho "perroAltamentePeligroso", .minimo "mesesDeEdad" 18], .requiere, "pruebasDeSocializacionPorAdiestradorCertificado"⟩,
  ⟨AnimalesPeligrosos.art13, [.hecho "perroQueApruebaLosRequisitos"], .derecho, "licenciaSinMasTramite"⟩,
  ⟨AnimalesPeligrosos.art13, [.hecho "perroQueNoApruebaLosRequisitos"], .afirma, "eutanasiaPorMedicoVeterinarioColegiado"⟩,
  ⟨AnimalesPeligrosos.art14, [.hecho "licenciaDeAnimalPeligroso", .intervalo "anosDeVigencia" 1 1], .afirma, "vigenciaDeUnAnoRenovable"⟩,
  ⟨AnimalesPeligrosos.art15, [.hecho "gobernacionDepartamental"], .obliga, "llevarRegistrosYEmitirLicencias"⟩,
  ⟨AnimalesPeligrosos.art16, [.hecho "primeraLicenciaAutorizada"], .obliga, "implantarMicrochipSubcutaneo"⟩,
  ⟨AnimalesPeligrosos.art17, [.hecho "ventaOInternacionDeAnimalPeligroso"], .requiere, "licenciaDeVendedorYAdquirente"⟩,
  ⟨AnimalesPeligrosos.art19, [.hecho "cambioDeTitularDeAnimalPeligroso"], .requiere, "licenciaVigenteDelVendedorYPreviaDelComprador"⟩,
  ⟨AnimalesPeligrosos.art20, [.hecho "establecimientoQueAlbergaAnimalesPeligrosos"], .requiere, "autorizacionParaFuncionar"⟩,
  ⟨AnimalesPeligrosos.art21, [.hecho "operacionSinRequisitosLegales"], .afirma, "incautacionYDepositoDelAnimal"⟩,
  ⟨AnimalesPeligrosos.art25, [.hecho "titularDeLicencia", .maximo "diasParaInscribirseEnElRegistro" 15], .obliga, "solicitarInscripcionEnElRegistro"⟩,
  ⟨AnimalesPeligrosos.art28, [.hecho "traspasoRoboMuerteOPerdidaDelAnimal", .maximo "diasParaNotificar" 15], .obliga, "comunicarloALaGobernacionDepartamental"⟩,
  ⟨AnimalesPeligrosos.art29, [.hecho "trasladoFueraDeLaCircunscripcionDepartamental", .minimo "mesesDeTraslado" 4, .maximo "diasParaInscribirse" 15], .obliga, "inscribirseEnElRegistroDepartamental"⟩,
  ⟨AnimalesPeligrosos.art30, [.hecho "adiestramientoParaAcrecentarAgresividadEnPeleas"], .prohibe, "adiestrar"⟩,
  ⟨AnimalesPeligrosos.art31, [.hecho "adiestramientoParaGuardaYDefensa"], .requiere, "adiestradorConCertificadoDeCapacitacion"⟩,
  ⟨AnimalesPeligrosos.art32, [.hecho "adiestradorCertificado"], .obliga, "comunicarTrimestralmenteListaDeSolicitantes"⟩,
  ⟨AnimalesPeligrosos.art37, [.hecho "animalAgresivoEnExposicionCanina"], .afirma, "excluidoDeParticipar"⟩,
  ⟨AnimalesPeligrosos.art38, [.hecho "organizarOPromoverPeleasDeCaninos", .intervalo "salariosMinimosMensualesDeMulta" 5 20], .afirma, "infraccionGravisimaConMulta"⟩,
  ⟨AnimalesPeligrosos.art38, [.hecho "tenenciaDeAnimalPeligrosoSinLicencia"], .afirma, "infraccionGravisima"⟩,
  ⟨AnimalesPeligrosos.art38, [.hecho "abandonoDeAnimalPeligroso"], .afirma, "infraccionGravisima"⟩,
  ⟨AnimalesPeligrosos.art39, [.hecho "animalPeligrosoSueltoOSinIdentificarONoInscrito", .intervalo "salariosMinimosMensualesDeMulta" 1 3], .afirma, "infraccionGraveConMulta"⟩,
  ⟨AnimalesPeligrosos.art39, [.hecho "perroPeligrosoEnLugarPublicoSinBozalOCadena", .intervalo "salariosMinimosDiariosDeMulta" 5 15], .afirma, "infraccionGraveConMulta"⟩,
  ⟨AnimalesPeligrosos.art39, [.hecho "tenedorMenorDeDieciseisAnosEnLugarPublico"], .prohibe, "serTenedorDeAnimalPeligroso"⟩,
  ⟨AnimalesPeligrosos.art41, [.hecho "infraccionLeveDeLaLey", .intervalo "salariosMinimosDiariosDeMulta" 3 7], .afirma, "multaPorInfraccionLeve"⟩,
  ⟨AnimalesPeligrosos.art41, [.hecho "animalPeligrosoQueCausaHeridasGravesOMuerte"], .afirma, "eutanasiaInmediataYDenunciaAlMinisterioPublico"⟩,
  ⟨AnimalesPeligrosos.art42, [.hecho "personaQueConoceInfraccion"], .obliga, "presentarLaDenuncia"⟩,
  ⟨AnimalesPeligrosos.art43, [.hecho "ataqueDePerroAUnSerHumano", .maximo "horasParaReportar" 24], .obliga, "centroDeAtencionMedicaReportarALaGobernacion"⟩
]

end Guatemala
