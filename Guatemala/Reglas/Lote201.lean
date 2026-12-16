import Guatemala.Textos.FondoTierras
import Guatemala.Textos.SeguridadAlimentaria

namespace Guatemala

/- Lote 201: Ley del Fondo de Tierras (Decreto 24-99) y Ley del Sistema Nacional de Seguridad
   Alimentaria y Nutricional (Decreto 32-2005), artículos restantes con reglas explícitas. -/
def reglasLote201 : List Regla := [
  ⟨FondoTierras.art19, [.hecho "gerenteSubgerenteOPersonalDeFontierras"], .prohibe, "representarOGestionarAsuntosAgrariosAnteFontierrasEnNombreDeTerceros"⟩,
  ⟨FondoTierras.art19, [.hecho "gerenteSubgerenteOPersonalDeFontierras"], .prohibe, "ejercerPorSuCuentaActividadesProfesionalesTecnicasOEjecutivasSalvoDocencia"⟩,
  ⟨FondoTierras.art21, [.hecho "campesinoQueSeDedicaPermanenteALaboresAgropecuarias", .hecho "sinInmueblesRusticosPorDeclaracionJurada"], .afirma, "elegibleComoBeneficiarioCampesinoSinTierra"⟩,
  ⟨FondoTierras.art21, [.hecho "campesinoQueSeDedicaPermanenteALaboresAgropecuarias", .maximo "hectareasDeTierraPropia" 1], .afirma, "elegibleComoBeneficiarioCampesinoConTierraInsuficiente"⟩,
  ⟨FondoTierras.art26, [.hecho "consejoDirectivoDeFontierras"], .obliga, "presentarAnualmenteLaProgramacionDeRecursosPorMedioDelMinisterioDeFinanzas"⟩,
  ⟨FondoTierras.art26, [.hecho "prorrogaDelPeriodoDeFinanciamientoParaInversion"], .requiere, "decisionDelCongresoAPropuestaDelPresidente"⟩,
  ⟨FondoTierras.art27, [.hecho "fondoDeGarantiaParaCompraDeTierra", .intervalo "millonesDeQuetzales" 300 300], .afirma, "garantiaComplementariaParaEntidadesCrediticiasAprobadas"⟩,
  ⟨FondoTierras.art31, [.hecho "financiamientoConRecursosDeFontierras"], .afirma, "tasaMaximaIgualAlPromedioDeTasasPasivasDeAhorroMasPuntosDeAdministracion"⟩,
  ⟨FondoTierras.art32, [.hecho "familiaBeneficiariaDeFontierras"], .derecho, "subsidioMonetarioDirectoUnicoParaAlimentosYCapitalDeTrabajo"⟩,
  ⟨FondoTierras.art32, [.hecho "familiaBeneficiariaDeFontierras", .maximo "anosDeGestionProductiva" 3], .derecho, "asistenciaTecnicaYJuridicaSinCargo"⟩,
  ⟨SeguridadAlimentaria.art11, [.hecho "consejoNacionalDeSeguridadAlimentariaYNutricional"], .afirma, "integraElGabineteGeneralSocialYDeDesarrolloRuralPorMedioDeSuSecretario"⟩,
  ⟨SeguridadAlimentaria.art41, [.hecho "accionQuePoneEnRiesgoLaSeguridadAlimentaria"], .permite, "ministeriosProponerElementosParaSancionarla"⟩
]

end Guatemala
