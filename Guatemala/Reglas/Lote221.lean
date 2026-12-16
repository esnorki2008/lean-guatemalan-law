import Guatemala.Textos.FondoTierras
import Guatemala.Textos.SeguridadAlimentaria

namespace Guatemala

/- Lote 221: Ley del Fondo de Tierras (Decreto 24-99) y Ley del Sistema Nacional de
   Seguridad Alimentaria y Nutricional (Decreto 32-2005), artículos restantes con plazos
   y mandatos expresos. -/
def reglasLote221 : List Regla := [
  ⟨FondoTierras.art23, [.hecho "beneficiarioDeFontierras"], .derecho, "apoyoEnLaCompraDeTierrasYAsistenciaJuridicaYTecnica"⟩,
  ⟨FondoTierras.art28, [.hecho "capitalizacionDeFideicomisosDeFontierras", .hecho "condicionesMonetariasYFinancierasLoPermiten"], .permite, "estadoEmitirTitulosValoresEnElMercadoInternoOExterior"⟩,
  ⟨FondoTierras.art34, [.hecho "contratacionDeAsistenciaTecnicaPorElFondoDeTierras"], .requiere, "participacionYAprobacionDeLosBeneficiarios"⟩,
  ⟨FondoTierras.art36, [.hecho "creditoDeCompraDeTierras"], .afirma, "plazoDeAmortizacionSegunElTipoDeProyectoYLosIngresosProyectados"⟩,
  ⟨SeguridadAlimentaria.art5, [.hecho "gobiernoDeGuatemala"], .obliga, "consultarALaSociedadCivilSobreSeguridadAlimentariaEnMaizYFrijol"⟩,
  ⟨SeguridadAlimentaria.art9, [.hecho "sistemaNacionalDeSeguridadAlimentariaYNutricional"], .afirma, "integradoPorConasanSesanInstanciaDeConsultaYGrupoDeApoyo"⟩,
  ⟨SeguridadAlimentaria.art22, [.hecho "sesan"], .obliga, "establecerProcedimientosDePlanificacionTecnicaYCoordinacionInterinstitucional"⟩,
  ⟨SeguridadAlimentaria.art27, [.hecho "institucionDeApoyoDeLaSesan"], .requiere, "convenioDeCooperacionOCoordinacionFormalizadoPorSuTitularSuperior"⟩,
  ⟨SeguridadAlimentaria.art40, [.hecho "ministerioDeFinanzasPublicasConDisponibilidadDeRecursos"], .obliga, "incluirAnualmenteLaAsignacionFinancieraDelSinasanEnElPresupuesto"⟩
]

end Guatemala
