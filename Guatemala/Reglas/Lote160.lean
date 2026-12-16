import Guatemala.Textos.EscuelasNormales

namespace Guatemala

/- Lote 160: Ley de Escuelas e Institutos Normales con Especialidades (Decreto 4-2026), arts. 1–47
   seleccionados: rectoría, Junta Directiva, duración de la carrera, ingreso y reglamento. -/
def reglasLote160 : List Regla := [
  ⟨EscuelasNormales.art1, [.hecho "escuelasEInstitutosNormalesConEspecialidades"], .afirma, "podranSerPublicasPrivadasOPorCooperativa"⟩,
  ⟨EscuelasNormales.art2, [.hecho "formacionDeDocentesEnEscuelasNormales"], .afirma, "interesNacional"⟩,
  ⟨EscuelasNormales.art6, [.hecho "ministerioDeEducacion"], .afirma, "enteRectorDeLasEscuelasNormales"⟩,
  ⟨EscuelasNormales.art7, [.hecho "escuelaNormalPublicaPrivadaOCooperativa"], .afirma, "institucionConPersonalidadJuridica"⟩,
  ⟨EscuelasNormales.art7, [.hecho "proyectoEducativoInstitucional"], .requiere, "acuerdoMinisterialDeAprobacion"⟩,
  ⟨EscuelasNormales.art9, [.hecho "escuelaNormalConEspecialidades"], .requiere, "juntaDirectivaConsejoAcademicoConsejoDeInvestigacionYDepartamentoDePsicologia"⟩,
  ⟨EscuelasNormales.art10, [.hecho "juntaDirectivaDeEscuelaNormal"], .afirma, "organoSuperiorDeLaEscuela"⟩,
  ⟨EscuelasNormales.art10, [.hecho "miembroNoNatoDeLaJuntaDirectiva", .intervalo "anosDePeriodo" 2 2], .afirma, "nombradoPorDosAnos"⟩,
  ⟨EscuelasNormales.art10, [.hecho "decisionDeLaJuntaDirectiva", .minimo "votosFavorables" 5], .requiere, "votoFavorableDeAlMenosCincoIntegrantes"⟩,
  ⟨EscuelasNormales.art10, [.hecho "empateEnLaVotacionDeLaJunta"], .afirma, "presidenteTieneDobleVoto"⟩,
  ⟨EscuelasNormales.art11, [.hecho "presidenciaDeLaJuntaDirectiva", .intervalo "anosDePeriodo" 2 2], .afirma, "rotativaEntreDirectorYSubdirectores"⟩,
  ⟨EscuelasNormales.art12, [.hecho "reglamentoInternoDeLaEscuela", .maximo "anosEntreRevisiones" 4], .obliga, "revisarloOActualizarlo"⟩,
  ⟨EscuelasNormales.art12, [.hecho "anteproyectoDePresupuestoAnual"], .obliga, "juntaDirectivaAprobarloEnMarzo"⟩,
  ⟨EscuelasNormales.art17, [.hecho "escuelaNormalConEspecialidades"], .obliga, "contarConProfesionalesDePsicologiaYTrabajoSocial"⟩,
  ⟨EscuelasNormales.art19, [.hecho "estructuraAdministrativaDeLaEscuela"], .requiere, "directorSubdirectorAdministrativoYSubdirectorTecnico"⟩,
  ⟨EscuelasNormales.art20, [.hecho "carreraDeMagisterio", .intervalo "anosDeConocimientosComunes" 2 2], .afirma, "primeraEtapaDeDosAnos"⟩,
  ⟨EscuelasNormales.art20, [.hecho "carreraDeMagisterio", .intervalo "anosDeEspecializacion" 2 2], .afirma, "segundaEtapaDeDosAnosDeEspecializacion"⟩,
  ⟨EscuelasNormales.art21, [.hecho "diasEfectivosDeClaseAnuales", .minimo "diasEfectivosDeClase" 210], .afirma, "cumpleElMinimoLegal"⟩,
  ⟨EscuelasNormales.art23, [.hecho "aspiranteALaCarreraNormalista"], .requiere, "cicloDeEducacionBasicaAprobado"⟩,
  ⟨EscuelasNormales.art23, [.hecho "aspiranteALaCarreraNormalista", .minimo "notaDeCompetencias" 75], .derecho, "ingresarSinCursoPropedeutico"⟩,
  ⟨EscuelasNormales.art23, [.hecho "aspiranteALaCarreraNormalista", .maximo "notaDeCompetencias" 74], .obliga, "cursoPropedeuticoEnOctubreNoviembreYDiciembre"⟩,
  ⟨EscuelasNormales.art26, [.hecho "subdirectorTecnicoPedagogico"], .requiere, "especializacionOLicenciaturaEnPedagogia"⟩,
  ⟨EscuelasNormales.art27, [.hecho "subdirectorAdministrativo"], .requiere, "especializacionOLicenciaturaEnAdministracionEducativa"⟩,
  ⟨EscuelasNormales.art28, [.hecho "coordinadorDeArea"], .requiere, "tituloDeEspecializacionEnElAreaQueCoordina"⟩,
  ⟨EscuelasNormales.art31, [.hecho "personalDocenteDeEscuelasNormales"], .afirma, "conservaSusDerechosAdquiridos"⟩,
  ⟨EscuelasNormales.art32, [.hecho "jornadaDeDocentesDeEscuelasNormalesPublicas"], .obliga, "cumplirseEnSuTotalidadDentroDelCentroEducativo"⟩,
  ⟨EscuelasNormales.art33, [.hecho "salarioDeDocentesNormalistasPublicos"], .afirma, "loDeterminaElOrganismoEjecutivo"⟩,
  ⟨EscuelasNormales.art36, [.hecho "proyectoEducativoInstitucional"], .obliga, "elaborarloCadaEscuelaNormal"⟩,
  ⟨EscuelasNormales.art39, [.hecho "estudianteQueApruebaLaCarreraDeMagisterio"], .derecho, "tituloDeMaestroDeEducacionPrimariaConEspecialidad"⟩,
  ⟨EscuelasNormales.art41, [.hecho "ministerioDeEducacion"], .obliga, "reabrirLosCodigosDeLasEscuelasNormales"⟩,
  ⟨EscuelasNormales.art45, [.hecho "leyDeEscuelasNormales"], .afirma, "prevaleceSobreLeyesGenerales"⟩,
  ⟨EscuelasNormales.art47, [.hecho "reglamentoDeLaLey", .maximo "mesesDesdeLaVigencia" 3], .obliga, "organismoEjecutivoEmitirlo"⟩
]

end Guatemala
