import Guatemala.Textos.Constitucion

namespace Guatemala

/- Lote 217: Constitución Política de la República, Organismo Judicial, administración
   territorial, Contraloría, presupuesto, Ejército, Ministerio Público, municipios, garantías
   y reformas constitucionales (arts. 210 a 281). Solo cifras, plazos y mandatos expresos. -/
def reglasLote217 : List Regla := [
  ⟨Constitucion.art210, [.hecho "juezOMagistrado", .negativo "causaYGarantiasPrevistasEnLaLey"], .prohibe, "separarloSuspenderloTrasladarloOJubilarlo"⟩,
  ⟨Constitucion.art211, [.hecho "proceso", .minimo "instancias" 3], .prohibe, "masDeDosInstancias"⟩,
  ⟨Constitucion.art211, [.hecho "juezQueEjercioJurisdiccionEnUnaInstancia"], .prohibe, "conocerDelMismoAsuntoEnLaOtraInstanciaOEnCasacion"⟩,
  ⟨Constitucion.art212, [.hecho "controversiaDeDerechoPrivadoEnQueActuaElEstadoOElMunicipio"], .afirma, "conocenLosTribunalesComunes"⟩,
  ⟨Constitucion.art213, [.hecho "presupuestoDelOrganismoJudicial", .minimo "porcentajeDelPresupuestoOrdinarioAsignado" 2], .afirma, "asignacionMinimaConforme"⟩,
  ⟨Constitucion.art214, [.hecho "corteSupremaDeJusticia", .intervalo "magistradosDeLaCorteSuprema" 13 13], .afirma, "integracionConTrecemagistrados"⟩,
  ⟨Constitucion.art215, [.hecho "magistradoDeLaCorteSupremaElectoPorElCongreso", .intervalo "anosDeLaCorteSuprema" 5 5], .afirma, "periodoDeCincoAnos"⟩,
  ⟨Constitucion.art216, [.hecho "candidatoAMagistradoDeLaCorteSuprema", .minimo "anosDeEdad" 40], .requiere, "periodoCompletoComoMagistradoODiezAnosComoAbogado"⟩,
  ⟨Constitucion.art217, [.hecho "candidatoAMagistradoDeLaCorteDeApelaciones", .minimo "anosDeEdad" 35], .requiere, "haberSidoJuezDePrimeraInstanciaOCincoAnosComoAbogado"⟩,
  ⟨Constitucion.art219, [.hecho "civil"], .prohibe, "serJuzgadoPorTribunalesMilitares"⟩,
  ⟨Constitucion.art220, [.hecho "procedimientoEconomicoCoactivo"], .prohibe, "recursoDeCasacion"⟩,
  ⟨Constitucion.art221, [.hecho "recursoAnteElTribunalContenciosoAdministrativo"], .exime, "pagoOCaucionPrevia"⟩,
  ⟨Constitucion.art227, [.hecho "gobernadorDepartamental", .minimo "anosDeDomicilioEnElDepartamento" 5], .requiere, "mismasCalidadesQueUnMinistro"⟩,
  ⟨Constitucion.art233, [.hecho "contralorGeneralDeCuentas", .intervalo "anosDelPeriodo" 4 4], .afirma, "periodoDeCuatroAnos"⟩,
  ⟨Constitucion.art233, [.hecho "contralorGeneralDeCuentasEnFunciones"], .obliga, "informarAlCongresoDosVecesAlAnoDeOficio"⟩,
  ⟨Constitucion.art234, [.hecho "candidatoAContralorGeneral", .minimo "anosDeEdad" 40, .minimo "anosDeEjercicioProfesional" 10], .requiere, "contadorPublicoYAuditorGuatemaltecoDeReconocidaHonorabilidad"⟩,
  ⟨Constitucion.art239, [.hecho "creacionDeImpuestoArbitrioOContribucionEspecial"], .afirma, "competenciaExclusivaDelCongreso"⟩,
  ⟨Constitucion.art240, [.hecho "leyQueImplicaInversionesYGastosDelEstado"], .requiere, "indicarLaFuenteDeLosFondos"⟩,
  ⟨Constitucion.art241, [.hecho "liquidacionDelPresupuestoAnual", .maximo "mesesParaSometerlaALaContraloria" 3], .obliga, "ministerioFormularYSometerlaALaContraloria"⟩,
  ⟨Constitucion.art241, [.hecho "liquidacionRecibidaPorLaContraloria", .maximo "mesesParaRendirInformeYDictamen" 2], .obliga, "contraloriaRendirInformeYDictamen"⟩,
  ⟨Constitucion.art243, [.hecho "tributoConfiscatorioODobleTributacionInterna"], .prohibe, "establecerlo"⟩,
  ⟨Constitucion.art244, [.hecho "ejercitoDeGuatemala"], .afirma, "profesionalApoliticoObedienteYNoDeliberante"⟩,
  ⟨Constitucion.art245, [.hecho "grupoArmadoNoRegulado"], .afirma, "punibleSuOrganizacionYFuncionamiento"⟩,
  ⟨Constitucion.art247, [.hecho "candidatoAOficialDelEjercito"], .requiere, "guatemaltecoDeOrigenSinNacionalidadExtranjeraAdoptada"⟩,
  ⟨Constitucion.art248, [.hecho "integranteDelEjercitoEnServicioActivo"], .prohibe, "ejercerElSufragioYElDerechoDePeticionPolitica"⟩,
  ⟨Constitucion.art249, [.hecho "emergenciaOCalamidadPublica"], .obliga, "ejercitoPrestarSuCooperacion"⟩,
  ⟨Constitucion.art251, [.hecho "fiscalGeneralDeLaRepublica"], .afirma, "ejerceLaAccionPenalPublica"⟩,
  ⟨Constitucion.art252, [.hecho "procuradorGeneralDeLaNacion"], .afirma, "representaAlEstadoYLoNombraElPresidente"⟩,
  ⟨Constitucion.art253, [.hecho "municipioDeLaRepublica"], .afirma, "institucionAutonoma"⟩,
  ⟨Constitucion.art254, [.hecho "concejoMunicipal", .intervalo "anosDelPeriodo" 4 4], .afirma, "periodoDeCuatroAnos"⟩,
  ⟨Constitucion.art257, [.hecho "asignacionParaMunicipalidades", .minimo "porcentajeDelPresupuestoOrdinario" 10], .afirma, "asignacionConforme"⟩,
  ⟨Constitucion.art257, [.hecho "asignacionParaMunicipalidades", .minimo "porcentajeDestinadoAProgramasYProyectos" 90], .afirma, "destinoConforme"⟩,
  ⟨Constitucion.art258, [.hecho "alcalde", .negativo "declaratoriaDeFormacionDeCausa", .negativo "flagranteDelito"], .prohibe, "detenerloOEnjuiciarlo"⟩,
  ⟨Constitucion.art261, [.hecho "organismoDelEstado"], .prohibe, "eximirDeTasasOArbitriosMunicipales"⟩,
  ⟨Constitucion.art263, [.hecho "personaIlegalmentePresaDetenidaOCohibidaDeSuLibertad"], .derecho, "exhibicionPersonalInmediata"⟩,
  ⟨Constitucion.art264, [.hecho "autoridadQueOcultaAlDetenidoONiegaPresentarlo"], .afirma, "incurreEnDelitoDePlagio"⟩,
  ⟨Constitucion.art265, [.hecho "actoResolucionDisposicionOLeyQueAmenazaORestringeDerechos"], .afirma, "procedeElAmparo"⟩,
  ⟨Constitucion.art266, [.hecho "parteEnProcesoAntesDeLaSentencia"], .permite, "plantearInconstitucionalidadDeLeyComoAccionExcepcionOIncidente"⟩,
  ⟨Constitucion.art267, [.hecho "accionContraLeyReglamentoODisposicionGeneralInconstitucional"], .afirma, "sePlanteaDirectamenteAnteLaCorteDeConstitucionalidad"⟩,
  ⟨Constitucion.art269, [.hecho "corteDeConstitucionalidad", .intervalo "magistradosTitulares" 5 5], .afirma, "integracionConCincoMagistrados"⟩,
  ⟨Constitucion.art269, [.hecho "inconstitucionalidadContraCorteSupremaCongresoPresidenteOVicepresidente", .intervalo "magistradosQueIntegranLaCorte" 7 7], .afirma, "integracionElevadaASiete"⟩,
  ⟨Constitucion.art270, [.hecho "candidatoAMagistradoDeLaCorteDeConstitucionalidad", .minimo "anosDeGraduacionProfesional" 15], .requiere, "guatemaltecoDeOrigenAbogadoColegiadoDeReconocidaHonorabilidad"⟩,
  ⟨Constitucion.art271, [.hecho "presidenciaDeLaCorteDeConstitucionalidad", .intervalo "anosDelPeriodo" 1 1], .afirma, "rotativaPorUnAno"⟩,
  ⟨Constitucion.art274, [.hecho "procuradorDeLosDerechosHumanos", .intervalo "anosDelPeriodo" 5 5], .afirma, "periodoDeCincoAnos"⟩,
  ⟨Constitucion.art277, [.hecho "peticionDelPuebloParaReformarLaConstitucion", .minimo "ciudadanosEmpadronadosQueLaSuscriben" 5000], .permite, "iniciativaDeReformaConstitucional"⟩,
  ⟨Constitucion.art277, [.hecho "iniciativaDeReformaConstitucionalPorDiezOMasDiputados", .minimo "diputadosQueLaPresentan" 10], .permite, "iniciativaDeReformaConstitucional"⟩,
  ⟨Constitucion.art278, [.hecho "reformaDeUnArticuloDelCapituloIDelTituloII", .minimo "votosDeDosTercerasPartesDeLosDiputados" 1], .requiere, "convocatoriaDeAsambleaNacionalConstituyente"⟩,
  ⟨Constitucion.art280, [.hecho "reformaConstitucionalPorElCongreso", .minimo "votosDeDosTercerasPartesDeLosDiputados" 1], .requiere, "ratificacionPorConsultaPopular"⟩,
  ⟨Constitucion.art281, [.hecho "reformaAlosArticulosNoReformables"], .prohibe, "reformarlos"⟩
]

end Guatemala
