import Guatemala.Textos.TransitoCompilado

namespace Guatemala

/- Lote 244. Reglamento de Tránsito, copia compilada. Organización, equipo y circulación.
   Se conservan los identificadores documentales del catálogo. -/
def reglasLote244 : List Regla := [
  ⟨TransitoCompilado.art1, [.hecho "departamentoTransitoPNC"], .afirma, "incluyeJefaturaSubjefaturaYSecretariaGeneral"⟩,
  ⟨TransitoCompilado.art2, [.hecho "necesidadesDelServicio", .hecho "acuerdoDelMinisterioDeGobernacion"], .permite, "crearOSuprimirDependenciasDeTransito"⟩,
  ⟨TransitoCompilado.art3, [.hecho "nombramientoDeJefeOSubjefeDeTransitoPorMinistroDeGobernacion"], .requiere, "propuestaDelDirectorGeneralPNC"⟩,
  ⟨TransitoCompilado.art4, [.hecho "jefeDepartamentoTransito"], .obliga, "formularReglamentoOrganicoInternoEnNoventaDiasDesdeVigencia"⟩,
  ⟨TransitoCompilado.art6, [.hecho "transitoPeatonalEnViaPublicaNacional"], .afirma, "sujetoAlReglamentoDeTransito"⟩,
  ⟨TransitoCompilado.art7, [.hecho "territorioNacionalEnReglamentoDeTransito"], .afirma, "republicaDeGuatemala"⟩,
  ⟨TransitoCompilado.art8, [.hecho "usoDeAprendizaje"], .afirma, "categoriaPorUsoDeVehiculo"⟩,
  ⟨TransitoCompilado.art9, [.hecho "automovil", .maximo "pesoBrutoMaximoKg" 3500], .afirma, "vehiculoLigero"⟩,
  ⟨TransitoCompilado.art10, [.hecho "vehiculoEnViaPublica"], .requiere, "tarjetaDeCirculacionOFotocopiaAutenticada"⟩,
  ⟨TransitoCompilado.art11, [.hecho "vehiculoEnViaPublica"], .obliga, "mantenerEquipoBasicoEnOptimasCondiciones"⟩,
  ⟨TransitoCompilado.art12, [.hecho "bicicletaEnViaPublica", .hecho "usoRequiereAlumbrado"], .requiere, "luzBlancaDelanteraDeUnaIntensidad"⟩,
  ⟨TransitoCompilado.art13, [.hecho "motocicletaOMotobicicletaEnViaPublica"], .requiere, "lucesAltaYBajaDelanterasYDePosicionTrasera"⟩,
  ⟨TransitoCompilado.art14, [.hecho "vehiculoAutomotorEnViaPublica"], .requiere, "bocina"⟩,
  ⟨TransitoCompilado.art15, [.hecho "vehiculoPesadoEnViaPublica"], .requiere, "cintasReflectivasLateralesYPosteriores"⟩,
  ⟨TransitoCompilado.art16, [.hecho "remolqueEnViaPublica"], .requiere, "dispositivosReflejantesLateralesYPosteriores"⟩,
  ⟨TransitoCompilado.art17, [.hecho "vehiculoEnViaPublica"], .requiere, "cumplimientoDelAcuerdo1084_92ConCargaYSalientes"⟩,
  ⟨TransitoCompilado.art18, [.hecho "vehiculoAutomotorEnViaPublica"], .requiere, "llantasEnCondicionesDeSeguridad"⟩,
  ⟨TransitoCompilado.art19, [.hecho "cartelOpacoEnParabrisasQueImpideVerDesdeInterior"], .prohibe, "circularEnViaPublica"⟩,
  ⟨TransitoCompilado.art20, [.hecho "vehiculoAutomotor", .negativo "vehiculoPolicialDeEmergenciaOMantenimientoVialOUrbano"], .prohibe, "instalarTorretasDeColores"⟩,
  ⟨TransitoCompilado.art21, [.hecho "automotorConVolanteALaDerecha", .negativo "autorizacionEspecialDepartamentoTransito"], .prohibe, "circularEnViaPublica"⟩,
  ⟨TransitoCompilado.art23, [.hecho "licenciaTipoAVigente", .minimo "pesoBrutoMaximoKg" 3501], .afirma, "habilitacionParaTransporteDeCarga"⟩,
  ⟨TransitoCompilado.art24, [.hecho "titularLicenciaExtranjera", .hecho "residenteEnGuatemala"], .obliga, "traspasarALicenciaNacionalDelMismoTipoOInferior"⟩,
  ⟨TransitoCompilado.art27, [.hecho "escuelaAutorizadaDeAprendizajeDeTransito"], .afirma, "habilitadaParaCapacitarAspirantesALicencia"⟩,
  ⟨TransitoCompilado.art28, [.hecho "fijacionDeRecorridosEnPruebasDeTransito"], .afirma, "competenciaDelDepartamentoDeTransito"⟩,
  ⟨TransitoCompilado.art29, [.hecho "renovacionOReposicionDeLicencia"], .requiere, "presentacionPersonal"⟩,
  ⟨TransitoCompilado.art31, [.hecho "aprendizajePorAcompanante"], .requiere, "licenciaYAutorizacionDelDepartamentoParaAcompanante"⟩,
  ⟨TransitoCompilado.art33, [.hecho "solicitudDePermisoDeAprendizaje"], .requiere, "identificarEscuelaOAcompanante"⟩,
  ⟨TransitoCompilado.art35, [.hecho "acompananteDeAprendizDeConduccion"], .prohibe, "acompanarSimultaneamenteAMasDeUnAprendiz"⟩,
  ⟨TransitoCompilado.art36, [.hecho "vehiculoDeAprendizaje"], .requiere, "cumplirTambienTituloIIDelReglamento"⟩,
  ⟨TransitoCompilado.art38, [.hecho "incumplimientoNormasDeAprendizajeDelCapitulo"], .afirma, "revocacionInmediataDePermisoDeAprendizaje"⟩,
  ⟨TransitoCompilado.art39, [.hecho "usuarioViaPublica"], .prohibe, "entorpecerCirculacionOCausarPeligroODanos"⟩,
  ⟨TransitoCompilado.art40, [.hecho "conductorEnViaPublica"], .obliga, "conducirConDiligenciaYPrecaucion"⟩,
  ⟨TransitoCompilado.art41, [.hecho "usuarioViaPublica"], .prohibe, "abandonarObjetosQueObstaculicenCirculacion"⟩,
  ⟨TransitoCompilado.art42, [.hecho "vehiculoEnViaPublica"], .prohibe, "emitirPerturbacionesElectromagneticas"⟩,
  ⟨TransitoCompilado.art43, [.hecho "automotorConEscapeLibre"], .prohibe, "circularEnViaPublica"⟩,
  ⟨TransitoCompilado.art44, [.hecho "conductorEnViaPublica"], .prohibe, "producirRuidoEstridenteInnecesarioConBocina"⟩,
  ⟨TransitoCompilado.art45, [.hecho "autoridadCompetente", .hecho "coordinacionConConama", .hecho "cumplimientoCriteriosReglamentariosPorContaminacion"], .permite, "restringirCirculacionAutomotorPorContaminacion"⟩,
  ⟨TransitoCompilado.art49, [.hecho "vehiculoConCarga"], .prohibe, "excederDimensionesDelAcuerdo1084_92"⟩,
  ⟨TransitoCompilado.art50, [.hecho "transporteDeCargaEnVehiculo"], .obliga, "disponerCargaSinComprometerEstabilidadDelVehiculo"⟩,
  ⟨TransitoCompilado.art51, [.hecho "cargaIndivisibleQueExcedeDimensionesEnPlanta"], .requiere, "cumplimientoAcuerdo1084_92"⟩,
  ⟨TransitoCompilado.art52, [.hecho "cargaSobresaliente", .hecho "circulacionDiurna"], .obliga, "senalizarCadaParteSobresalienteConBanderaRoja"⟩,
  ⟨TransitoCompilado.art53, [.hecho "pasoDeGanadoPorViaPublica"], .requiere, "custodiaPorUnaPersona"⟩,
  ⟨TransitoCompilado.art54, [.hecho "pasoDeGanadoPorViaPublica"], .obliga, "guiarAnimalesPorPersonaCapazDeDominarlos"⟩,
  ⟨TransitoCompilado.art55, [.hecho "autopistaOViaRapida"], .prohibe, "pasoDeAnimales"⟩,
  ⟨TransitoCompilado.art56, [.hecho "peaton"], .obliga, "obedecerIndicacionesDeAgentesDeTransito"⟩,
  ⟨TransitoCompilado.art57, [.hecho "conductorAntePeaton"], .obliga, "cederPasoAlPeaton"⟩
]

end Guatemala
