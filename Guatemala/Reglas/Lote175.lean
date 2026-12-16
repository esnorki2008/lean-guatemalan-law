import Guatemala.Textos.Salud

namespace Guatemala

/- Lote 175: Código de Salud (Decreto 90-97), artículos restantes con reglas explícitas: sector salud,
   Consejo Nacional de Salud, alimentos, establecimientos, hospitales de referencia, infracciones y
   sanciones. -/
def reglasLote175 : List Regla := [
  ⟨Salud.art4, [.hecho "salud"], .afirma, "elEstadoDesarrollaAccionesPorElMinisterioDeSaludConEquidadSolidaridadYSubsidiariedad"⟩,
  ⟨Salud.art11, [.hecho "programasYServiciosDeSalud"], .afirma, "organizacionDesconcentradaYDescentralizada"⟩,
  ⟨Salud.art14, [.hecho "consejoNacionalDeSalud"], .afirma, "unRepresentanteTitularYUnSuplentePorEntidad"⟩,
  ⟨Salud.art16, [.hecho "organizacionDelMinisterioDeSalud"], .afirma, "basadaEnLaLeyDelOrganismoEjecutivo"⟩,
  ⟨Salud.art26, [.hecho "ministerioDeSalud"], .obliga, "formularLasPoliticasDeRecursosHumanosDelSector"⟩,
  ⟨Salud.art29, [.hecho "universidadesYMinisterios"], .obliga, "formarProfesionalesTecnicosYAuxiliaresDeSalud"⟩,
  ⟨Salud.art43, [.hecho "ministerioDeSalud"], .obliga, "promoverAccionesDeSeguridadAlimentariaYNutricional"⟩,
  ⟨Salud.art45, [.hecho "estado"], .obliga, "desarrollarAccionesDeSaludBucal"⟩,
  ⟨Salud.art47, [.hecho "consumoDeSustanciasDanosasParaLaSalud"], .obliga, "promoverProgramasDeInformacionDeRiesgos"⟩,
  ⟨Salud.art57, [.hecho "ministerioDeSalud"], .obliga, "establecerElSistemaDeDiagnosticoDeReferencia"⟩,
  ⟨Salud.art63, [.hecho "ministeriosDeSaludYAgricultura"], .obliga, "coordinarProgramaDeSaludPublicaVeterinaria"⟩,
  ⟨Salud.art76, [.hecho "desastresYCalamidadesPublicas"], .obliga, "ministerioDeSaludParticiparEnPrevencionYMitigacion"⟩,
  ⟨Salud.art81, [.hecho "fuenteNaturalDeAgua", .hecho "dictamenTecnico"], .permite, "declararseDeUtilidadEInteresPublico"⟩,
  ⟨Salud.art109, [.hecho "nuevaUrbanizacionOExtension"], .requiere, "aprobacionPreviaDelMinisterioDeSaludLaComisionDelMedioAmbienteYLaMunicipalidad"⟩,
  ⟨Salud.art112, [.hecho "cementerios"], .afirma, "normasDeConstruccionFuncionamientoYCierreDelMinisterioDeSalud"⟩,
  ⟨Salud.art124, [.hecho "productoIngeridoParaNutrirseOPorHabitoOPlacer"], .afirma, "alimento"⟩,
  ⟨Salud.art130, [.hecho "alimentosProcesadosNacionalesOImportados"], .afirma, "ministerioDeSaludOtorgaLicenciaSanitariaYRegistroSanitarioDeReferencia"⟩,
  ⟨Salud.art134, [.hecho "acuerdoInternacionalSobreAlimentos"], .requiere, "garantizarInocuidadYCalidadDeProductosImportadosYNacionales"⟩,
  ⟨Salud.art139, [.hecho "localPermanenteOTemporalFijoOMovilDeFabricacionOExpendioDeAlimentos"], .afirma, "establecimientoOExpendioDeAlimentos"⟩,
  ⟨Salud.art146, [.hecho "donacionDeAlimentos"], .requiere, "politicasEnElMarcoDeLaSeguridadAlimentaria"⟩,
  ⟨Salud.art154, [.hecho "hospitalNacionalDeTercerNivel"], .obliga, "convertirseEnHospitalNacionalDeReferenciaDeAltaEspecialidad"⟩,
  ⟨Salud.art171, [.hecho "certificacionSanitariaDeProductos"], .obliga, "ministerioDeSaludExtenderElDocumentoEnElMenorTiempoPosible"⟩,
  ⟨Salud.art182, [.hecho "laboratorioDrogueriaFarmaciaODepositoDentalOVentaDeMedicinas"], .afirma, "establecimientoFarmaceutico"⟩,
  ⟨Salud.art186, [.hecho "donacionDeMedicamentos"], .requiere, "politicasNormasYProcedimientosDelMinisterioDeSalud"⟩,
  ⟨Salud.art194, [.hecho "gradoTecnicoIntermedioOAuxiliar", .hecho "formacionEnInstitucionAutorizada"], .requiere, "registroParaEjercer"⟩,
  ⟨Salud.art195, [.hecho "fisioterapistaMasajistaComadronaNaturistaYOtros"], .afirma, "desempenoRegulado PorElMinisterioDeSalud"⟩,
  ⟨Salud.art202, [.hecho "bancoDeSangreOMedicinaTransfusional"], .afirma, "reguladoPorLaLeyRespectiva"⟩,
  ⟨Salud.art204, [.hecho "disposicionDeOrganosYTejidos"], .afirma, "reguladaPorLaLeyRespectiva"⟩,
  ⟨Salud.art210, [.hecho "establecimientoQueManipulaSustanciasRadiactivas"], .obliga, "tomarMedidasDePrecaucionYSeguridad"⟩,
  ⟨Salud.art215, [.hecho "equiposEInsumosMedicos"], .requiere, "garantiaDeCalidadDelFabricanteYAdvertenciaEscritaEnEspanol"⟩,
  ⟨Salud.art218, [.hecho "personaIndividualOJuridicaQueIncurreEnInfraccion"], .afirma, "autorResponsable"⟩,
  ⟨Salud.art218, [.hecho "representanteLegalProfesionalOPersonalQueCooperaEnLaInfraccion"], .afirma, "autorResponsable"⟩,
  ⟨Salud.art221, [.hecho "cumplimientoDeLaSancionOPrescripcion"], .afirma, "seExtingueLaResponsabilidadPorInfracciones"⟩,
  ⟨Salud.art223, [.hecho "infraccionContraLaPromocionDeLaSalud"], .afirma, "multaSegunElArticulo219LiteralB"⟩,
  ⟨Salud.art225, [.hecho "infraccionContraLaPrevencionOProteccionDeLaSalud"], .afirma, "multaSegunElArticulo219LiteralB"⟩,
  ⟨Salud.art227, [.hecho "infraccionContraLaRecuperacionYRehabilitacionDeLaSalud"], .afirma, "multaSegunElArticulo219LiteralB"⟩,
  ⟨Salud.art230, [.hecho "plantaProcesadoraDeAlimentosSinLicenciaSanitaria"], .afirma, "clausuraDelEstablecimientoYMulta"⟩,
  ⟨Salud.art230, [.hecho "establecimientoFarmaceuticoSinAutorizacionDelMinisterio"], .afirma, "clausuraDelEstablecimientoYMulta"⟩,
  ⟨Salud.art231, [.hecho "reincidenciaEnIncumplirNormasSanitariasEnProductoAlimenticioRegistrado"], .afirma, "cancelacionDelRegistroSanitarioYMulta"⟩,
  ⟨Salud.art232, [.hecho "distribuirAlimentosSinRequisitosDeCalidadOSinDescripcionEnEspanol"], .afirma, "comisoDeLosObjetosYMulta"⟩,
  ⟨Salud.art244, [.hecho "reglamentosDelCodigoDeSalud", .maximo "mesesDesdeLaVigencia" 3], .obliga, "organismoEjecutivoEmitirlosOReadecuarlos"⟩,
  ⟨Salud.art245, [.hecho "codigoDeSalud", .intervalo "mesesDespuesDeLaPublicacion" 3 3], .afirma, "entraEnVigenciaTresMesesDespuesDeSuPublicacion"⟩
]

end Guatemala
