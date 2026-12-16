import Guatemala.Textos.Armas

namespace Guatemala

/- Lote 185: Ley de Armas y Municiones (Decreto 15-2009), artículos restantes con reglas explícitas.
   Las penas de los arts. 112, 114 y 116 están truncadas en la fuente y no se modelan. -/
def reglasLote185 : List Regla := [
  ⟨Armas.art2, [.hecho "leyDeArmasYMuniciones"], .afirma, "regulaTenenciaPortacionImportacionFabricacionYComercioDeArmasYMuniciones"⟩,
  ⟨Armas.art9, [.hecho "revolverOPistolaSemiautomaticaDeCualquierCalibre"], .afirma, "armaDeFuegoDeUsoCivil"⟩,
  ⟨Armas.art11, [.hecho "armaDisenadaParaDeporteOCacería", .hecho "reconocidaInternacionalmente"], .afirma, "armaDeFuegoDeportiva"⟩,
  ⟨Armas.art20, [.hecho "artefactoDeFabricacionIlegalQueAccionaMuniciones"], .afirma, "armaHechizaOArtesanal"⟩,
  ⟨Armas.art25, [.hecho "informacionRecibidaPorLaDigecamSobreArmasDeFuego"], .afirma, "confidencial"⟩,
  ⟨Armas.art27, [.hecho "fabricacionDeArmasOMunicionesEnElPais"], .requiere, "solicitudEnFormularioDeLaDigecam"⟩,
  ⟨Armas.art44, [.hecho "companiaDeTransporteQueTraeArmasDeUsoCivilODeportivasComoCarga"], .obliga, "ponerloInmediatamenteEnConocimientoDeLaDigecam"⟩,
  ⟨Armas.art48, [.hecho "trasladoEsporadicoDeArmasDeUsoCivilODeportivas", .hecho "mantenimientoCazaORecreacion"], .permite, "trasladarLasArmasYMuniciones"⟩,
  ⟨Armas.art53, [.hecho "armaDeportivaParaCompetenciaInternacional"], .requiere, "autorizacionDeLaFederacionDeTiroConLaConfederacionDeportivaYElComiteOlimpico"⟩,
  ⟨Armas.art57, [.hecho "entidadDeportivaReconocidaPorLaLey"], .exime, "requisitosDelCapituloDeCompraventa"⟩,
  ⟨Armas.art63, [.hecho "registroDeTenenciaDeArmaDeFuego"], .requiere, "presentacionPersonalDelInteresadoYDelArmaEnLaDigecam"⟩,
  ⟨Armas.art64, [.hecho "armaDeFuegoQueNoDisparaEnLaPruebaBalistica"], .afirma, "seDevuelveAlInteresadoParaSuReparacion"⟩,
  ⟨Armas.art79, [.hecho "empresaDeSeguridadPrivadaAutorizada"], .permite, "utilizarArmasDeFuegoDeUsoCivil"⟩,
  ⟨Armas.art86, [.hecho "propietarioDeArmeria"], .obliga, "llevarLibroDeControlDeLasArmasEncomendadas"⟩,
  ⟨Armas.art87, [.hecho "armeria"], .obliga, "mantenerLasArmasIdentificadasYAlmacenadasConMedidasDeSeguridad"⟩,
  ⟨Armas.art98, [.hecho "paisConDiferendoLimitrofeOEmbargoDeNacionesUnidas"], .prohibe, "transferirImportarExportarOIntermediarArmas"⟩,
  ⟨Armas.art98, [.hecho "gobiernoQueViolaSistematicamenteLosDerechosHumanos"], .prohibe, "transferirImportarExportarOIntermediarArmas"⟩,
  ⟨Armas.art109, [.hecho "fabricanteDeChalecosAntibalas"], .requiere, "autorizacionDeLaDigecam"⟩,
  ⟨Armas.art109, [.hecho "ventaDeChalecoAntibalas", .maximo "horasParaInformarElNombreDelComprador" 48], .obliga, "informarElNombreDelCompradorDentroDeCuarentaYOchoHoras"⟩,
  ⟨Armas.art112, [.hecho "tenenciaDeArmaBelicaExplosivoOArmaQuimicaBiologicaOAtomicaSinAutorizacion"], .afirma, "delitoDeTenenciaIlegalDeArmasBelicas"⟩,
  ⟨Armas.art114, [.hecho "municionExclusivaDeUsoDelEjercitoAntiblindajeExplosivaIncendiariaOEnvenenada"], .afirma, "delitoDeTenenciaIlegalDeMuniciones"⟩,
  ⟨Armas.art116, [.hecho "armaBelicaEnPoderSinAutorizacionDeLaDigecam"], .afirma, "delitoDeDepositoIlegalDeArmasBelicas"⟩,
  ⟨Armas.art120, [.hecho "traficoDeArmasDeUsoCivilODeportivasSinLicenciaOSinMarcas", .intervalo "anosDePrision" 10 12], .afirma, "prisionInconmutableYComisoDeLasArmas"⟩,
  ⟨Armas.art120, [.hecho "traficoDeArmasBelicasOExplosivos", .intervalo "anosDePrision" 12 18], .afirma, "prisionInconmutableYComisoDeLasArmas"⟩,
  ⟨Armas.art124, [.hecho "porteDeArmaHechizaOArtesanal"], .afirma, "delitoDePortacionIlegalDeArmasHechizas"⟩,
  ⟨Armas.art125, [.hecho "porteDeArmaBelicaSinAutorizacion"], .afirma, "delitoDePortacionIlegalDeArmasBelicas"⟩,
  ⟨Armas.art129, [.hecho "tenenciaOPorteDeArmaConNumeroAlteradoBorradoOSinMarca", .minimo "anosDePrision" 10], .afirma, "delitoConPrisionDeDiezADoceAnos"⟩
]

end Guatemala
