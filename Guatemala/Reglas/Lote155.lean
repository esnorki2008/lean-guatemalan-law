import Guatemala.Textos.Turismo

namespace Guatemala

/- Lote 155: Ley Orgánica del INGUAT (Decreto 1701 y reformas), arts. 1–48 seleccionados: naturaleza,
   Junta Asesora, turistas, obligaciones, inversiones y sanciones. -/
def reglasLote155 : List Regla := [
  ⟨Turismo.art1, [.hecho "promocionDesarrolloEIncrementoDelTurismo"], .afirma, "interesNacionalYDirigidoPorElEstado"⟩,
  ⟨Turismo.art2, [.hecho "denominacionInguat"], .prohibe, "adoptarlaOtraEntidadPublicaOPrivada"⟩,
  ⟨Turismo.art3, [.hecho "institutoGuatemaltecoDeTurismo"], .afirma, "entidadEstatalDescentralizadaConPersonalidadJuridicaYPatrimonioPropio"⟩,
  ⟨Turismo.art6, [.hecho "inguat"], .afirma, "autoridadSuperiorEnMateriaDeTurismoYRepresentaAGuatemalaEnElExterior"⟩,
  ⟨Turismo.art10, [.hecho "integranteDeLaJuntaAsesoraDelSectorPrivado"], .afirma, "duraDosAnosEnSusFunciones"⟩,
  ⟨Turismo.art11, [.hecho "juntaAsesoraDeTurismo", .minimo "reunionesPorMes" 1], .obliga, "reunirse"⟩,
  ⟨Turismo.art11, [.hecho "juntaAsesoraDeTurismo"], .afirma, "resuelvePorMayoriaDeVotos"⟩,
  ⟨Turismo.art11, [.hecho "miembroDeLaJunta", .minimo "sesionesConsecutivasSinAsistir" 3, .negativo "causaJustificada"], .permite, "presidentePedirSuSustitucion"⟩,
  ⟨Turismo.art12, [.hecho "sesionDeLaJuntaAsesora"], .afirma, "laPresideElDirectorYEnSuAusenciaElSubdirector"⟩,
  ⟨Turismo.art15, [.hecho "reglamentoDelInguat"], .requiere, "aprobacionDelOrganismoEjecutivo"⟩,
  ⟨Turismo.art16, [.hecho "directorDelInguat"], .afirma, "nombradoPorElPresidenteDeLaRepublica"⟩,
  ⟨Turismo.art17, [.hecho "directorDelInguat"], .afirma, "representanteLegalYPresidenteDeLaJuntaAsesora"⟩,
  ⟨Turismo.art18, [.hecho "subdirectorDelInguat"], .afirma, "nombradoPorElPresidenteConLasMismasCalidadesQueElDirector"⟩,
  ⟨Turismo.art24, [.hecho "nacionalOExtranjeroQueSeTrasladaConFinesDeRecreoSaludEstudioOReligion"], .afirma, "turista"⟩,
  ⟨Turismo.art25, [.hecho "turista"], .afirma, "protegidoSinDistincionDeRazaSexoNacionalidadOReligion"⟩,
  ⟨Turismo.art26, [.hecho "turistaExtranjero"], .permite, "ingresarSoloConTarjetaDeTurismo"⟩,
  ⟨Turismo.art27, [.hecho "turistaExtranjero", .intervalo "mesesDePermanencia" 6 6], .derecho, "permanecerEnElPaisHastaSeisMeses"⟩,
  ⟨Turismo.art27, [.hecho "prorrogaDePermanencia", .minimo "diasDeAnticipacionDeLaSolicitud" 5], .requiere, "autorizacionDeMigracion"⟩,
  ⟨Turismo.art29, [.hecho "entidadTuristica"], .obliga, "inscribirseEnLosRegistrosDelInguat"⟩,
  ⟨Turismo.art34, [.hecho "quiebraOLiquidacionDeEmpresaBeneficiaria", .maximo "diasParaAvisarAlMinisterio" 30], .obliga, "liquidadorDarAvisoAlMinisterioDeEconomia"⟩,
  ⟨Turismo.art34, [.hecho "faltaDeAvisoEnTreintaDias", .minimo "diasSinAviso" 31], .afirma, "canceladasLasExoneraciones"⟩,
  ⟨Turismo.art36, [.hecho "terrenoAportadoPorElEstadoOMunicipalidad"], .obliga, "inversionistaGarantizarPorEscrituraPublica"⟩,
  ⟨Turismo.art39, [.hecho "bienesDelInguat"], .afirma, "seDedicanUnicamenteAFinesDelInstituto"⟩,
  ⟨Turismo.art40, [.hecho "gobernadoresYAlcaldes"], .afirma, "delegadosDepartamentalesDelInguat"⟩,
  ⟨Turismo.art41, [.hecho "infraccionALaLeyDeTurismo", .intervalo "quetzalesDeMultaMenor" 10 100], .afirma, "multaMenor"⟩,
  ⟨Turismo.art42, [.hecho "infraccionReportadaPorGobernadorOAlcalde"], .afirma, "directorImponeLaSancionConInformeCircunstanciado"⟩,
  ⟨Turismo.art43, [.hecho "reincidenciaEnLaMismaInfraccion", .maximo "mesesDesdeLaInfraccion" 12], .afirma, "sancionMayorEnLaEscala"⟩,
  ⟨Turismo.art44, [.hecho "productoDeLasMultas"], .afirma, "seSituaADisposicionDelInguat"⟩,
  ⟨Turismo.art47, [.hecho "ministerioYDependenciaPublica"], .obliga, "colaborarConElInguat"⟩,
  ⟨Turismo.art48, [.hecho "reglamentosDeLaLey"], .afirma, "losDictaElOrganismoEjecutivoPorElMinisterioDeEconomia"⟩
]

end Guatemala
