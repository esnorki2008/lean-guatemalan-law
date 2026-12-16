import Guatemala.Textos.Ninez

namespace Guatemala

/- Lote 227: Ley de Protección Integral de la Niñez y Adolescencia (Decreto 27-2003),
   artículos restantes con plazos, cifras y mandatos expresos, en especial el proceso de
   adolescentes en conflicto con la ley penal. -/
def reglasLote227 : List Regla := [
  ⟨Ninez.art19, [.hecho "familiaDelNinoNinaOAdolescente"], .obliga, "estadoFomentarSuEstabilidadYBienestar"⟩,
  ⟨Ninez.art30, [.hecho "autoridadesDeSalud"], .obliga, "ejecutarProgramasDeAsistenciaMedicaYOdontologicaPreventiva"⟩,
  ⟨Ninez.art62, [.hecho "ninoNinaOAdolescente", .negativo "limitacionEstablecidaPorLaLey"], .prohibe, "limitarSusDerechos"⟩,
  ⟨Ninez.art75, [.hecho "accionUOmisionDeCualquierMiembroDeLaSociedadOElEstado"], .afirma, "amenazaOViolacionDeLosDerechosDeLaNinez"⟩,
  ⟨Ninez.art75, [.hecho "faltaOmisionOAbusoDePadresTutoresOResponsables"], .afirma, "amenazaOViolacionDeLosDerechosDeLaNinez"⟩,
  ⟨Ninez.art102, [.hecho "medidaDictadaPorElJuez"], .afirma, "ejecucionDelegadaSegunLugarDeLaAutoridadDomicilioDeLosPadresSedeDeLaEntidadOLugarDelHecho"⟩,
  ⟨Ninez.art117, [.hecho "procesoJudicialDeProteccion"], .afirma, "iniciaPorRemisionDeLaComisionMunicipalODelJuzgadoDePazODeOficioOPorDenuncia"⟩,
  ⟨Ninez.art119, [.hecho "audienciaDeProteccion"], .obliga, "juezInstruirAlNinoEnSuIdiomaMaterno"⟩,
  ⟨Ninez.art119, [.hecho "asuntoQuePuedeCausarPerjuicioPsicologicoAlNino"], .permite, "juezDisponerSuRetiroTransitorioDeLaAudiencia"⟩,
  ⟨Ninez.art129, [.hecho "tribunalSuperiorEnApelacion"], .afirma, "confirmaModificaORevocaSoloEnLaParteRecurrida"⟩,
  ⟨Ninez.art142, [.hecho "adolescenteEnProcesoPenal"], .derecho, "garantiasProcesalesBasicasDeAdultosYLasEspeciales"⟩,
  ⟨Ninez.art142, [.hecho "procesoDeAdolescentesEnConflictoConLaLeyPenal"], .afirma, "actuacionesGratuitasYOrales"⟩,
  ⟨Ninez.art160, [.hecho "conductaDeAdolescenteQueViolaLaLeyPenal"], .afirma, "primeraInstanciaEnJuzgadoDePazOJuzgadoDeAdolescentes"⟩,
  ⟨Ninez.art166, [.hecho "transgresionPerseguibleSoloAInstanciaDelOfendido"], .requiere, "denunciaDelOfendido"⟩,
  ⟨Ninez.art179, [.hecho "medidaDeCoercionPreventivaAAdolescente", .maximo "mesesDeDuracionInicial" 2], .afirma, "duracionInicialConforme"⟩,
  ⟨Ninez.art179, [.hecho "prorrogaDeMedidaDeCoercionPorAutoMotivadoASolicitudDelFiscal", .maximo "mesesDeProrroga" 2], .permite, "prorrogarLaMedida"⟩,
  ⟨Ninez.art179, [.hecho "privacionDeLibertadProvisionalEnCentroDeCustodia"], .prohibe, "prorrogarla"⟩,
  ⟨Ninez.art179, [.hecho "vencimientoDelPlazoSinSentenciaCondenatoriaDePrimeraInstancia"], .obliga, "juezOrdenarLaInmediataLibertadDelAdolescente"⟩,
  ⟨Ninez.art179, [.hecho "sentenciaCondenatoriaApelada", .maximo "mesesDeProrrogaPorLaSala" 1], .permite, "salaProrrogarPorUnaSolaVez"⟩,
  ⟨Ninez.art180, [.hecho "privacionDeLibertadProvisionalComoMedidaCautelarDeAdolescente"], .requiere, "solicitudDelFiscalYSupuestosDeLaLey"⟩,
  ⟨Ninez.art194, [.hecho "hechoInsignificanteConContribucionExiguaQueNoAfectaElInteresPublico"], .permite, "ministerioPublicoSolicitarPrescindirDeLaPersecucion"⟩,
  ⟨Ninez.art238, [.hecho "adolescenteConHechoComprobado"], .permite, "sancionesSocioeducativasOrdenesDeOrientacionOPrivacionDeLibertad"⟩,
  ⟨Ninez.art253, [.hecho "privacionDeLibertadEnCentroEspecialDeCumplimiento"], .afirma, "regimenAbiertoSemiabiertoOCerradoDeCaracterProgresivo"⟩,
  ⟨Ninez.art256, [.hecho "ejecucionDeSancionAAdolescente"], .requiere, "planIndividualConProyectoEducativoElaboradoPorElEquipoTecnico"⟩,
  ⟨Ninez.art258, [.hecho "funcionarioDeCentroEspecializadoDeAdolescentes"], .afirma, "portacionDeArmasDeFuegoRestringidaACasosExcepcionales"⟩,
  ⟨Ninez.art263, [.hecho "adolescenteProximoAEgresarDelCentro"], .obliga, "prepararloParaLaSalidaConEspecialistas"⟩
]

end Guatemala
