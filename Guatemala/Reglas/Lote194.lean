import Guatemala.Textos.Vivienda
import Guatemala.Textos.BancoGuatemala

namespace Guatemala

/- Lote 194: Ley de Vivienda (Decreto 9-2012) y Ley Orgánica del Banco de Guatemala
   (Decreto 16-2002), artículos restantes con reglas explícitas. -/
def reglasLote194 : List Regla := [
  ⟨Vivienda.art1, [.hecho "leyDeVivienda"], .afirma, "regulaYFomentaLasAccionesDelEstadoEnElSectorVivienda"⟩,
  ⟨Vivienda.art30, [.hecho "familiaGuatemalteca"], .derecho, "viviendaDignaAdecuadaYSaludableConCertezaJuridica"⟩,
  ⟨Vivienda.art30, [.hecho "dotacionDeViviendaDigna"], .obliga, "enteRectorVelarPorQueSeaEficienteYAgil"⟩,
  ⟨Vivienda.art39, [.hecho "enteRectorDeLaVivienda"], .obliga, "promoverConveniosConProductoresDeMaterialesAPreciosPreferenciales"⟩,
  ⟨Vivienda.art41, [.hecho "enteRectorDeLaVivienda"], .obliga, "apoyarLaProduccionSocialDeVivienda"⟩,
  ⟨Vivienda.art53, [.hecho "cedulaHipotecariaDeViviendaConSeguroFhaOFianza"], .afirma, "conservaLosMismosDerechosAlTransmitirse"⟩,
  ⟨Vivienda.art62, [.hecho "fopavi"], .permite, "realizarOperacionesEnFideicomisoComoFideicomitente"⟩,
  ⟨BancoGuatemala.art1, [.hecho "leyOrganicaDelBancoDeGuatemala"], .afirma, "normaLaEstructuraYFuncionamientoDelBancoDeGuatemala"⟩,
  ⟨BancoGuatemala.art3, [.hecho "bancoDeGuatemala"], .obliga, "propiciarCondicionesMonetariasCambiariasYCrediticiasQuePromuevanLaEstabilidadDePrecios"⟩,
  ⟨BancoGuatemala.art4, [.hecho "bancoDeGuatemala"], .afirma, "unicoEmisorDeLaMonedaNacional"⟩,
  ⟨BancoGuatemala.art4, [.hecho "bancoDeGuatemala"], .obliga, "procurarElBuenFuncionamientoDelSistemaDePagos"⟩,
  ⟨BancoGuatemala.art7, [.hecho "ejercicioContableDelBancoCentral"], .afirma, "duracionDeUnAnoCalendario"⟩,
  ⟨BancoGuatemala.art17, [.hecho "presidenteDeLaJuntaMonetariaAusente"], .afirma, "loSustituyeElVicepresidente"⟩,
  ⟨BancoGuatemala.art17, [.hecho "ministroDeEstadoMiembroDeLaJuntaAusente"], .afirma, "loSustituyeSuViceministro"⟩,
  ⟨BancoGuatemala.art24, [.hecho "miembroOAsesorPermanenteQueAsisteALaJuntaMonetaria"], .derecho, "percibirDietasFijadasPorLaJunta"⟩,
  ⟨BancoGuatemala.art25, [.hecho "asistenteConInteresPersonalOParienteHastaCuartoGradoDeConsanguinidad"], .obliga, "retirarseDeLaSesionDuranteElAsunto"⟩,
  ⟨BancoGuatemala.art36, [.hecho "gerenteGeneralQueContraviene LaLeyOCausaPerjuicioAlBanco"], .afirma, "responsabilidadPersonalYSolidaria"⟩,
  ⟨BancoGuatemala.art54, [.hecho "entidadDelEstado", .negativo "disposicionLegalEnContrario"], .obliga, "efectuarSusOperacionesFinancierasPorMedioDelBancoCentral"⟩,
  ⟨BancoGuatemala.art59, [.hecho "enteDelEstadoRequeridoPorElBancoCentral"], .obliga, "proporcionarLaInformacionYDocumentacionSolicitada"⟩,
  ⟨BancoGuatemala.art63, [.hecho "actuacionDeLaJuntaMonetariaConImplicacionesMonetarias"], .obliga, "presidentePublicarUnResumenCircunstanciado"⟩
]

end Guatemala
