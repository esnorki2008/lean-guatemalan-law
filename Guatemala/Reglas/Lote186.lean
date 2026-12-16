import Guatemala.Textos.OrganismoJudicial

namespace Guatemala

/- Lote 186: Ley del Organismo Judicial (Decreto 2-89), artículos restantes con reglas explícitas:
   normas generales, interpretación, parentesco, derecho internacional privado, cómputo de plazos,
   organización de los tribunales, resoluciones y disposiciones finales. -/
def reglasLote186 : List Regla := [
  ⟨OrganismoJudicial.art1, [.hecho "preceptoFundamentalDeLaLeyDelOrganismoJudicial"], .afirma, "normaGeneralDeAplicacionInterpretacionEIntegracionDelOrdenamiento"⟩,
  ⟨OrganismoJudicial.art5, [.hecho "personaNacionalOExtranjeraResidenteOEnTransito", .negativo "excepcionDelDerechoInternacional"], .afirma, "sujetaAlImperioDeLaLey"⟩,
  ⟨OrganismoJudicial.art10, [.hecho "interpretacionDeLaNorma"], .requiere, "sentidoPropioDeLasPalabrasContextoYDisposicionesConstitucionales"⟩,
  ⟨OrganismoJudicial.art10, [.hecho "pasajeObscuroDeLaLey"], .afirma, "seAclaraPorFinalidadHistoriaLeyesAnalogasYEquidad"⟩,
  ⟨OrganismoJudicial.art21, [.hecho "parentescoDeConsanguinidad", .maximo "gradoDeParentesco" 4], .afirma, "parentescoReconocidoPorLaLey"⟩,
  ⟨OrganismoJudicial.art21, [.hecho "parentescoDeAfinidad", .maximo "gradoDeParentesco" 2], .afirma, "parentescoReconocidoPorLaLey"⟩,
  ⟨OrganismoJudicial.art21, [.hecho "conyuges"], .afirma, "parientesQueNoFormanGrado"⟩,
  ⟨OrganismoJudicial.art25, [.hecho "calificacionDeLaInstitucionORelacionJuridica"], .afirma, "seRigePorLaLeyDelLugarDondeSeJuzga"⟩,
  ⟨OrganismoJudicial.art29, [.hecho "formalidadesIntrinsecasDeActosYNegocios"], .afirma, "seRigenPorLaLeyDelLugarDeCelebracion"⟩,
  ⟨OrganismoJudicial.art30, [.hecho "actoQueDebeCumplirseEnLugarDistintoAlDeCelebracion"], .afirma, "elCumplimientoSeRigePorLaLeyDelLugarDeEjecucion"⟩,
  ⟨OrganismoJudicial.art33, [.hecho "competenciaProcesoYMedidasCautelaresRespectoDeExtranjerosSinDomicilio"], .afirma, "seRigenPorLaLeyDelLugarDondeSeEjercitaLaAccion"⟩,
  ⟨OrganismoJudicial.art44, [.hecho "leySentenciaODocumentoExtranjeroQueMenoscabaLaSoberaniaOContradiceLaConstitucion"], .afirma, "sinValidezNiEfectoEnGuatemala"⟩,
  ⟨OrganismoJudicial.art46, [.hecho "plazoFijadoPorHoras"], .afirma, "seComputaPorLas24HorasDelDiaDesdeLaUltimaNotificacion"⟩,
  ⟨OrganismoJudicial.art71, [.hecho "magistradoJuezOFuncionarioJudicial", .negativo "sucesorPresentado"], .prohibe, "dejarSuCargoAunConRenunciaAdmitida"⟩,
  ⟨OrganismoJudicial.art72, [.hecho "juezColegiado"], .permite, "haceProposicionesPorEscritoAlTribunal"⟩,
  ⟨OrganismoJudicial.art76, [.hecho "corteSupremaDeJusticia"], .afirma, "seOrganizaEnCamarasConPresidenteYVocales"⟩,
  ⟨OrganismoJudicial.art76, [.hecho "empateEnCamaraDeLaCorteSuprema"], .afirma, "elPresidenteDeLaCorteSeIntegraALaCamara"⟩,
  ⟨OrganismoJudicial.art77, [.hecho "impedimentoOAusenciaDeMagistradoDeLaCorteEnPleno"], .afirma, "sellamaAPresidentesDeSalasDeApelaciones"⟩,
  ⟨OrganismoJudicial.art89, [.hecho "presidenteDeSalaOTribunalColegiado"], .afirma, "autoridadSuperiorDelTribunal"⟩,
  ⟨OrganismoJudicial.art90, [.hecho "ausenciaTemporalDeMagistradoPropietario"], .afirma, "sellamaASuplente"⟩,
  ⟨OrganismoJudicial.art90, [.hecho "muerteImpedimentoAbsolutoORenunciaDeMagistrado"], .afirma, "elCongresoEligeAQuienCompletaElPeriodo"⟩,
  ⟨OrganismoJudicial.art103, [.hecho "corteSupremaLoConsideraNecesario"], .permite, "juecesDePazEjercerEnFormaItinerante"⟩,
  ⟨OrganismoJudicial.art104, [.hecho "juezDePaz"], .afirma, "jurisdiccionDentroDelTerritorioDeSuNombramiento"⟩,
  ⟨OrganismoJudicial.art141, [.hecho "determinacionDeTramite"], .afirma, "decreto"⟩,
  ⟨OrganismoJudicial.art141, [.hecho "resolucionQueDecideIncidenteOMateriaQueNoEsDeTramite"], .afirma, "auto"⟩,
  ⟨OrganismoJudicial.art141, [.hecho "resolucionQueDecideElAsuntoPrincipalDespuesDeLosTramites"], .afirma, "sentencia"⟩,
  ⟨OrganismoJudicial.art141, [.hecho "auto"], .requiere, "razonarseDebidamente"⟩,
  ⟨OrganismoJudicial.art172, [.hecho "copiaCertificada"], .requiere, "autenticidadCertificadaPorElSecretarioYValorDelPapelODeLosTimbres"⟩
]

end Guatemala
