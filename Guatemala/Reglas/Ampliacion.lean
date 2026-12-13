import Guatemala.Catalogo

namespace Guatemala

/- Las condiciones recogen el alcance de las copias incorporadas.
   Se conserva el texto completo incluso si solo se modela una parte de él. -/
private def instituciones : List Regla := [
  ⟨Caza.art7, [.hecho "aplicacionLeyDeCaza"], .afirma, "rectoriaCONAP"⟩,
  ⟨EscuelasNormales.art6, [.hecho "escuelaNormalConEspecialidades"], .afirma, "rectoriaMinisterioEducacion"⟩,
  ⟨EscuelasNormales.art6, [.hecho "institutoNormalConEspecialidades"], .afirma, "rectoriaMinisterioEducacion"⟩,
  ⟨AutoridadPortuaria.art5, [.hecho "sectorPortuarioNacional"], .afirma, "rectoriaMinisterioComunicacionesInfraestructuraVivienda"⟩,
  ⟨ParcelamientosUrbanos.art1, [.hecho "parcelamientoUrbano"], .requiere, "ajusteAPlanosReguladoresMunicipalesVigentes"⟩,
  ⟨ParcelamientosUrbanos.art2, [.hecho "actividadParcelamientoUrbano", .hecho "animoDeLucro"],
    .obliga, "registroEnMunicipalidadCorrespondiente"⟩,
  ⟨SanidadVegetalAnimal.art3, [.hecho "aplicacionLeySanidadVegetalAnimal"], .afirma, "responsabilidadMAGA"⟩,
  ⟨Vacunacion.art4, [.hecho "politicaNacionalDeVacunacion"], .afirma, "rectoriaMSPAS"⟩,
  ⟨OrganismoEjecutivo.art6, [.hecho "organismoEjecutivo"], .afirma, "presidenteAutoridadAdministrativaSuperior"⟩,
  ⟨PescaAcuicultura.art7, [.hecho "conservacionEstatalRecursosHidrobiologicos"],
    .obliga, "aplicarPrecaucionConsiderandoDatosCientificos"⟩,
  ⟨ProcuraduriaGeneral.art3, [.hecho "procuraduriaGeneralNacion"], .afirma, "funcionAsesoriaJuridicaEstatal"⟩,
  ⟨CreditoHipotecario.art1, [.hecho "creditoHipotecarioNacional"], .afirma, "institucionBancariaEstatalAutonoma"⟩,
  ⟨Turismo.art2, [.hecho "entidadPublicaOPrivada", .negativo "esInstitutoGuatemaltecoTurismo"],
    .prohibe, "adoptarDenominacionINGUAT"⟩,
  ⟨AtencionCancer.art2, [.hecho "institucionPublicaPrestadoraServiciosSalud"], .afirma, "ambitoLeyAtencionCancer"⟩,
  ⟨AtencionCancer.art2, [.hecho "organizacionPrivadaOSinFinesDeLucro", .hecho "recibeFondosEstatales",
    .hecho "objetoServiciosSaludPersonasConCancer"], .afirma, "ambitoLeyAtencionCancer"⟩,
  ⟨ReservasTerritoriales.art2, [.hecho "reservaTerritorialEstatal"], .afirma, "controlRegistralPorOCRET"⟩
]

private def limites : List Regla := [
  ⟨Canteras.art11, [.hecho "exploracionSujetaArt11", .intervalo "superficieKm2Enteros" 1 100],
    .afirma, "dentroDeSuperficieExploracion"⟩,
  ⟨Canteras.art11, [.hecho "exploracionSujetaArt11", .maximo "superficieKm2Enteros" 0],
    .niega, "dentroDeSuperficieExploracion"⟩,
  ⟨Canteras.art11, [.hecho "exploracionSujetaArt11", .minimo "superficieKm2Enteros" 101],
    .niega, "dentroDeSuperficieExploracion"⟩,
  ⟨TarjetasCredito.art6, [.hecho "emisorModificaLimiteCredito"], .requiere, "verificacionPreviaCapacidadPago"⟩,
  ⟨TarjetasCredito.art5, [.hecho "emisorModificaLimiteCredito"], .obliga, "comunicarCambioAlTitular"⟩,
  ⟨TarjetasCredito.art5, [.hecho "cambioDeCondicionesPactadas", .negativo "ajusteSolicitadoYAprobado",
    .negativo "medidaExcepcionalPorRiesgo"], .obliga, "notificarAlTitularCon45DiasDeAnticipacion"⟩,
  ⟨TarjetasCredito.art5, [.hecho "ajusteSolicitadoYAprobado"], .permite, "notificarAntesDelPlazoOrdinario"⟩,
  ⟨TarjetasCredito.art5, [.hecho "medidaExcepcionalPorRiesgo"], .obliga, "notificarInmediatamenteAlTitular"⟩,
  ⟨Comercio.art88, [.hecho "constitucionSociedadAnonima"], .requiere, "expresarCapitalAutorizadoEnEscritura"⟩,
  ⟨Penal.art274A, [.hecho "supuestoPenal274A", .hecho "registroOficial"], .afirma, "incrementoDeUnTercioArt274A"⟩,
  ⟨ProcesalPenal.art11Bis, [.hecho "autoOSentenciaPenal"], .requiere, "fundamentacionClaraYPrecisa"⟩,
  ⟨ProcesalPenal.art11Bis, [.hecho "autoOSentenciaPenal", .negativo "fundamentacion"],
    .afirma, "defectoAbsolutoDeForma"⟩
]

/-- Solo se contrasta el techo numérico de los incisos citados. Se excluyen
    el cómputo salarial, la jornada normal de 45 horas y los regímenes especiales. -/
private def topeDiurno (a : Articulo) (horas : Nat) : List Regla :=
  let supuesto := Condicion.lectura "compararTopesDiurnos102gY116PrimerParrafo"
  let x := "dentroDeTopeSemanalDiurno"
  [⟨a, [supuesto, .maximo "horasEfectivasSemanales" horas], .afirma, x⟩,
   ⟨a, [supuesto, .minimo "horasEfectivasSemanales" (horas+1)], .niega, x⟩]

/-- Cada exclusión del artículo 264 Bis es independiente. Un hecho desconocido
    no acredita su ausencia. El supuesto comercial tiene un requisito adicional. -/
def exclusiones264Bis : List String :=
  ["ebriedadOEfectoDeDrogas", "sinLicenciaVigente", "omitioAyudaPudiendoPrestarla",
   "fugaUOcultacionParaEvitarProcesamiento"]

private def transitoPenal : List Regla :=
  let a := ProcesalPenal.art264Bis
  let caso := Condicion.hecho "causanteAccidenteTransito"
  let requisitos := caso :: exclusiones264Bis.map Condicion.negativo
  let objeto := "beneficioArrestoDomiciliario264Bis"
  (exclusiones264Bis.map fun e => ⟨a, [caso, .hecho e], .prohibe, objeto⟩) ++
  [⟨a, .negativo "transporteComercial264Bis" :: requisitos, .permite, objeto⟩,
   ⟨a, [caso, .hecho "transporteComercial264Bis"], .requiere, "garantiaCivilSuficienteAnteJuzgado"⟩,
   ⟨a, .hecho "transporteComercial264Bis" :: .hecho "garantiaCivilSuficienteAnteJuzgado" :: requisitos,
     .permite, objeto⟩]

def reglasAmpliacion : List Regla :=
  instituciones ++ limites ++ transitoPenal ++
  topeDiurno Constitucion.art102 44 ++ topeDiurno Trabajo.art116 48

end Guatemala
