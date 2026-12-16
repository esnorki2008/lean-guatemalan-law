import Guatemala.Textos.OrganismoEjecutivo

namespace Guatemala

/- Lote 154: Ley del Organismo Ejecutivo (Decreto 114-97), arts. 1–51 seleccionados: Presidencia,
   Consejo de Ministros, ministerios y gobernadores departamentales. -/
def reglasLote154 : List Regla := [
  ⟨OrganismoEjecutivo.art2, [.hecho "organismoEjecutivo"], .afirma, "ejerceLaFuncionAdministrativaYFormulaLasPoliticasDeGobierno"⟩,
  ⟨OrganismoEjecutivo.art3, [.hecho "funcionDeGestionAdministrativaYSupervisionDeObras", .hecho "delegacionJuzgadaIdoneaPorElEjecutivo"], .permite, "delegarEnTercerasPersonas"⟩,
  ⟨OrganismoEjecutivo.art6, [.hecho "presidenteDeLaRepublica"], .afirma, "autoridadAdministrativaSuperiorDelOrganismoEjecutivo"⟩,
  ⟨OrganismoEjecutivo.art8, [.hecho "secretariaDeLaPresidencia"], .prohibe, "ejecutarProgramasOProyectosDeMinisterios"⟩,
  ⟨OrganismoEjecutivo.art9, [.hecho "secretarioGeneralDeLaPresidencia"], .requiere, "mismosRequisitosQueUnMinistro"⟩,
  ⟨OrganismoEjecutivo.art14, [.hecho "secretarioDeAsuntosAdministrativosYSeguridad"], .afirma, "mismasCalidadesQueUnMinistroYDerechoDeAntejuicio"⟩,
  ⟨OrganismoEjecutivo.art16, [.hecho "consejoDeMinistros"], .afirma, "presidenteConTodosLosMinistrosConvocados"⟩,
  ⟨OrganismoEjecutivo.art16, [.hecho "vicepresidenteEnElConsejoDeMinistros"], .afirma, "participaConVozYVoto"⟩,
  ⟨OrganismoEjecutivo.art16, [.hecho "decisionDelConsejoDeMinistros", .negativo "ministroConVotoAdversoConstado"], .afirma, "ministrosConcurrentesSolidariamenteResponsables"⟩,
  ⟨OrganismoEjecutivo.art16, [.hecho "ausenciaDelTitularDeUnMinisterioEnElConsejo"], .afirma, "comparecerUnViceministro"⟩,
  ⟨OrganismoEjecutivo.art18, [.hecho "gabineteEspecifico"], .afirma, "creadoPorAcuerdoGubernativo"⟩,
  ⟨OrganismoEjecutivo.art20, [.hecho "ministroDeEstado"], .afirma, "dependeDelPresidenteQuienLoNombraYRemueve"⟩,
  ⟨OrganismoEjecutivo.art21, [.hecho "ministrosDeEstado"], .afirma, "mismoNivelJerarquicoYPrerrogativas"⟩,
  ⟨OrganismoEjecutivo.art22, [.hecho "ministroFueraDelTerritorioOImposibilitado"], .afirma, "faltaTemporalSustituidoPorViceministroDeMayorAntiguedad"⟩,
  ⟨OrganismoEjecutivo.art23, [.hecho "ministro"], .afirma, "rectorDeLasPoliticasPublicasDeSuRamo"⟩,
  ⟨OrganismoEjecutivo.art25, [.hecho "unidadEspecialDeEjecucion"], .afirma, "creadaOSuprimidaPorAcuerdoMinisterial"⟩,
  ⟨OrganismoEjecutivo.art26, [.hecho "viceministro"], .afirma, "sustituyeAlMinistroEnFaltaTemporal"⟩,
  ⟨OrganismoEjecutivo.art41, [.hecho "gobiernoDeUnDepartamento"], .afirma, "aCargoDeUnGobernadorNombradoPorElPresidente"⟩,
  ⟨OrganismoEjecutivo.art42, [.hecho "gobernadorDepartamental", .minimo "anosDeDomicilioEnElDepartamento" 5], .requiere, "domiciliadoCincoAnosAntesDeSuDesignacion"⟩,
  ⟨OrganismoEjecutivo.art42, [.hecho "licenciaOVacanteDelGobernador"], .afirma, "asumeElGobernadorSuplente"⟩,
  ⟨OrganismoEjecutivo.art43, [.hecho "gobernadorDepartamental"], .afirma, "destituibleLibrementePorElPresidente"⟩,
  ⟨OrganismoEjecutivo.art44, [.hecho "competenciaDelGobernador"], .afirma, "limitadaAlDepartamentoASuCargo"⟩,
  ⟨OrganismoEjecutivo.art46, [.hecho "gobernadoresDepartamentales"], .afirma, "dependenDeLaPresidenciaPorConductoDelMinistroDeGobernacion"⟩,
  ⟨OrganismoEjecutivo.art49, [.hecho "ministerioDeEstado"], .obliga, "contarConReglamentoOrganicoInterno"⟩,
  ⟨OrganismoEjecutivo.art50, [.hecho "reglamentoOrganicoDeSecretariasDeLaPresidencia", .maximo "diasDeVigenciaDeLaLey" 90], .obliga, "titularesElaborarYProponerloAlPresidente"⟩,
  ⟨OrganismoEjecutivo.art51, [.hecho "iniciativasDeLeySobreFondosSociales", .maximo "diasDeVigenciaDeLaLey" 90], .obliga, "organismoEjecutivoEnviarlasAlCongreso"⟩,
  ⟨OrganismoEjecutivo.art51, [.hecho "fondoSocialQueNoDependeDeUnMinisterio"], .obliga, "presentarAnualmenteAlCongresoMemoriaDeLaboresYEjecucionPresupuestaria"⟩
]

end Guatemala
