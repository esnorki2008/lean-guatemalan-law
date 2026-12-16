import Guatemala.Textos.ProcesalCivilMercantil

namespace Guatemala

/- Lote 101: Código Procesal Civil y Mercantil (Decreto Ley 107), arts. 174–332: prueba documental
   y científica, contestación, partición, jactancia, desahucio, remate y ejecución, sentencia extranjera. -/
def reglasLote101 : List Regla := [
  ⟨ProcesalCivilMercantil.art174, [.hecho "diligenciaDeReconocimientoJudicial"], .permite, "partesYAbogadosHacerObservacionesYAcompanarsePorPeritos"⟩,
  ⟨ProcesalCivilMercantil.art175, [.hecho "parteQueSeNiegaACooperarEnElReconocimiento"], .obliga, "juezApercibirlaParaQueColabore"⟩,
  ⟨ProcesalCivilMercantil.art177, [.hecho "documentoAdjuntoAEscritoOPrueba"], .permite, "presentarseEnOriginalOEnCopiaFotostatica"⟩,
  ⟨ProcesalCivilMercantil.art179, [.hecho "procesoEnCualquierMomento"], .permite, "juezDisponerCotejoDeCopiaConElOriginal"⟩,
  ⟨ProcesalCivilMercantil.art181, [.hecho "documentoEnPoderDeTerceros"], .requiere, "solicitarAlJuezQueIntimeALosTerceros"⟩,
  ⟨ProcesalCivilMercantil.art182, [.hecho "documentoEnPoderDelAdversario"], .requiere, "presentarCopiaODatosSobreSuContenido"⟩,
  ⟨ProcesalCivilMercantil.art184, [.hecho "documentoPrivadoAportadoAlProceso"], .permite, "pedirSuReconocimientoPorSuAutorOSucesores"⟩,
  ⟨ProcesalCivilMercantil.art188, [.hecho "documentoPrivadoImpugnadoPorAquelAQuienSeAtribuye"], .permite, "pedirCotejoDeLetrasPorPeritos"⟩,
  ⟨ProcesalCivilMercantil.art190, [.hecho "documentoOtorgadoEnElExtranjero", .hecho "formasYSolemnidadesDelPaisDeOtorgamiento"], .requiere, "efectosEnGuatemala"⟩,
  ⟨ProcesalCivilMercantil.art192, [.hecho "fotografiaOGrabacionAportadaComoPrueba"], .requiere, "autenticidadCertificadaPorSecretarioONotario"⟩,
  ⟨ProcesalCivilMercantil.art198, [.hecho "vistaEfectuadaOVencidoElAutoParaMejorFallar"], .obliga, "dictarSentencia"⟩,
  ⟨ProcesalCivilMercantil.art204, [.hecho "demandadoQueNoSeConformaConLasPretensionesDelActor"], .obliga, "expresarConClaridadLosHechosDeSuOposicionEnLaPrimeraAudiencia"⟩,
  ⟨ProcesalCivilMercantil.art221, [.hecho "proyectoDeParticionPresentado"], .obliga, "juezConvocarALasPartesAAudienciaParaObservaciones"⟩,
  ⟨ProcesalCivilMercantil.art227, [.hecho "emplazamientoPorJactancia", .hecho "rebeldiaDelDemandado"], .afirma, "seTienenPorCiertosLosHechosDeLaDemanda"⟩,
  ⟨ProcesalCivilMercantil.art237, [.hecho "propietarioOPoseedorLegitimoDeInmueble"], .permite, "demandarLaDesocupacion"⟩,
  ⟨ProcesalCivilMercantil.art242, [.hecho "pagoOEntregaDeCosasReclamadasEnDesahucio"], .afirma, "seRigePorElContratoYSubsidiariamentePorLaLey"⟩,
  ⟨ProcesalCivilMercantil.art261, [.hecho "procesoDeAlteracionDeLimites"], .afirma, "laPruebaSeLimitaAAlteracionDeLimitesOMojonesYQuienLaHizo"⟩,
  ⟨ProcesalCivilMercantil.art268, [.hecho "sentenciaDeObraNueva"], .obliga, "resolverSobreSuspensionDefinitivaODemolicionYCondenarEnCostas"⟩,
  ⟨ProcesalCivilMercantil.art298, [.hecho "ejecutorDesignadoPorElJuez"], .obliga, "requerirDePagoAlDeudorYHacerloConstar"⟩,
  ⟨ProcesalCivilMercantil.art299, [.hecho "deudorNoHabidoTrasElMandamientoDeEjecucion"], .afirma, "requerimientoYEmbargoSeHacenPorCedula"⟩,
  ⟨ProcesalCivilMercantil.art302, [.hecho "creditoEmbargadoDelDeudor"], .permite, "ejecutanteEjercerActosNecesariosParaNoPerjudicarElCredito"⟩,
  ⟨ProcesalCivilMercantil.art304, [.hecho "creditoEmbargadoGarantizadoConPrenda"], .obliga, "intimarAlDetentorQueNoDevuelvaLaCosaSinOrdenDelJuez"⟩,
  ⟨ProcesalCivilMercantil.art305, [.hecho "bienesEmbargados"], .obliga, "nombrarDepositarioALaPersonaDesignadaPorElAcreedor"⟩,
  ⟨ProcesalCivilMercantil.art315, [.hecho "dialYHoraSenaladosParaElRemate", .hecho "noHayMasPosturas"], .obliga, "juezCerrarElRemateDeclarandoloFinca"⟩,
  ⟨ProcesalCivilMercantil.art319, [.hecho "remateRealizado"], .obliga, "liquidarLaDeudaConInteresesYCostas"⟩,
  ⟨ProcesalCivilMercantil.art320, [.hecho "embargoEnDineroEfectivoODepositosBancarios", .hecho "autoDeLiquidacionFirme"], .obliga, "juezOrdenarElPagoAlAcreedor"⟩,
  ⟨ProcesalCivilMercantil.art345, [.hecho "sentenciaExtranjeraDictadaPorAccionPersonalCivilOMercantil"], .requiere, "ejecutarseEnGuatemalaSiCumpleLasCondiciones"⟩,
  ⟨ProcesalCivilMercantil.art345, [.hecho "sentenciaExtranjeraDictadaEnRebeldiaContraAusenteConDomicilioEnGuatemala"], .prohibe, "ejecutarlaEnGuatemala"⟩,
  ⟨ProcesalCivilMercantil.art345, [.hecho "sentenciaExtranjeraSobreObligacionIlicitaEnLaRepublica"], .prohibe, "ejecutarlaEnGuatemala"⟩
]

end Guatemala
