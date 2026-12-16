import Guatemala.Textos.ServicioMunicipal

namespace Guatemala

/- Lote 146: Ley del Servicio Municipal (Decreto 1-87), arts. 1–74 seleccionados: ingreso, período
   de prueba, jornada, disciplina, remoción y financiamiento de la Oficina Asesora. -/
def reglasLote146 : List Regla := [
  ⟨ServicioMunicipal.art1, [.hecho "derechosDeLaLeyDelServicioMunicipal"], .afirma, "garantiasMinimasIrrenunciablesDeLosTrabajadores"⟩,
  ⟨ServicioMunicipal.art5, [.hecho "casoNoPrevistoEnLaLey"], .afirma, "seResuelveConCodigoMunicipalCodigoDeTrabajoYLeyDeServicioCivil"⟩,
  ⟨ServicioMunicipal.art6, [.hecho "actoJuridicoPorAplicacionDeLaLey"], .exime, "impuestoDePapelSelladoYTimbresFiscales"⟩,
  ⟨ServicioMunicipal.art7, [.hecho "trabajadorMunicipal"], .requiere, "serGuatemalteco"⟩,
  ⟨ServicioMunicipal.art7, [.hecho "trabajadorMunicipalExtranjero", .hecho "laborTecnicaSinGuatemaltecoIdoneo", .hecho "aprobacionDelMinisterioDeTrabajo"], .permite, "emplearlo"⟩,
  ⟨ServicioMunicipal.art8, [.hecho "aplicacionDeLaLey"], .afirma, "seCreaLaOficinaAsesoraDeRecursosHumanosDeLasMunicipalidades"⟩,
  ⟨ServicioMunicipal.art10, [.hecho "aspiranteADirectorOSubdirectorDeLaOficinaAsesora", .minimo "edadEnAnos" 31], .requiere, "mayorDeTreintaAnosGuatemaltecoEnPlenoGoceDeDerechosCiviles"⟩,
  ⟨ServicioMunicipal.art17, [.hecho "nombramientoDelSecretarioYTesoreroMunicipal"], .afirma, "correspondeALaCorporacionMunicipal"⟩,
  ⟨ServicioMunicipal.art17, [.hecho "nombramientoDelDemasPersonalMunicipal"], .afirma, "correspondeAlAlcaldeMunicipal"⟩,
  ⟨ServicioMunicipal.art20, [.hecho "puestoDeCarrera"], .afirma, "leAplicanTodasLasDisposicionesDeLaLey"⟩,
  ⟨ServicioMunicipal.art19, [.hecho "puestoDeConfianzaOLibreNombramiento"], .exime, "disposicionesSobreNombramientoYDespido"⟩,
  ⟨ServicioMunicipal.art26, [.hecho "aspiranteAlServicioDeCarrera"], .requiere, "ciudadanoGuatemaltecoEnLibreEjercicioDeDerechosCiviles"⟩,
  ⟨ServicioMunicipal.art27, [.hecho "pruebasDeIngresoYAscenso"], .afirma, "laMunicipalidadLasOrganizaYEjecuta"⟩,
  ⟨ServicioMunicipal.art28, [.hecho "pruebasDeIngreso"], .afirma, "deLibreConcurso"⟩,
  ⟨ServicioMunicipal.art31, [.hecho "candidatoEnExamenes", .minimo "notaPromedioEscalaDe0A100" 65], .afirma, "elegibleParaElRegistro"⟩,
  ⟨ServicioMunicipal.art32, [.hecho "resultadosDeExamenes", .maximo "diasParaNotificarAlCandidato" 10], .obliga, "notificarLasCalificaciones"⟩,
  ⟨ServicioMunicipal.art33, [.hecho "resultadosDeLasPruebasDeIngreso", .maximo "mesesDeVigencia" 6], .afirma, "validosPorSeisMeses"⟩,
  ⟨ServicioMunicipal.art37, [.hecho "emergenciaComprobadaQueImpideLlenarVacantes"], .permite, "nombramientoProvisionalDeCualquierPersonaQueReunaRequisitos"⟩,
  ⟨ServicioMunicipal.art38, [.hecho "servidorNuevoEnServicioDeCarrera", .intervalo "mesesDePeriodoDePrueba" 6 6], .afirma, "periodoDePruebaDeSeisMeses"⟩,
  ⟨ServicioMunicipal.art38, [.hecho "servidorAscendidoEnServicioDeCarrera", .intervalo "mesesDePeriodoDePrueba" 3 3], .afirma, "periodoDePruebaDeTresMeses"⟩,
  ⟨ServicioMunicipal.art39, [.hecho "periodoDePruebaTerminadoSatisfactoriamente"], .obliga, "declararloEmpleadoRegular"⟩,
  ⟨ServicioMunicipal.art40, [.hecho "empleadoEnPeriodoDePrueba"], .permite, "separarloSinResponsabilidadDeLaAutoridadNominadora"⟩,
  ⟨ServicioMunicipal.art41, [.hecho "vacanteEnElServicio"], .afirma, "seCubrePreferentementePorAscensoPorMeritoIndividual"⟩,
  ⟨ServicioMunicipal.art42, [.hecho "permuta"], .requiere, "puestosDeIgualClaseCategoriaYSalarioSimilar"⟩,
  ⟨ServicioMunicipal.art45, [.hecho "trabajadorDeConfianzaOLibreNombramiento"], .niega, "derechoANoSerRemovidoSinCausalDeDespido"⟩,
  ⟨ServicioMunicipal.art48, [.hecho "jornadaOrdinariaDeTrabajoMunicipal", .maximo "horasDiarias" 8], .permite, "jornadaOrdinaria"⟩,
  ⟨ServicioMunicipal.art48, [.hecho "jornadaOrdinariaDeTrabajoMunicipal", .maximo "horasSemanales" 40], .permite, "jornadaOrdinaria"⟩,
  ⟨ServicioMunicipal.art49, [.hecho "trabajadorMunicipalConJornadaSemanalOrdinaria", .minimo "diasDeDescansoRemunerado" 2], .derecho, "descansoSemanal"⟩,
  ⟨ServicioMunicipal.art51, [.hecho "trabajoMunicipal"], .afirma, "igualSalarioPorIgualTrabajoEnIgualdadDeCondiciones"⟩,
  ⟨ServicioMunicipal.art55, [.hecho "autoridadNominadora"], .obliga, "evaluarElDesempenoDeLosTrabajadoresConJusticiaYObjetividad"⟩,
  ⟨ServicioMunicipal.art57, [.hecho "infraccionLeveDeTrabajadorMunicipal"], .afirma, "amonestacionVerbal"⟩,
  ⟨ServicioMunicipal.art57, [.hecho "suspensionSinGoceDeSalario", .maximo "diasEnUnMesCalendario" 8], .permite, "suspenderAlTrabajadorPrevioAudiencia"⟩,
  ⟨ServicioMunicipal.art58, [.hecho "medidaDisciplinaria"], .afirma, "noImplicaPerdidaDeLosDerechosDeLaLey"⟩,
  ⟨ServicioMunicipal.art60, [.hecho "trabajadorDeCarreraConCausalDeDespidoComprobada"], .permite, "removerloSinResponsabilidadDeLaAutoridadNominadora"⟩,
  ⟨ServicioMunicipal.art61, [.hecho "remocionJustificadaPorCausalDeDespido"], .niega, "derechoAIndemnizacionPorTiempoLaborado"⟩,
  ⟨ServicioMunicipal.art63, [.hecho "renunciaDestitucionInvalidezAbsolutaOJubilacion"], .afirma, "cesacionDefinitivaDeFunciones"⟩,
  ⟨ServicioMunicipal.art64, [.hecho "resolucionNoConsentidaPorLosInteresados"], .afirma, "revocableDeOficio"⟩,
  ⟨ServicioMunicipal.art65, [.hecho "conflictoEntreMunicipalidadYTrabajadores"], .afirma, "seTramitaConLaLeyYElCodigoDeTrabajo"⟩,
  ⟨ServicioMunicipal.art68, [.hecho "gastosDeLaOficinaAsesora"], .afirma, "ejecutivoAportaTreintaYCincoPorCientoYMunicipalidadDeGuatemalaVeinticincoPorCiento"⟩,
  ⟨ServicioMunicipal.art69, [.hecho "presupuestoAnualDeLaOficinaAsesora"], .obliga, "someterloAMasTardarElTreintaDeSeptiembre"⟩
]

end Guatemala
