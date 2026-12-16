import Guatemala.Textos.FondoTierras

namespace Guatemala

/- Lote 153: Ley del Fondo de Tierras (Decreto 24-99), arts. 1–58 seleccionados: naturaleza, Consejo
   Directivo, beneficiarios, financiamiento, subsidios, exenciones y regularización. -/
def reglasLote153 : List Regla := [
  ⟨FondoTierras.art1, [.hecho "fondoDeTierras"], .afirma, "entidadDescentralizadaDelEstadoConCompetenciaEnTodoElTerritorio"⟩,
  ⟨FondoTierras.art2, [.hecho "fontierras"], .afirma, "institucionPublicaParticipativaYDeServicioParaFacilitarElAccesoALaTierra"⟩,
  ⟨FondoTierras.art6, [.hecho "casoNoPrevistoEnLaLey"], .afirma, "seResuelveConElOrdenamientoJuridicoVigente"⟩,
  ⟨FondoTierras.art9, [.hecho "organosSuperioresDeFontierras"], .afirma, "consejoDirectivoGerenciaGeneralYSubgerencias"⟩,
  ⟨FondoTierras.art10, [.hecho "consejoDirectivoDeFontierras"], .afirma, "loPresideElMinistroDeAgriculturaOSuSuplente"⟩,
  ⟨FondoTierras.art11, [.hecho "resolucionDelConsejoDirectivo", .minimo "votosFavorables" 5], .afirma, "resolucionValida"⟩,
  ⟨FondoTierras.art13, [.hecho "gerenteGeneral"], .afirma, "ejerceLaRepresentacionLegalDeLaInstitucion"⟩,
  ⟨FondoTierras.art16, [.hecho "asesorDeRepresentanteEnElConsejo", .maximo "asesoresPorSector" 1], .permite, "asistirALasReunionesSinVozNiVoto"⟩,
  ⟨FondoTierras.art17, [.hecho "miembroDelConsejoDirectivo"], .requiere, "guatemaltecoCiudadanoEnEjercicioYMayorDeEdad"⟩,
  ⟨FondoTierras.art18, [.hecho "personalDeFontierras"], .afirma, "seRigePorLeyesLaboralesYReglamentoInternoDeTrabajo"⟩,
  ⟨FondoTierras.art20, [.hecho "campesinoGuatemaltecoIndividualOOrganizado"], .afirma, "beneficiarioDeFontierras"⟩,
  ⟨FondoTierras.art22, [.hecho "beneficiariosOrganizados"], .derecho, "asesoriaJuridicaParaConstituirSuPersonalidadJuridica"⟩,
  ⟨FondoTierras.art24, [.hecho "creditoParaCompraDeTierras"], .requiere, "garantiaHipotecariaOReservaDeDominio"⟩,
  ⟨FondoTierras.art25, [.hecho "recursosDeProyectosDelFondo"], .prohibe, "emplearseParaFinesNoIndicadosEnLaLey"⟩,
  ⟨FondoTierras.art29, [.hecho "operacionesDeFontierras"], .afirma, "fiscalizadasPorLaContraloriaGeneralDeCuentas"⟩,
  ⟨FondoTierras.art29, [.hecho "fontierras"], .obliga, "contratarAnualmenteAuditoriaExternaDeGestion"⟩,
  ⟨FondoTierras.art33, [.hecho "subsidioDirectoYACapital", .minimo "salariosMinimosMensualesAgricolas" 26], .requiere, "sumaMinimaDelSubsidio"⟩,
  ⟨FondoTierras.art35, [.hecho "creditoParaCompraDeTierras", .maximo "anosDePeriodoDeGraciaACapital" 4], .permite, "periodoDeGraciaACapital"⟩,
  ⟨FondoTierras.art35, [.hecho "finDelPeriodoDeGracia"], .obliga, "beneficiarioPagarInteresesYCapitalAlMenosTrimestralmente"⟩,
  ⟨FondoTierras.art37, [.hecho "fondoDeTierras"], .obliga, "gestionarProyectosDeViviendaBasicaParaBeneficiarios"⟩,
  ⟨FondoTierras.art38, [.hecho "compraventaFinanciadaConRecursosDelFondo"], .exime, "impuestosYGastosRegistrales"⟩,
  ⟨FondoTierras.art38, [.hecho "beneficiarioDeProyectoDeFontierras", .maximo "anosDespuesDelContrato" 10], .exime, "impuestoUnicoSobreInmuebles"⟩
]

end Guatemala
