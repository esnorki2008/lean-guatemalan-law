import Guatemala.Textos.Armas

namespace Guatemala

/- Lote 235: Ley de Armas y Municiones (Decreto 15-2009), artículos restantes con plazos,
   vigencias y requisitos expresos (ingreso temporal, traslado, compraventa, polígonos
   de tiro, régimen transitorio). -/
def reglasLote235 : List Regla := [
  ⟨Armas.art15, [.hecho "compuestoOrganicoOInorganicoDisenadoParaFinesBelicosQueAfectaElOrganismo"], .afirma, "armaQuimica"⟩,
  ⟨Armas.art17, [.hecho "artefactoQueLiberaEnergiaAtomicaParaCausarUnaExplosion"], .afirma, "armaAtomica"⟩,
  ⟨Armas.art36, [.hecho "extranjeroQueIngresaTemporalmenteArmaDeUsoCivilODeportivo"], .requiere, "solicitudPorLaMisionConsularCursadaALaDigecam"⟩,
  ⟨Armas.art36, [.hecho "solicitudFavorableDeIngresoTemporalDeArmaDeFuego"], .afirma, "digecamConcedeLicenciaEspecialYTemporal"⟩,
  ⟨Armas.art49, [.hecho "miembroActivoDeClubOFederacionDeTiroReconocida", .hecho "armaRegistradaEnTarjetaDeTenencia"], .permite, "trasladarArmaDeportivaYMunicionDelDomicilioAlPoligono"⟩,
  ⟨Armas.art49, [.hecho "trasladoDeArmaDeportivaAlPoligono"], .requiere, "armaDescargadaConCargadoresSeparadosEnEstuche"⟩,
  ⟨Armas.art59, [.hecho "compradorDeArmaDeFuegoDeUsoCivilODeportiva"], .requiere, "constanciaDeEmpleoODeclaracionJuradaDeIngresosYSinAntecedentesPenalesNiPoliciacos"⟩,
  ⟨Armas.art59, [.hecho "documentacionDeCompraDeArmaEnOrdenSinImpedimento", .maximo "diasHabilesParaAutorizar" 5], .obliga, "digecamRemitirLaAutorizacionAlVendedor"⟩,
  ⟨Armas.art91, [.hecho "poligonoDeTiroQueCumpleLosRequisitos"], .permite, "comercializarMunicionesSoloParaPracticaDeTiroDentroDeSusInstalaciones"⟩,
  ⟨Armas.art91, [.hecho "poligonoDeTiroConVentaDeMunicion"], .obliga, "rendirInformeMensualAlaDigecam"⟩
]

end Guatemala
