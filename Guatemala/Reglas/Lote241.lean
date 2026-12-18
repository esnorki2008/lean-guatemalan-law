import Guatemala.Textos.Penal

namespace Guatemala

/- Lote 241. Intervalos básicos de prisión en meses, por supuesto concreto de
   la copia. No computan la pena individual, multa, concurso, otras sanciones
   ni vigencia. Una escala requiere descartar modificadores no modelados. -/
private def escala (a : Articulo) (cs : List Condicion) (min max : Nat) : List Regla :=
  let x := "mesesPrisionPropuestos"
  let y := "dentroDeEscalaBasicaPrision"
  let base := Condicion.negativo "modificadorDeEscalaNoModelado" :: cs
  [⟨a, .intervalo x min max :: base, .afirma, y⟩,
   ⟨a, .maximo x (min-1) :: base, .niega, y⟩,
   ⟨a, .minimo x (max+1) :: base, .niega, y⟩]

private def escalas : List Regla := List.flatten [
  escala Penal.art225A [.hecho "procuraEmbarazoPorInseminacionArtificialMedicaOQuimica",
    .negativo "consentimientoMujer", .negativo "embarazoResultante", .negativo "lesionesGravisimasOMuerte"] 24 60,
  escala Penal.art225A [.hecho "procuraEmbarazoPorInseminacionArtificialMedicaOQuimica",
    .negativo "consentimientoMujer", .hecho "embarazoResultante", .negativo "lesionesGravisimasOMuerte"] 24 72,
  escala Penal.art225A [.hecho "procuraEmbarazoPorInseminacionArtificialMedicaOQuimica",
    .negativo "consentimientoMujer", .hecho "lesionesGravisimasOMuerte"] 36 120,
  escala Penal.art225B [.hecho "alteraFraudulentamenteCondicionesPactadasDeInseminacionArtificial"] 12 36,
  escala Penal.art225C [.hecho "experimentaParaProvocarEmbarazo", .negativo "tecnicaExperimentadaYAprobada"] 12 36,
  escala Penal.art255Bis [.hecho "hurtoDeCalizDestinadoAlCulto"] 144 144,
  escala Penal.art255Bis [.hecho "roboDeCalizDestinadoAlCulto"] 240 240,
  escala Penal.art274C [.hecho "reproduceProgramaDeComputacion", .negativo "autorizacionDelAutor"] 6 48,
  escala Penal.art274D [.hecho "creaRegistroInformaticoConDatosQuePuedenAfectarIntimidad"] 6 48,
  escala Penal.art274E [.hecho "usaRegistroInformaticoParaOcultarInformacionRequeridaParaActividadComercial"] 12 60,
  escala Penal.art274F [.lectura "texto274FDeCopiaPenal", .hecho "usaRegistrosInformaticosAjenos",
    .negativo "autorizacionParaUsarRegistros"] 6 24,
  escala Penal.art274G [.hecho "distribuyeProgramaDestructivoCapazDePerjudicarEquiposInformaticos"] 6 48,
  escala Penal.art332A [.hecho "hurtoArticulo246", .hecho "objetoDeInteresPaleontologico"] 24 120,
  escala Penal.art332A [.hecho "roboArticulo251", .hecho "objetoDeInteresPaleontologico"] 48 180,
  escala Penal.art332B [.hecho "hurtoArticulo246", .hecho "productoDeExcavacionArqueologica"] 24 120,
  escala Penal.art332B [.hecho "roboArticulo251", .hecho "productoDeExcavacionArqueologica"] 48 180,
  escala Penal.art332C [.hecho "comercializaBienDel332Ao332B", .negativo "autorizacionEstatal"] 72 180,
  escala Penal.art347A [.hecho "contaminaAireConEmanacionesToxicasPerjudicialesParaPersonas",
    .negativo "contaminacionCulposa", .negativo "alteracionAmbientalOClimaticaPermanente"] 12 24,
  escala Penal.art347B [.hecho "directorAutorizaEnExplotacionIndustrialContaminacionPorEmanacionesToxicasPerjudiciales",
    .negativo "contaminacionCulposa", .negativo "enPoblacionOInmediacionesOAfectaPlantacionesOAguasDeServicioPublico",
    .negativo "alteracionAmbientalOClimaticaPermanente"] 24 120,
  escala Penal.art347C [.hecho "funcionarioApruebaInstalacionDeExplotacionIndustrialContaminantePorCulpa"] 6 12,
  escala Penal.art347E [.hecho "cazaAnimales", .negativo "autorizacionEstatal",
    .negativo "areaProtegidaOParqueNacional"] 12 60,
  escala Penal.art358A [.hecho "enganoInduceErrorDeAdministracionTributariaAlDeterminarObligacion",
    .hecho "menoscaboEnRecaudacionResultante"] 12 72,
  escala Penal.art358C [.hecho "agenteDeRetencionEnBeneficioPropio", .negativo "enteroAlFiscoDeImpuestoRetenido",
    .minimo "diasHabilesCompletosDesdeNotificacionDelRequerimientoDeEnterar" 31] 12 48,
  escala Penal.art358D [.hecho "requerimientoTributarioConIntervencionDeJuezCompetente",
    .hecho "posteriorNegativaAProporcionarLibrosNecesariosParaEstablecerBaseImponible"] 12 36,
  escala Penal.art407A [.hecho "impideConViolenciaVotacionDeEleccionNacionalOMunicipal"] 24 96,
  escala Penal.art407B [.hecho "impideMedianteAmenazasQueElectorVote"] 12 60,
  escala Penal.art407C [.hecho "intentaInducirConDadivasAAbstenerseAlElectorAlEjercerSufragio"] 12 60,
  escala Penal.art407D [.hecho "mismaEleccion", .minimo "votosEmitidosPorElMismoVotante" 2] 12 60,
  escala Penal.art407E [.hecho "intentaDescubrirPorMediosIlicitosComoVotoElector"] 6 36
]

def reglasLote241 : List Regla := escalas ++ [
  ⟨Penal.art31, [.hecho "agraviadoConyugeDelOfensor"], .permite, "valorarVinculoComoAtenuanteOAgravanteSegunDelito"⟩,
  ⟨Penal.art57, [.hecho "inhabilitacionEspecial"], .afirma, "puedeComprenderInhabilitacionesDelArticuloAnterior"⟩,
  ⟨Penal.art87, [.hecho "declaracionDeInimputabilidad"], .afirma, "indiceDePeligrosidadEnLaCopia"⟩,
  ⟨Penal.art88, [.hecho "libertadVigilada"], .afirma, "medidaDeSeguridad"⟩,
  ⟨Penal.art274B, [.hecho "borraProgramasQueUtilizanLasComputadoras"], .afirma, "remisionALaPenaDelArticuloAnterior"⟩,
  ⟨Penal.art320, [.hecho "billeteDeBancoDeCursoLegalNacionalOExtranjero"], .afirma, "monedaParaEfectosPenales"⟩,
  ⟨Penal.art332D, [.hecho "delitoDelTituloDeTesorosNacionales", .hecho "entregaVoluntariaDeTodosLosObjetosAlJuezCompetente",
    .negativo "requerimientoDeEntrega"], .afirma, "extincionDeAccionOPena"⟩,
  ⟨Penal.art342A, [.lectura "textoCambiarioDeLaCopia", .hecho "usaFacturaFalsaParaImportaciones"], .afirma, "supuestoDeDelitoCambiario"⟩,
  ⟨Penal.art347E, [.hecho "cazaAnimales", .negativo "autorizacionEstatal", .hecho "areaProtegidaOParqueNacional"], .afirma, "aumentoDeUnTercioPorLugarDeCaza"⟩,
  ⟨Penal.art351, [.hecho "confabulacionConQuebradoParaAumentarCreditosYAnteponerseEnPerjuicioDeOtrosAcreedores"], .afirma, "complicidadEnQuiebraFraudulenta"⟩,
  ⟨Penal.art358B, [.hecho "usaMercaderiaExentaParaFinDistintoDelLegal", .negativo "impuestosAplicablesCubiertos"], .afirma, "remisionASancionesDeDefraudacionTributaria"⟩,
  ⟨Penal.art380, [.hecho "delitoDeArticulosPrecedentesAl380", .negativo "penalidadReciprocaEnPaisDelOfendido"], .afirma, "sancionDelCodigoSinCaracterOficialDelOfendido"⟩,
  ⟨Penal.art458Bis, [.hecho "influyeEnOtraPersonaParaEvitarQueAportePruebasAOrganosCompetentesDeJusticia"], .afirma, "obstaculizacionDeAccionPenal"⟩
]

end Guatemala
