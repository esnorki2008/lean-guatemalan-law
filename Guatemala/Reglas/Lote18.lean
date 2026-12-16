import Guatemala.Textos.PescaAcuicultura

namespace Guatemala

/- Lote 18: Ley General de Pesca y Acuicultura (Decreto 80-2002). Multas en quetzales; plazos en la unidad de la clave. -/
def reglasLote18 : List Regla := [
  ⟨PescaAcuicultura.art5, [.hecho "pescaOAcuicultura"], .afirma, "ejercicioPorConcesionSinMonopolio"⟩,
  ⟨PescaAcuicultura.art25, [.hecho "embarcacionNacionalDeTunidos"], .obliga, "respetarCuotasDeAcarreoDeLaCIAT"⟩,
  ⟨PescaAcuicultura.art26, [.hecho "pescaDeportiva"], .requiere, "licenciaYRegistroAnteLaAutoridadNaval"⟩,
  ⟨PescaAcuicultura.art28, [.hecho "capturaDePezVela", .hecho "actividadPesqueraComercial"], .prohibe, "capturarla"⟩,
  ⟨PescaAcuicultura.art33, [.hecho "pescaCientificaDelegadaATerceros"], .requiere, "convenioConLaAutoridadCompetente"⟩,
  ⟨PescaAcuicultura.art41, [.hecho "arteOAparejoNoEspecificadoEnLey"], .requiere, "autorizacionDelMAGAConDictamenTecnicoFavorable"⟩,
  ⟨PescaAcuicultura.art50, [.hecho "concesionDePesca"], .prohibe, "arrendarlaSubrogarlaOGravarla"⟩,
  ⟨PescaAcuicultura.art54, [.hecho "concesionPesqueraOAcuicola"], .prohibe, "otorgarlaConCaracterProvisional"⟩,
  ⟨PescaAcuicultura.art55, [.hecho "solicitudDeConcesionComercial"], .requiere, "capacidadTecnicaYFinanciera"⟩,
  ⟨PescaAcuicultura.art59, [.hecho "nuevaLicenciaDePesca", .negativo "evidenciaTecnicaDeQueElRecursoNoEstaAgotado"], .prohibe, "otorgarla"⟩,
  ⟨PescaAcuicultura.art60, [.hecho "licenciaDePesca"], .afirma, "unaPorEmbarcacionOUnidadDeEsfuerzo"⟩,
  ⟨PescaAcuicultura.art63, [.hecho "solicitudDeLicenciaDePesca", .maximo "diasParaResolver" 60], .afirma, "resolucionEnPlazo"⟩,
  ⟨PescaAcuicultura.art63, [.hecho "solicitudDeLicenciaDePesca", .minimo "diasParaResolver" 61, .negativo "resolucionNotificada"],
    .niega, "resolucionEnPlazo"⟩,
  ⟨PescaAcuicultura.art64, [.hecho "licenciaDePescaMedianaGrandeDeportivaTunidosOAcuiculturaComercial"], .requiere, "contratoAdministrativo"⟩,
  ⟨PescaAcuicultura.art65, [.hecho "licenciaPublicada", .maximo "mesesParaIniciarOperaciones" 12], .afirma, "inicioDeOperacionesEnPlazo"⟩,
  ⟨PescaAcuicultura.art65, [.hecho "licenciaPublicada", .minimo "mesesParaIniciarOperaciones" 13, .negativo "operacionesIniciadas"],
    .afirma, "cancelacionAutomaticaDeLaLicencia"⟩,
  ⟨PescaAcuicultura.art67, [.hecho "solicitudDeProrrogaDeLicencia", .minimo "diasSinResolucion" 61], .afirma, "licenciaTenidaPorProrrogada"⟩,
  ⟨PescaAcuicultura.art69, [.hecho "permisoDePescaArtesanalOPequenaEscala"], .afirma, "vigenciaDeCincoAnios"⟩,
  ⟨PescaAcuicultura.art71, [.hecho "solicitudDeProrrogaDePermiso", .minimo "diasSinResolucion" 61], .afirma, "permisoTenidoPorProrrogado"⟩,
  ⟨PescaAcuicultura.art74, [.hecho "concesionDePesca"], .obliga, "pagarCuotaPorDerechoDeAcceso"⟩,
  ⟨PescaAcuicultura.art75, [.hecho "pescaComercial"], .afirma, "cuotaSegunToneladaDeRegistroNetoPesqueONo"⟩,
  ⟨PescaAcuicultura.art76, [.hecho "cuotaDeAccesoImpaga"], .afirma, "multaIgualAlMontoNoPagado"⟩,
  ⟨PescaAcuicultura.art76, [.hecho "multaPorFaltaDePagoNotificada", .maximo "diasParaPagar" 30], .afirma, "pagoEnPlazo"⟩,
  ⟨PescaAcuicultura.art79, [.hecho "vedaImpuesta", .minimo "diasDeAnticipacionDeLaNotificacion" 30], .afirma, "notificacionEnPlazo"⟩,
  ⟨PescaAcuicultura.art79, [.hecho "emergenciaNacional"], .permite, "suspenderInmediatamenteLasActividadesPesqueras"⟩,
  ⟨PescaAcuicultura.art80, [.hecho "actividadPesqueraOAcuicola", .negativo "permisoOLicenciaVigente"], .prohibe, "realizarla"⟩,
  ⟨PescaAcuicultura.art80, [.hecho "extraccionDeRecursosPesquerosEnVedaReservaOAreaProtegida"], .prohibe, "realizarla"⟩,
  ⟨PescaAcuicultura.art80, [.hecho "pescaConMaterialesToxicosOExplosivos"], .prohibe, "realizarla"⟩,
  ⟨PescaAcuicultura.art81, [.hecho "contravencionDePrimeraVez", .intervalo "quetzalesDeMulta" 8000 80000], .afirma, "multaYDecomisoDeLoPescadoYDeLasArtes"⟩,
  ⟨PescaAcuicultura.art81, [.hecho "contravencionReincidente"], .afirma, "multaAumentadaEnCienPorCientoYSuspensionDeLaPesca"⟩,
  ⟨PescaAcuicultura.art82, [.hecho "multaImpuesta", .maximo "diasParaPagar" 30], .afirma, "pagoEnPlazo"⟩,
  ⟨PescaAcuicultura.art82, [.hecho "multaImpuesta", .hecho "incumplimientoDePago"], .permite, "suspenderLasOperacionesDelBarco"⟩,
  ⟨PescaAcuicultura.art82, [.hecho "multaImpuesta", .minimo "diasSinPago" 31], .permite, "cancelarLaLicencia"⟩,
  ⟨PescaAcuicultura.art87, [.hecho "concesionarioDeLicenciaOPermisoDePesca"], .obliga, "llevarABordoBitacoraYFichaTecnica"⟩,
  ⟨PescaAcuicultura.art89, [.hecho "embarcacionPesquera"], .requiere, "placaDeRegistroUnica"⟩
]

end Guatemala
