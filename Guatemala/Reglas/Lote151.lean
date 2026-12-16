import Guatemala.Textos.AreasProtegidas

namespace Guatemala

/- Lote 151: Ley de Áreas Protegidas (Decreto 4-89), arts. 2–93 seleccionados: SIGAP, áreas privadas,
   especies amenazadas, caza, CONAP y acciones ilícitas. -/
def reglasLote151 : List Regla := [
  ⟨AreasProtegidas.art2, [.hecho "sistemaGuatemaltecoDeAreasProtegidas"], .afirma, "integradoPorTodasLasAreasProtegidasYLasEntidadesQueLasAdministran"⟩,
  ⟨AreasProtegidas.art6, [.hecho "leyDeAreasProtegidas"], .afirma, "aplicacionGeneralEnTodoElTerritorioDeLaRepublica"⟩,
  ⟨AreasProtegidas.art10, [.hecho "propietarioDeAreaPrivadaDeclaradaProtegida"], .derecho, "mantenerPlenamenteSusDerechosSobreElArea"⟩,
  ⟨AreasProtegidas.art15, [.hecho "areaProtegidaYaDeclaradaLegalmente"], .afirma, "recuperacionDeUrgenciaYNecesidadNacional"⟩,
  ⟨AreasProtegidas.art23, [.hecho "especieDeFloraOFaunaEnPeligroDeExtincion"], .afirma, "rescateDeUrgenciaYNecesidadNacional"⟩,
  ⟨AreasProtegidas.art27, [.hecho "especieEnPeligroDeExtincionSegunListadosDelConap", .negativo "razonDeSobrevivenciaRescateOCientifica"], .prohibe, "recolectarCapturarCazarComerciarOExportar"⟩,
  ⟨AreasProtegidas.art28, [.hecho "consejoNacionalDeAreasProtegidas"], .afirma, "estableceLasVedasContinentalEInsular"⟩,
  ⟨AreasProtegidas.art29, [.hecho "centroDeInvestigacionYRescateDeFloraYFauna"], .afirma, "programaPermanenteDelConap"⟩,
  ⟨AreasProtegidas.art33, [.hecho "aprovechamientoDeFloraYFauna"], .afirma, "busquedaRecolectaExtraccionReproduccionCapturaOMuerteDeEjemplares"⟩,
  ⟨AreasProtegidas.art39, [.hecho "cazaYPescaDeportiva"], .requiere, "periodosLugaresArtesYRequisitosEstablecidosPorElConap"⟩,
  ⟨AreasProtegidas.art40, [.hecho "areaPrivadaDeCaza"], .requiere, "autorizacionDelConapConTemporadaYVolumenDeCosechaAnuales"⟩,
  ⟨AreasProtegidas.art45, [.hecho "cazadorConLicencia"], .obliga, "pagarDerechosPorEjemplarYEspecieAlRecibirLaLicencia"⟩,
  ⟨AreasProtegidas.art47, [.hecho "investigacionEnAreaProtegida"], .requiere, "autorizacionDelConap"⟩,
  ⟨AreasProtegidas.art51, [.hecho "secretariaEjecutivaDelConap"], .permite, "retenerEmbarquesDeProductosDeLaVidaSilvestreSinResponsabilidad"⟩,
  ⟨AreasProtegidas.art56, [.hecho "zoologicoColeccionDeFaunaCircoOMuseo"], .afirma, "sujetoALasRegulacionesDelConap"⟩,
  ⟨AreasProtegidas.art59, [.hecho "consejoNacionalDeAreasProtegidas"], .afirma, "conPersonalidadJuridicaYOrganoMaximoDeDireccionDelSigap"⟩,
  ⟨AreasProtegidas.art60, [.hecho "secretariaEjecutivaDelConap"], .afirma, "titularDesignadoPorElPresidenteDelConsejo"⟩,
  ⟨AreasProtegidas.art61, [.hecho "conap"], .afirma, "sedeEnLaCiudadDeGuatemalaYDuracionIndefinida"⟩,
  ⟨AreasProtegidas.art64, [.hecho "presidenciaDelConap"], .afirma, "laEjerceElCoordinadorNacionalDelMedioAmbiente"⟩,
  ⟨AreasProtegidas.art65, [.hecho "secretarioEjecutivoEnSesionesDelConap"], .afirma, "participaConVozPeroSinVoto"⟩,
  ⟨AreasProtegidas.art66, [.hecho "representanteDeEntidadEnElConap", .minimo "anosDePeriodoMinimo" 2], .afirma, "tieneTitularYSuplente"⟩,
  ⟨AreasProtegidas.art67, [.hecho "conap", .minimo "sesionesOrdinariasPorMes" 2], .obliga, "reunirseOrdinariamente"⟩,
  ⟨AreasProtegidas.art67, [.hecho "decisionDelConap"], .requiere, "mayoriaAbsolutaDeVotosDeLosAsistentes"⟩,
  ⟨AreasProtegidas.art68, [.hecho "miembroDelConsejo"], .afirma, "asisteAhonorem"⟩,
  ⟨AreasProtegidas.art72, [.hecho "secretarioEjecutivo"], .afirma, "tieneLaRepresentacionLegalDelConap"⟩,
  ⟨AreasProtegidas.art73, [.hecho "secretarioEjecutivo"], .afirma, "autoridadAdministrativaDelConvenioCites"⟩,
  ⟨AreasProtegidas.art74, [.hecho "ausenciaTemporalDelSecretarioEjecutivo"], .afirma, "loSustituyeUnJefeDeDependenciaDesignadoODirectorDeAdministracion"⟩,
  ⟨AreasProtegidas.art75, [.hecho "conap"], .obliga, "establecerRegistrosDeConservacionYAprovechamientoDeVidaSilvestre"⟩,
  ⟨AreasProtegidas.art77, [.hecho "conap"], .obliga, "organizarProgramaPermanenteDeFormacionDeRecursosHumanos"⟩,
  ⟨AreasProtegidas.art79, [.hecho "contratacionDePersonalDelConap"], .afirma, "seRigePorLaOficinaNacionalDeServicioCivil"⟩,
  ⟨AreasProtegidas.art82, [.hecho "cortarRecolectarPescarOCazarEnAreaProtegidaDeclarada"], .afirma, "accionIlicita"⟩,
  ⟨AreasProtegidas.art82, [.hecho "comercializarEjemplaresOProductosDeFloraYFaunaSinAutorizacion"], .afirma, "accionIlicita"⟩,
  ⟨AreasProtegidas.art82, [.hecho "oponerseAInspeccionesDelConap"], .afirma, "accionIlicita"⟩,
  ⟨AreasProtegidas.art82, [.hecho "accionIlicitaEnMateriaDeAreasProtegidas"], .afirma, "comisoDeArmasVehiculosEquipoYObjetosDelDelito"⟩,
  ⟨AreasProtegidas.art84, [.hecho "productosDeFloraYFaunaObjetoDeDelitoOFalta"], .obliga, "depositarseEnLosCentrosDeRecuperacionDelConap"⟩,
  ⟨AreasProtegidas.art86, [.hecho "empleadoOFuncionarioDelEstado"], .obliga, "colaborarConElConap"⟩,
  ⟨AreasProtegidas.art87, [.hecho "resolucionDelConap"], .permite, "recursoDeRevocatoriaQueConoceElMaga"⟩
]

end Guatemala
