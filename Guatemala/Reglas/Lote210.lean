import Guatemala.Textos.ProcesalCivilMercantil

namespace Guatemala

/- Lote 210: Código Procesal Civil y Mercantil (Decreto Ley 107), artículos restantes con
   reglas explícitas: competencia, notificaciones, comisiones, prueba, sentencia de cuentas,
   obra nueva, procedimientos concursales, sucesión y protección de personas. -/
def reglasLote210 : List Regla := [
  ⟨ProcesalCivilMercantil.art3, [.hecho "asuntoCivilOMercantilDentroDeLaMateriaCuantiaYJerarquia"], .permite, "prorrogarLaCompetenciaAOtroJuezOTribunal"⟩,
  ⟨ProcesalCivilMercantil.art11, [.hecho "variasPretensionesEnUnMismoProceso"], .afirma, "cuantiaPorElMontoDeTodasLasPretensiones"⟩,
  ⟨ProcesalCivilMercantil.art12, [.hecho "accionPersonalDeMayorCuantia"], .afirma, "juezDePrimeraInstanciaDelDomicilioDelDemandado"⟩,
  ⟨ProcesalCivilMercantil.art12, [.hecho "accionPersonalDeMenorCuantia"], .afirma, "juezMenorDeLaVecindadDelDemandado"⟩,
  ⟨ProcesalCivilMercantil.art12, [.hecho "procesoDeAlimentosOPagoDePensiones"], .afirma, "juezDelLugarDeResidenciaDelDemandadoODomicilioDelDemandanteAEleccionDeEste"⟩,
  ⟨ProcesalCivilMercantil.art15, [.hecho "variosDemandadosConAccionesConexasPorObjetoOTitulo"], .permite, "iniciarAnteElJuezDelDomicilioDeUnoDeLosDemandados"⟩,
  ⟨ProcesalCivilMercantil.art20, [.hecho "accionSobreInmueblesYBienesDeOtraNaturaleza"], .afirma, "juezCompetenteElDelLugarDondeEstanLosInmuebles"⟩,
  ⟨ProcesalCivilMercantil.art71, [.hecho "notificacionPersonalSinHallarAlInteresado"], .requiere, "cedulaEntregadaAFamiliaresDomesticosOPersonaQueVivaEnLaCasa"⟩,
  ⟨ProcesalCivilMercantil.art71, [.hecho "notificacionPersonalConNegativaARecibirLaCedula"], .requiere, "fijarLaCedulaEnLaPuertaConFechaYHoraYRazonEnElExpediente"⟩,
  ⟨ProcesalCivilMercantil.art84, [.hecho "personaDeLaDiligenciaResideEnOtroDepartamento"], .obliga, "juezTrasladarLaComisionAlJuezRespectivoYAvisarAlComitente"⟩,
  ⟨ProcesalCivilMercantil.art105, [.hecho "medidaDePruebaAnticipadaNegada"], .permite, "apelacion"⟩,
  ⟨ProcesalCivilMercantil.art153, [.hecho "declaracionDeMiembroDelCuerpoDiplomatico"], .afirma, "porInformeAtravesDelMinistroDeRelacionesExteriores"⟩,
  ⟨ProcesalCivilMercantil.art153, [.hecho "miembroDelCuerpoConsular"], .obliga, "declararComoCualquierOtraPersonaSalvoTratado"⟩,
  ⟨ProcesalCivilMercantil.art191, [.hecho "deOficioOAPeticionDeParte"], .permite, "calcosReliefesReproduccionesFotografiasYReconstruccionDeHechos"⟩,
  ⟨ProcesalCivilMercantil.art218, [.hecho "sentenciaEnProcesoDeCuentasConRebeldiaOImprobacion"], .afirma, "condenaEnDanosYPerjuiciosFijadosPrudencialmenteSobreAfirmacionesDelActor"⟩,
  ⟨ProcesalCivilMercantil.art226, [.hecho "demandaPorJactancia"], .requiere, "expresarEnQueConsisteLaJactanciaCuandoSeProdujoYMediosDeConocimiento"⟩,
  ⟨ProcesalCivilMercantil.art267, [.hecho "suspensionDeObraNuevaDecretada", .negativo "propietarioPresenteEnElReconocimiento"], .obliga, "juezPrevenirAlDirectorOOperariosParaSuspenderLosTrabajos"⟩,
  ⟨ProcesalCivilMercantil.art267, [.hecho "obraConstruidaContraLaOrdenDeSuspension", .hecho "peticionDeParte"], .permite, "juezOrdenarLaDemolicionACostaDelInfractor"⟩,
  ⟨ProcesalCivilMercantil.art328, [.hecho "titulosEjecutivosDeLaViaDeApremio"], .afirma, "pierdenSuEficaciaEnLosMismosCasosDelArticulo296"⟩,
  ⟨ProcesalCivilMercantil.art332, [.hecho "excepcionDeIncompetenciaAcogida"], .prohibe, "juezPronunciarseSobreLasDemasExcepciones"⟩,
  ⟨ProcesalCivilMercantil.art332, [.hecho "excepcionDeIncompetenciaRechazada"], .obliga, "juezPronunciarseSobreLasRestantesExcepcionesYLaOposicion"⟩,
  ⟨ProcesalCivilMercantil.art380, [.hecho "autoQueDeclaraLaQuiebra"], .requiere, "fijarEpocaDeCesacionDePagosOrdenDeDetencionSindicoYDepositarioProvisionalesYDosExpertos"⟩,
  ⟨ProcesalCivilMercantil.art391, [.hecho "resolucionDeLaJuntaGeneralDeAcreedores"], .requiere, "publicarseEnElDiarioOficialYEnOtroDeMayorCirculacion"⟩,
  ⟨ProcesalCivilMercantil.art391, [.hecho "resolucionDeLaJuntaGeneralDeAcreedores"], .afirma, "obligaALosAcreedoresDesconocidosYAusentes"⟩,
  ⟨ProcesalCivilMercantil.art395, [.hecho "bienesSinComodaDivisionNoVendiblesABuenPrecio"], .afirma, "acreedoresRecibenDerechosDeCopropiedadSegunSusAcreedurias"⟩,
  ⟨ProcesalCivilMercantil.art469, [.hecho "diligenciaDeAperturaDeTestamentoCerradoSinTodosLosTestigos"], .afirma, "bastaLaManifestacionDeLosPresentes"⟩,
  ⟨ProcesalCivilMercantil.art489, [.hecho "valoracionDeAccionesOValoresEnSucesionNotarial"], .obliga, "notarioOficiarALaSuperintendenciaDeBancosParaRecabarElValor"⟩,
  ⟨ProcesalCivilMercantil.art493, [.hecho "herederosCompartenLasObservacionesDelMinisterioPublicoYCumplen"], .permite, "notarioHacerLaDeclaratoria"⟩,
  ⟨ProcesalCivilMercantil.art493, [.hecho "herederosNoCompartenLasObservacionesDelMinisterioPublico"], .obliga, "notarioSometerElExpedienteAlJuezComoIncidente"⟩,
  ⟨ProcesalCivilMercantil.art517, [.hecho "personaQueDebeSerProtegida", .hecho "menorOIncapacitado"], .afirma, "ordenDeProteccionSeEntregaAQuienTengaLaGuarda"⟩
]

end Guatemala
