import Guatemala.Textos.FirmasElectronicas

namespace Guatemala

/- Lote 161: Ley para el Reconocimiento de las Comunicaciones y Firmas Electrónicas (Decreto 47-2008),
   artículos de texto legible: efectos jurídicos, acuse de recibo, errores, certificados, prestadores,
   sanciones y plazos. El texto del PDF tiene ruido de OCR; se modelan solo los artículos claros. -/
def reglasLote161 : List Regla := [
  ⟨FirmasElectronicas.art5, [.hecho "comunicacionOContratoEnFormaElectronica"], .afirma, "conservaEfectosJuridicosValidezYFuerzaObligatoria"⟩,
  ⟨FirmasElectronicas.art11, [.hecho "comunicacionElectronica"], .afirma, "admisibleComoMedioDePrueba"⟩,
  ⟨FirmasElectronicas.art14, [.hecho "obligacionDeConservarMensajesDeDatos", .hecho "condicionesLegalesCumplidas"], .permite, "cumplirlaDirectamenteOPorTerceros"⟩,
  ⟨FirmasElectronicas.art21, [.hecho "iniciadorSinAcuseDeRecibo", .minimo "diasSinAcuse" 5], .permite, "darAvisoYFijarPlazoRazonableParaElAcuse"⟩,
  ⟨FirmasElectronicas.art21, [.hecho "iniciadorSinAcuseDentroDelNuevoPlazo"], .permite, "considerarQueLaComunicacionNoFueEnviada"⟩,
  ⟨FirmasElectronicas.art22, [.hecho "acuseDeReciboDelDestinatario"], .afirma, "sePresumeRecibidaLaComunicacion"⟩,
  ⟨FirmasElectronicas.art28, [.hecho "errorDePersonaFisicaEnSistemaAutomatizado", .hecho "sistemaSinOportunidadDeCorregir", .hecho "notificaElErrorPronto", .negativo "utilizoBienesOServiciosRecibidos"], .derecho, "retirarLaParteDeLaComunicacionConError"⟩,
  ⟨FirmasElectronicas.art35, [.hecho "firmante"], .obliga, "actuarConDiligenciaParaEvitarUsoNoAutorizadoDeSusDatosDeCreacion"⟩,
  ⟨FirmasElectronicas.art36, [.hecho "prestadorDeServiciosDeCertificacion"], .obliga, "actuarConformeASusDeclaraciones"⟩,
  ⟨FirmasElectronicas.art38, [.hecho "parteQueConfiaEnElCertificado", .negativo "tomoMedidasRazonablesParaVerificarLaFirma"], .afirma, "asumeLasConsecuenciasJuridicas"⟩,
  ⟨FirmasElectronicas.art40, [.hecho "personaJuridicaPublicaOPrivadaNacionalOExtranjera", .hecho "autorizadaPorElRegistroDePrestadores"], .afirma, "puedeSerPrestadorDeServiciosDeCertificacion"⟩,
  ⟨FirmasElectronicas.art43, [.hecho "serviciosDeCertificacion"], .afirma, "remuneracionEstablecidaLibrementePorElPrestador"⟩,
  ⟨FirmasElectronicas.art44, [.hecho "prestadorTerminaElAcuerdoConElFirmante", .minimo "diasDePreaviso" 90], .permite, "terminarUnilateralmenteElAcuerdo"⟩,
  ⟨FirmasElectronicas.art44, [.hecho "firmanteTerminaElAcuerdoConElPrestador", .minimo "diasDePreaviso" 30], .permite, "terminarUnilateralmenteElAcuerdo"⟩,
  ⟨FirmasElectronicas.art45, [.hecho "prestadorQueCesaActividades"], .requiere, "autorizacionDelRegistroDePrestadores"⟩,
  ⟨FirmasElectronicas.art47, [.hecho "perdidaOExposicionDeLaClavePrivada"], .obliga, "firmanteSolicitarLaRevocacionDelCertificado"⟩,
  ⟨FirmasElectronicas.art47, [.hecho "muerteDelFirmante"], .afirma, "prestadorRevocaElCertificado"⟩,
  ⟨FirmasElectronicas.art48, [.hecho "registrosDeCertificadosEmitidos", .negativo "terminoLegalEspecifico"], .obliga, "conservarlosDiezAnos"⟩,
  ⟨FirmasElectronicas.art50, [.hecho "prestadorInfractor", .intervalo "salariosMinimosDeMultaInstitucional" 1 2500], .afirma, "multaInstitucional"⟩,
  ⟨FirmasElectronicas.art50, [.hecho "administradorQueAutorizoOToleroConductaViolatoria", .intervalo "salariosMinimosDeMultaPersonal" 1 500], .afirma, "multaPersonal"⟩,
  ⟨FirmasElectronicas.art50, [.hecho "prestadorInfractor", .intervalo "anosDeProhibicion" 1 5], .afirma, "prohibicionDePrestarServiciosDeCertificacion"⟩,
  ⟨FirmasElectronicas.art53, [.hecho "ministerioDeEconomia", .maximo "diasDesdeLaVigencia" 60], .obliga, "crearYOrganizarElRegistroDePrestadores"⟩,
  ⟨FirmasElectronicas.art54, [.hecho "registroDePrestadores", .maximo "mesesAdicionalesParaInspeccion" 6], .obliga, "organizarLaFuncionDeInspeccionControlYVigilancia"⟩,
  ⟨FirmasElectronicas.art55, [.hecho "reglamentoDeLaLey", .maximo "mesesDesdeLaPublicacion" 6], .obliga, "organismoEjecutivoEmitirlo"⟩
]

end Guatemala
