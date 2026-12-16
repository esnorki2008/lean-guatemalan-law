import Guatemala.Textos.Ninez

namespace Guatemala

/- Lote 173: Ley PINA (Decreto 27-2003), artículos de los Libros I–III con reglas explícitas:
   derechos, políticas, órganos, competencia territorial y proceso de adolescentes en conflicto
   con la ley penal. -/
def reglasLote173 : List Regla := [
  ⟨Ninez.art4, [.hecho "familia"], .obliga, "estadoProtegerlaJuridicaYSocialmente"⟩,
  ⟨Ninez.art12, [.hecho "ninoNinaOAdolescente"], .derecho, "libertad"⟩,
  ⟨Ninez.art15, [.hecho "ninoNinaOAdolescente"], .derecho, "respetoALaIntegridadFisicaPsiquicaMoralYEspiritual"⟩,
  ⟨Ninez.art16, [.hecho "ninoNinaOAdolescente"], .derecho, "dignidadYProteccionContraTratoInhumanoYDegradante"⟩,
  ⟨Ninez.art20, [.hecho "ninoSeparadoDeSusPadres"], .obliga, "estadoApoyarProgramasDeLocalizacionFamiliar"⟩,
  ⟨Ninez.art22, [.hecho "adopcion"], .requiere, "interesSuperiorDelNino"⟩,
  ⟨Ninez.art24, [.hecho "ninoAdoptadoEnOtroPais"], .derecho, "mismosDerechosYNormasEquivalentesALasNacionales"⟩,
  ⟨Ninez.art25, [.hecho "ninoNinaOAdolescente"], .derecho, "nivelDeVidaAdecuadoYSalud"⟩,
  ⟨Ninez.art49, [.hecho "discapacidadEnNinos"], .obliga, "estadoPromoverProgramasDePrevencionDeteccionYReferencia"⟩,
  ⟨Ninez.art54, [.hecho "ninoNinaOAdolescente"], .derecho, "proteccionContraAbusoFisicoPsicologicoYSexual"⟩,
  ⟨Ninez.art61, [.hecho "espectaculoOProgramaDeMedioDeComunicacion"], .obliga, "estadoClasificarloYSupervisarlo"⟩,
  ⟨Ninez.art67, [.hecho "adolescenteTrabajador"], .derecho, "proteccionDeLaConstitucionElCodigoDeTrabajoYLosTratados"⟩,
  ⟨Ninez.art68, [.hecho "formacionTecnicoProfesionalSegunLaLegislacionEducativa"], .afirma, "aprendizaje"⟩,
  ⟨Ninez.art74, [.hecho "adolescenteTrabajador"], .derecho, "profesionalizacionYProteccionEnElTrabajo"⟩,
  ⟨Ninez.art78, [.hecho "padreTutorOResponsable"], .obliga, "brindarAfectoYRecursosMaterialesAlNino"⟩,
  ⟨Ninez.art85, [.hecho "comisionNacionalDeLaNinezYAdolescencia"], .afirma, "responsableDeFormularLasPoliticasDeProteccionIntegral"⟩,
  ⟨Ninez.art86, [.hecho "comisionNacionalDeLaNinez"], .afirma, "integradaParitariamentePorEstadoYOrganizacionesNoGubernamentales"⟩,
  ⟨Ninez.art89, [.hecho "comisionNacionalDeLaNinez"], .afirma, "contaraConUnaSecretariaEjecutiva"⟩,
  ⟨Ninez.art94, [.hecho "ministerioDeTrabajo"], .afirma, "unidadDeProteccionALaAdolescenciaTrabajadora"⟩,
  ⟨Ninez.art98, [.hecho "ninezYAdolescencia"], .afirma, "juzgadosDeLaNinezDeAdolescentesEnConflictoYDeControlDeEjecucion"⟩,
  ⟨Ninez.art99, [.hecho "tribunalDeNinezYAdolescenciaYDeAdolescentesEnConflicto"], .afirma, "jurisdiccionEspecializada"⟩,
  ⟨Ninez.art101, [.hecho "ninoConDerechosAmenazadosConPadres"], .afirma, "competenteElJuezDelDomicilioDeLosPadres"⟩,
  ⟨Ninez.art101, [.hecho "ninoConDerechosAmenazadosSinPadres"], .afirma, "competenteElJuezDelLugarDondeSeEncuentraElNino"⟩,
  ⟨Ninez.art101, [.hecho "adolescenteEnConflictoConLaLey"], .afirma, "competenteElJuezDelLugarDondeSeCometioElHecho"⟩,
  ⟨Ninez.art111, [.hecho "aplicacionDeMedidas"], .requiere, "considerarLasNecesidadesDelAfectadoYElFortalecimientoDeVinculosFamiliares"⟩,
  ⟨Ninez.art135, [.hecho "hechoPunibleCometidoEnElTerritorio"], .afirma, "sujetoALaLeyPINA"⟩,
  ⟨Ninez.art139, [.hecho "procesoDeAdolescentes"], .afirma, "principiosProteccionIntegralInteresSuperiorYReinsercion"⟩,
  ⟨Ninez.art143, [.hecho "adolescenteEnProceso"], .derecho, "igualdadYNoDiscriminacion"⟩,
  ⟨Ninez.art148, [.hecho "adolescenteEnProceso"], .derecho, "debidoProceso"⟩,
  ⟨Ninez.art156, [.hecho "adolescenteEnProceso"], .derecho, "serOidoAportarPruebasInterrogarTestigosYRefutar"⟩,
  ⟨Ninez.art161, [.hecho "adolescenteAQuienSeAtribuyeTransgresion"], .derecho, "serRepresentadoYOidoEnSuDefensa"⟩,
  ⟨Ninez.art165, [.hecho "ofendidoPorDelitoDeAccionPrivada"], .permite, "denunciarDirectamenteAnteElJuezDeAdolescentes"⟩,
  ⟨Ninez.art168, [.hecho "ministerioPublico"], .obliga, "solicitarAnteLosJuzgadosDeAdolescentesLaAplicacionDeLaLey"⟩,
  ⟨Ninez.art170, [.hecho "policiaNacionalCivil"], .obliga, "auxiliarAlMinisterioPublicoYALosTribunalesDeAdolescentes"⟩,
  ⟨Ninez.art175, [.hecho "actuacionesRemitidasPorIncompetencia"], .afirma, "validasEnCadaProceso"⟩,
  ⟨Ninez.art183, [.hecho "internamientoProvisionalDeAdolescente"], .obliga, "tramitacionDeMaximaPrioridad"⟩,
  ⟨Ninez.art184, [.hecho "cumplimientoDelActaDeConciliacion"], .afirma, "terminacionAnticipadaDelProceso"⟩,
  ⟨Ninez.art191, [.hecho "conciliacionConAdolescente"], .afirma, "representantesLegalesSeObligaSolidariamenteConElAdolescente"⟩,
  ⟨Ninez.art196, [.hecho "adolescenteEnLibertadProvisional"], .obliga, "presentarseCuantasVecesSeaSolicitado"⟩,
  ⟨Ninez.art198, [.hecho "investigacionDeAdolescente"], .afirma, "seIniciaDeOficioOPorDenuncia"⟩,
  ⟨Ninez.art203, [.hecho "agotadaLaAveriguacion"], .obliga, "ministerioPublicoSolicitarSobreseimientoClausuraArchivoOAcusacion"⟩,
  ⟨Ninez.art213, [.hecho "debateDeAdolescentes"], .afirma, "reservado"⟩,
  ⟨Ninez.art213, [.hecho "debateDeAdolescentes"], .afirma, "adolescenteUbicadoAlLadoDeSuDefensa"⟩,
  ⟨Ninez.art218, [.hecho "probadaLaExistenciaDelHechoYLaParticipacionDelAdolescente"], .afirma, "juezLoDeclaraEnLaPrimeraEtapaDelDebate"⟩,
  ⟨Ninez.art222, [.hecho "sancionDePrivacionDeLibertad"], .requiere, "fundamentacionYUltimoRecurso"⟩,
  ⟨Ninez.art229, [.hecho "recursoDeReposicion"], .afirma, "tramitadoSegunElCodigoProcesalPenal"⟩,
  ⟨Ninez.art235, [.hecho "recursoDeCasacionDeAdolescente"], .afirma, "competenteLaCorteSupremaComoTribunalDeCasacion"⟩,
  ⟨Ninez.art236, [.hecho "recursoDeRevisionDeAdolescente"], .afirma, "competenteElTribunalDeCasacion"⟩
]

end Guatemala
