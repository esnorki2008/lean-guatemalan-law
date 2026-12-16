import Guatemala.Textos.Armas

namespace Guatemala

/- Lote 135: Ley de Armas y Municiones (Decreto 15-2009), arts. 1–148 seleccionados: clasificación,
   DIGECAM, licencias, delitos con penas inconmutables, faltas y plazos transitorios.
   Penas en años de prisión; multas en quetzales; plazos en meses. -/
def reglasLote135 : List Regla := [
  ⟨Armas.art1, [.hecho "tenenciaYPortacionDeArmasYMuniciones"], .afirma, "reguladaPorLaLeyDeArmasYMuniciones"⟩,
  ⟨Armas.art10, [.hecho "personaIndividualOJuridica", .hecho "armaBelicaOExclusivaDelEjercito"], .prohibe, "importarFabricarExportarEnajenarPortarOTenerlas"⟩,
  ⟨Armas.art12, [.hecho "armaDeGasesComprimidos", .maximo "milimetrosDeMunicion" 5], .afirma, "armaDeAccionPorGasesComprimidos"⟩,
  ⟨Armas.art13, [.hecho "navajaDeBolsillo", .maximo "centimetrosDeHoja" 10], .afirma, "armaBlancaDeUsoPersonalOTrabajo"⟩,
  ⟨Armas.art21, [.hecho "rociadorOArtefactoElectronicoDeDefensa", .maximo "centimetrosCubicosDeCapacidad" 500], .afirma, "articuloDeDefensa"⟩,
  ⟨Armas.art23, [.hecho "directorYSubdirectorDeLaDIGECAM"], .afirma, "nombradosPorElMinistroDeLaDefensaNacional"⟩,
  ⟨Armas.art74, [.hecho "funcionarioConPortacionPorRazonDelCargo", .hecho "armaRegistradaEnLaDIGECAM"], .permite, "portarArmaDeFuegoConElDocumentoQueLoAcredita"⟩,
  ⟨Armas.art75, [.hecho "solicitanteDeLicenciaDePortacion"], .requiere, "demostrarAptitudParaElManejoYConocimientoDeLasArmas"⟩,
  ⟨Armas.art78, [.hecho "miembroDeFuerzasDeSeguridadEnServicio"], .permite, "portarArmasDeFuegoEnTodoElTerritorio"⟩,
  ⟨Armas.art96, [.hecho "tiradorJovenConAvalDeFederacionClubOAsociacion", .maximo "edadEnAnos" 24], .permite, "practicarTiroDeportivoConAutorizacionDeLaDIGECAM"⟩,
  ⟨Armas.art102, [.hecho "exportacionDeMunicionesSinAutorizacionDeLaDIGECAM", .intervalo "anosDePrisionInconmutable" 2 5], .afirma, "delitoDeExportacionIlegalDeMunicionesConComiso"⟩,
  ⟨Armas.art102, [.hecho "exportacionDeMunicionesBelicasSinAutorizacion", .intervalo "anosDePrisionInconmutable" 5 8], .afirma, "penaAgravadaPorMunicionesBelicas"⟩,
  ⟨Armas.art104, [.hecho "ventaDeMunicionesSinAutorizacionDeLaDIGECAM", .intervalo "anosDePrisionInconmutable" 5 8], .afirma, "delitoDeVentaIlegalDeMunicionesConComiso"⟩,
  ⟨Armas.art104, [.hecho "ventaDeMunicionesBelicasSinAutorizacion", .intervalo "anosDePrisionInconmutable" 8 12], .afirma, "penaAgravadaPorMunicionesBelicas"⟩,
  ⟨Armas.art108, [.hecho "fabricacionDeMunicionesBelicasSinLicencia", .intervalo "anosDePrisionInconmutable" 8 12], .afirma, "penaAgravadaPorMunicionesBelicasConComiso"⟩,
  ⟨Armas.art110, [.hecho "tenenciaDeMaquinaReacondicionadoraSinLicencia", .intervalo "anosDePrisionInconmutable" 2 5], .afirma, "delitoConComisoDeMaquinasYMateriales"⟩,
  ⟨Armas.art111, [.hecho "tenenciaDePolvoraYFulminantesSinLicencia", .intervalo "anosDePrisionInconmutable" 2 5], .afirma, "delitoConComisoDeMateriales"⟩,
  ⟨Armas.art113, [.hecho "armaHechizaConNumeroAlterado"], .afirma, "penaAumentadaEnUnaTerceraParte"⟩,
  ⟨Armas.art118, [.hecho "trasladoDeArmasDeFuegoSinLicenciaDeLaDIGECAM", .intervalo "anosDePrision" 8 10], .afirma, "delitoDeTransporteOTrasladoIlegal"⟩,
  ⟨Armas.art118, [.hecho "trasladoIlegalDeArmasBelicasOHechizas", .intervalo "anosDePrisionInconmutable" 10 15], .afirma, "penaAgravadaConComisoDeLasArmas"⟩,
  ⟨Armas.art121, [.hecho "transitoDeArmasSinAutorizacionDeLaDIGECAM", .intervalo "anosDePrision" 10 12], .afirma, "delitoDeTransitoIlicito"⟩,
  ⟨Armas.art121, [.hecho "transitoDeArmasBelicasSinAutorizacion", .intervalo "anosDePrisionInconmutable" 12 18], .afirma, "penaAgravadaConComisoDeLasArmas"⟩,
  ⟨Armas.art122, [.hecho "portacionDeArmasBlancasDeUsoExclusivoDelEjercito", .intervalo "anosDePrision" 3 5], .afirma, "delitoDePortacionIlegal"⟩,
  ⟨Armas.art126, [.hecho "portacionDeExplosivosArmasQuimicasBiologicasAtomicasOExperimentales", .intervalo "anosDePrisionInconmutable" 12 18], .afirma, "delitoConComisoDeLasArmas"⟩,
  ⟨Armas.art128, [.hecho "portacionDeArmaEnEmbriaguezOBajoEfectoDeDrogas", .intervalo "quetzalesDeMulta" 1000 3000], .afirma, "multa"⟩,
  ⟨Armas.art128, [.hecho "portacionDeArmaEnEmbriaguezOBajoEfectoDeDrogas", .hecho "reincidencia"], .afirma, "multaDuplicadaCancelacionDeLaLicenciaYComisoDelArma"⟩,
  ⟨Armas.art131, [.hecho "portacionOstentosaDeArmaDeFuego"], .afirma, "faltaDePortacionOstentosaOIntimidatoria"⟩,
  ⟨Armas.art131, [.hecho "portacionOstentosaDeArmaDeFuego", .intervalo "quetzalesDeMulta" 1000 1500], .afirma, "multaYSuspensionDeLaLicenciaPorSeisMeses"⟩,
  ⟨Armas.art131, [.hecho "portacionOstentosaPorTerceraVez", .maximo "anosDeSuspension" 3], .permite, "juezSuspenderLaLicenciaDePortacion"⟩,
  ⟨Armas.art131, [.hecho "multaPendienteDePago"], .prohibe, "renovarLaLicenciaDePortacion"⟩
]

end Guatemala
