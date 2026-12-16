import Guatemala.Textos.Vivienda

namespace Guatemala

/- Lote 144: Ley de Vivienda (Decreto 9-2012), arts. 1–78 seleccionados: derecho a la vivienda,
   CONAVI, ente rector, FOPAVI, créditos y adjudicación de inmuebles. -/
def reglasLote144 : List Regla := [
  ⟨Vivienda.art3, [.hecho "principiosDeLaLeyDeVivienda"], .afirma, "ordenPublicoGarantiasMinimasEIrrenunciables"⟩,
  ⟨Vivienda.art4, [.hecho "interpretacionDeLaLeyDeVivienda"], .requiere, "armoniaConLaConstitucion"⟩,
  ⟨Vivienda.art5, [.hecho "aplicacionDeLaLeyDeVivienda"], .afirma, "correspondeAlOrganismoEjecutivoPorMedioDelEnteRector"⟩,
  ⟨Vivienda.art6, [.hecho "familiaGuatemalteca"], .derecho, "viviendaDignaAdecuadaYSaludable"⟩,
  ⟨Vivienda.art9, [.hecho "consejoNacionalParaLaVivienda"], .afirma, "organoDeliberativoConsultivoYAsesorDelEnteRector"⟩,
  ⟨Vivienda.art10, [.hecho "consejoNacionalParaLaVivienda"], .afirma, "presididoPorLaVicepresidenciaDeLaRepublicaYElEnteRectorEsSecretario"⟩,
  ⟨Vivienda.art12, [.hecho "modificacionDelReglamentoInternoDeConavi"], .requiere, "votoFavorableDeLasDosTercerasPartesDeSusMiembros"⟩,
  ⟨Vivienda.art12, [.hecho "reglamentoInternoDeConavi"], .requiere, "aprobacionFinalDelEnteRector"⟩,
  ⟨Vivienda.art18, [.hecho "reunionAnualDeConsejosDepartamentales"], .afirma, "seConvocaEnElMesDeNoviembreDeCadaAno"⟩,
  ⟨Vivienda.art25, [.hecho "planProgramaOProyectoDeViviendaDePersonaOInstitucion"], .requiere, "adecuarseALaLeyDeVivienda"⟩,
  ⟨Vivienda.art26, [.hecho "desarrolloHabitacional"], .requiere, "planificacionAdecuada"⟩,
  ⟨Vivienda.art29, [.hecho "proyectoDeUrbanizacionODeVivienda"], .requiere, "cumplirNormasDeOrdenamientoTerritorialMunicipal"⟩,
  ⟨Vivienda.art31, [.hecho "proyectoHabitacional"], .requiere, "dictamenDeHabitabilidadYEstudioDeImpactoAmbiental"⟩,
  ⟨Vivienda.art33, [.hecho "proyectoHabitacionalNuevoOExistente"], .requiere, "serviciosBasicos"⟩,
  ⟨Vivienda.art48, [.hecho "inversionEstatalEnVivienda"], .requiere, "eficienciaYTransparencia"⟩,
  ⟨Vivienda.art49, [.hecho "creditoParaVivienda"], .requiere, "plazosYCondicionesSegunLaCapacidadDePagoDelDeudor"⟩,
  ⟨Vivienda.art52, [.hecho "creditoHipotecarioParaViviendaDeFamiliasDeMenoresIngresos"], .permite, "garantizarsePorElFhaOCompaniaAseguradora"⟩,
  ⟨Vivienda.art52, [.hecho "creditoGarantizadoPorAseguradora"], .niega, "garantiaIlimitadaDelEstado"⟩,
  ⟨Vivienda.art55, [.hecho "fondoParaLaVivienda"], .afirma, "institucionFinancieraDeSegundoPisoAdscritaAlEnteRector"⟩,
  ⟨Vivienda.art57, [.hecho "organizacionDelFopavi"], .afirma, "juntaDirectivaDireccionEjecutivaYUnidadesAdministrativas"⟩,
  ⟨Vivienda.art59, [.hecho "representanteDeEntidadNoDelOrganismoEjecutivoEnLaJuntaDelFopavi"], .afirma, "duraDosAnosConReeleccion"⟩,
  ⟨Vivienda.art59, [.hecho "juntaDirectivaDelFopavi"], .afirma, "laPresideElEnteRector"⟩,
  ⟨Vivienda.art61, [.hecho "operacionesDelFopavi"], .afirma, "fiscalizadasPorLaContraloriaGeneralDeCuentas"⟩,
  ⟨Vivienda.art63, [.hecho "entidadIntermediariaDelFopavi"], .requiere, "legalmenteConstituidaYConResponsabilidadYCapacidad"⟩,
  ⟨Vivienda.art65, [.hecho "recursosProporcionadosPorElFopavi"], .requiere, "destinarseExclusivamenteAViviendaDignaAdecuadaYSaludable"⟩,
  ⟨Vivienda.art67, [.hecho "institucionesDelEstado"], .obliga, "apoyarProgramasDeViviendaDelFopavi"⟩,
  ⟨Vivienda.art69, [.hecho "funcionarioQueUsaIndebidamenteSuPosicionEnProgramasDeVivienda"], .afirma, "sancionadoConResponsabilidadesAdministrativasCivilesYPenales"⟩
]

end Guatemala
