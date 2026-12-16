import Guatemala.Textos.Forestal

namespace Guatemala

/- Lote 197: Ley Forestal (Decreto 101-96), artículos restantes con reglas explícitas:
   dietas, requisitos del Gerente, facultades del INAB, sanidad, repoblación, incentivos y penas. -/
def reglasLote197 : List Regla := [
  ⟨Forestal.art11, [.hecho "miembroDeJuntaDirectivaDelInab", .hecho "reunionAsistida"], .derecho, "dietaDeVeinteSalariosMinimosDiariosDelEmpleoDeMenorCuantia"⟩,
  ⟨Forestal.art11, [.hecho "diaConVariasReuniones"], .prohibe, "masDeUnaDietaEnElMismoDia"⟩,
  ⟨Forestal.art18, [.hecho "aspiranteAGerenteDelInab"], .requiere, "guatemaltecoDeReconocidaHonorabilidadEIdoneidad"⟩,
  ⟨Forestal.art18, [.hecho "aspiranteAGerenteDelInab", .minimo "anosDeExperienciaForestalOAdministracionPublica" 5], .requiere, "experienciaDeCincoAnosEnAdministracionDeEmpresasOProyectosForestales"⟩,
  ⟨Forestal.art18, [.hecho "subgerenteDelInab"], .requiere, "losMismosRequisitosDelGerente"⟩,
  ⟨Forestal.art25, [.hecho "inab"], .permite, "recibirDonacionesRealizarEmprYGestionesComercialesForestales"⟩,
  ⟨Forestal.art40, [.hecho "masaBoscosaAfectadaPorPlagasOEnfermedades"], .obliga, "inabAsistirAlPropietarioYEjecutarProgramasConUrgencia"⟩,
  ⟨Forestal.art42, [.hecho "propietarioQueNoEjecutaElPlanSanitario", .hecho "propietarioSinFondosSuficientes"], .afirma, "costoDeLasAccionesSanitariasSeCargaAlFondoForestalPrivativo"⟩,
  ⟨Forestal.art42, [.hecho "propietarioQueNoEjecutaElPlanSanitario", .negativo "propietarioSinFondosSuficientes"], .afirma, "costoALaCargaDelPropietarioConContabilidadDelInabComoTituloEjecutivo"⟩,
  ⟨Forestal.art45, [.hecho "tierraDeReservaNacionalConVocacionForestal"], .afirma, "soloParaAreasProtegidasYPlantacionYManejoDeBosques"⟩,
  ⟨Forestal.art58, [.hecho "municipalidad"], .obliga, "ejecutarSistemasDeVigilanciaContraAprovechamientosIlegales"⟩,
  ⟨Forestal.art58, [.hecho "licenciaOPlanDeManejoForestal"], .obliga, "inabEnviarCopiasALasMunicipalidadesRespectivas"⟩,
  ⟨Forestal.art60, [.hecho "productoForestalDanadoOTumbadoPorCausasNaturales", .hecho "autorizacionDelInabTrasInspeccionOcular"], .permite, "propietarioDelBosqueAprovecharlo"⟩,
  ⟨Forestal.art67, [.hecho "aprovechamientoForestalConformeALaLey"], .obliga, "repoblacionForestal"⟩,
  ⟨Forestal.art67, [.hecho "corteDeBosqueParaLineasDeTransmisionOleoductosOLotificaciones"], .obliga, "repoblacionForestal"⟩,
  ⟨Forestal.art67, [.hecho "corteOInundacionDeBosquePorObrasHidricas"], .obliga, "repoblacionForestal"⟩,
  ⟨Forestal.art71, [.hecho "propietarioQueReforestaTierraForestalSinBosque"], .derecho, "incentivosDelEstadoPorMedioDelInab"⟩,
  ⟨Forestal.art71, [.hecho "reforestacionDerivadaDeCompromisosDeLaLey"], .exime, "incentivosForestales"⟩,
  ⟨Forestal.art75, [.hecho "plantacionEstablecidaConCertificadoDelInab"], .afirma, "ministerioDeFinanzasPublicasPagaElIncentivoAlPropietario"⟩,
  ⟨Forestal.art75, [.hecho "solicitudDeCertificadoDelInab", .maximo "diasParaEntregarElCertificado" 30], .obliga, "inabEntregarElCertificadoAlBeneficiario"⟩,
  ⟨Forestal.art89, [.hecho "delitoForestal"], .afirma, "seAplicanLasPenasDelCodigoPenalYElCodigoProcesalPenal"⟩
]

end Guatemala
