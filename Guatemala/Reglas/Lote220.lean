import Guatemala.Textos.ServicioMunicipal

namespace Guatemala

/- Lote 220: Ley del Servicio Municipal (Decreto 1-87), artículos restantes con plazos,
   cifras y mandatos expresos. -/
def reglasLote220 : List Regla := [
  ⟨ServicioMunicipal.art3, [.hecho "puestoMunicipalDeCarrera"], .requiere, "meritosDeCapacidadPreparacionEficienciaYHonradezPorOposicion"⟩,
  ⟨ServicioMunicipal.art12, [.hecho "nombramientoDelDirectorYSubdirectorDeLaOficinaAsesora"], .requiere, "comunAcuerdoDeLasTresJuntasDirectivas"⟩,
  ⟨ServicioMunicipal.art18, [.hecho "puestoAlServicioDeLasMunicipalidades"], .afirma, "categoriaDeConfianzaODeCarrera"⟩,
  ⟨ServicioMunicipal.art21, [.hecho "oficinaAsesoraDeRecursosHumanos"], .obliga, "crearElSistemaDeClasificacionDePuestosYMantenerAlDiaElManual"⟩,
  ⟨ServicioMunicipal.art24, [.hecho "nuevoPuestoOCambioPermanenteDeDeberes"], .obliga, "autoridadNominadoraNotificarAlDirectorDeLaOficinaAsesora"⟩,
  ⟨ServicioMunicipal.art25, [.hecho "clasificacionOReclasificacionDeUnPuesto"], .obliga, "oficinaAsesoraNotificarALaAutoridadNominadoraYALaTesoreriaMunicipal"⟩,
  ⟨ServicioMunicipal.art44, [.hecho "trabajadorMunicipalConUnAnoDeServiciosContinuos", .minimo "diasHabilesDeVacaciones" 20], .derecho, "vacacionesRemuneradas"⟩,
  ⟨ServicioMunicipal.art44, [.hecho "trabajadorMunicipalConCincoAnosDeServiciosContinuos", .minimo "diasHabilesDeVacaciones" 25], .derecho, "vacacionesRemuneradas"⟩,
  ⟨ServicioMunicipal.art44, [.hecho "vacacionesMunicipales", .maximo "partesEnQueSePuedeDividir" 2], .afirma, "divisionPermitidaSoloPorLaboresDeIndoleEspecial"⟩,
  ⟨ServicioMunicipal.art44, [.hecho "ceseDeLaRelacionConVacacionesAdquiridasYNoGozadas", .maximo "anosDeVacacionesCompensables" 2], .derecho, "compensacionEnEfectivo"⟩,
  ⟨ServicioMunicipal.art44, [.hecho "trabajadorMunicipalSinCausalDeDespidoComprobada"], .derecho, "noSerRemovidoDeSuPuesto"⟩,
  ⟨ServicioMunicipal.art52, [.hecho "municipalidad"], .obliga, "elaborarElPlanDeSalariosDelServicioDeCarreraConAsesoriaDeLaOficina"⟩,
  ⟨ServicioMunicipal.art52, [.hecho "empleadosDelServicioDeConfianza"], .permite, "elaborarLibrementeElPlanDeSalariosEInformarALaOficina"⟩,
  ⟨ServicioMunicipal.art54, [.hecho "candidatoQueLlenaLosRequisitosDelSistemaDeEvaluacionYElPlanDeSalarios"], .afirma, "procedeLaPromocionSalarial"⟩,
  ⟨ServicioMunicipal.art56, [.hecho "resultadoDeLaEvaluacionDelDesempeno"], .afirma, "baseParaPromocionesAscensosTrasladosYCapacitacion"⟩,
  ⟨ServicioMunicipal.art66, [.hecho "trabajadorQuePasaDeClasificacionSinPerderLaRelacionLaboral"], .afirma, "conservaLosDerechosAdquiridos"⟩
]

end Guatemala
