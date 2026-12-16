import Guatemala.Textos.RegimenPenitenciario

namespace Guatemala

/- Lote 147: Ley del Régimen Penitenciario (Decreto 33-2006), arts. 1–96 seleccionados: fines, derechos,
   órganos, centros, régimen progresivo, disciplina y detención preventiva. -/
def reglasLote147 : List Regla := [
  ⟨RegimenPenitenciario.art1, [.hecho "leyDelRegimenPenitenciario"], .afirma, "regulaElSistemaPenitenciarioNacionalYLosCentrosDeDetencion"⟩,
  ⟨RegimenPenitenciario.art3, [.hecho "sistemaPenitenciario"], .afirma, "custodiaYSeguridadDeLosReclusosYReadaptacionSocial"⟩,
  ⟨RegimenPenitenciario.art4, [.hecho "personaPrivadaDeLibertadPorDetencionPreventivaOCondena"], .afirma, "recluso"⟩,
  ⟨RegimenPenitenciario.art6, [.hecho "personaReclusa"], .prohibe, "actosDiscriminatorios"⟩,
  ⟨RegimenPenitenciario.art7, [.hecho "personaReclusa", .negativo "derechoIncompatibleConLaDetencion"], .derecho, "conservarLosDerechosConstitucionalesYLegales"⟩,
  ⟨RegimenPenitenciario.art13, [.hecho "personaPrivadaDeLibertad"], .derecho, "instalacionesSanitariasEHigienicas"⟩,
  ⟨RegimenPenitenciario.art18, [.hecho "centroPenal"], .requiere, "biblioteca"⟩,
  ⟨RegimenPenitenciario.art19, [.hecho "personaReclusa"], .derecho, "libertadDeExpresionYPeticionEnSuIdioma"⟩,
  ⟨RegimenPenitenciario.art23, [.hecho "fallecimientoOEnfermedadGraveDePariente"], .derecho, "serInformadaLaPersonaReclusa"⟩,
  ⟨RegimenPenitenciario.art24, [.hecho "personaReclusa"], .derecho, "profesarLaReligionOCreenciasQueEstime"⟩,
  ⟨RegimenPenitenciario.art30, [.hecho "condenadoAPenaDeMuerte"], .derecho, "espaciosEspecialesConRespetoDeSusDerechosFundamentales"⟩,
  ⟨RegimenPenitenciario.art32, [.hecho "personaReclusa"], .obliga, "respetarAutoridadesLeyesYReglamentosPenitenciarios"⟩,
  ⟨RegimenPenitenciario.art34, [.hecho "organosDelSistemaPenitenciario"], .afirma, "direccionGeneralComisionNacionalEscuelaYComisionDeSaludEducacionYTrabajo"⟩,
  ⟨RegimenPenitenciario.art35, [.hecho "direccionGeneralDelSistemaPenitenciario"], .afirma, "dependeDelMinisterioDeGobernacion"⟩,
  ⟨RegimenPenitenciario.art37, [.hecho "directorYSubdirectorGeneralDelSistemaPenitenciario"], .afirma, "nombradosPorElMinistroDeGobernacion"⟩,
  ⟨RegimenPenitenciario.art38, [.hecho "comisionNacionalDelSistemaPenitenciario"], .afirma, "organoAsesorYConsultivo"⟩,
  ⟨RegimenPenitenciario.art40, [.hecho "carreraPenitenciaria"], .afirma, "profesionReconocidaPorElEstado"⟩,
  ⟨RegimenPenitenciario.art41, [.hecho "escuelaDeEstudiosPenitenciarios"], .afirma, "organoEducativoDeFormacionYCapacitacion"⟩,
  ⟨RegimenPenitenciario.art44, [.hecho "centrosDeDetencion"], .afirma, "dosTiposPreventivaYCumplimientoDeCondena"⟩,
  ⟨RegimenPenitenciario.art47, [.hecho "inexistenciaDeCentroParaMujeres"], .permite, "recluirlasEnCentroDeHombresEnSectorEspecialConAbsolutaSeparacion"⟩,
  ⟨RegimenPenitenciario.art49, [.hecho "centroDeDetencionPreventiva"], .afirma, "custodiaDePersonasPrivadasDeLibertadPorDecisionJudicial"⟩,
  ⟨RegimenPenitenciario.art50, [.hecho "centroDeCumplimientoDeCondena"], .afirma, "ejecucionDePenasDePrisionYReclusionDeCondenadosAMuerte"⟩,
  ⟨RegimenPenitenciario.art54, [.hecho "sistemaPenitenciario"], .obliga, "disenarCentroDeDetencionEspecialParaAdultosMayoresYDiscapacitados"⟩,
  ⟨RegimenPenitenciario.art56, [.hecho "regimenProgresivo"], .afirma, "actividadesDeReeducacionYReadaptacionPorFases"⟩,
  ⟨RegimenPenitenciario.art57, [.hecho "sistemaProgresivo"], .afirma, "fasesDeDiagnosticoTratamientoPrelibertadYLibertadControlada"⟩,
  ⟨RegimenPenitenciario.art60, [.hecho "evaluacionDelEquipoMultidisciplinario"], .afirma, "laDireccionGeneralLaTrasladaAlJuezDeEjecucionParaResolver"⟩,
  ⟨RegimenPenitenciario.art63, [.hecho "equipoMultidisciplinario", .maximo "mesesEntreInformes" 6], .obliga, "elaborarInformeDeEvaluacion"⟩,
  ⟨RegimenPenitenciario.art65, [.hecho "personaReclusaEnFaseDeTratamiento", .hecho "autorizacionDeLasAutoridadesPenitenciarias"], .permite, "realizarActividadesLaboralesDentroDelCentro"⟩,
  ⟨RegimenPenitenciario.art66, [.hecho "condenadoQueCumplioFasesDeDiagnosticoYTratamiento"], .afirma, "obtienePrelibertad"⟩,
  ⟨RegimenPenitenciario.art73, [.hecho "expedienteDeRedencionDePenas"], .afirma, "loResuelveElJuezDeEjecucion"⟩,
  ⟨RegimenPenitenciario.art76, [.hecho "potestadDisciplinariaEnCentrosPenales"], .afirma, "correspondeALasAutoridadesDelSistemaPenitenciario"⟩,
  ⟨RegimenPenitenciario.art77, [.hecho "personaReclusa", .hecho "faltaTipificadaPreviamenteYProbada"], .permite, "sancionDisciplinaria"⟩,
  ⟨RegimenPenitenciario.art78, [.hecho "clasificacionDeFaltas"], .afirma, "levesGravesYGravisimas"⟩,
  ⟨RegimenPenitenciario.art84, [.hecho "faltaGravisima"], .afirma, "trasladoAMaximaSeguridadPerdidaDePrelibertadOReduccionDelVeinticincoPorCientoDeLaReduccionDePena"⟩,
  ⟨RegimenPenitenciario.art86, [.hecho "faltaCometidaBajoEfectosDeAlcoholOEstupefaciente"], .obliga, "tratamientoDeDesintoxicacionYRehabilitacion"⟩,
  ⟨RegimenPenitenciario.art86, [.hecho "reincidenciaEnFaltaBajoEfectosDeAlcoholOEstupefaciente"], .afirma, "dobleDeTiempoDeLaSancion"⟩,
  ⟨RegimenPenitenciario.art88, [.hecho "medidaCoercitivaDeEmergencia"], .requiere, "autorizacionDelDirectorDelCentro"⟩,
  ⟨RegimenPenitenciario.art89, [.hecho "usoDeMedidasCoercitivasDeEmergencia"], .obliga, "comunicarloAlDirectorGeneralYAlJuez"⟩,
  ⟨RegimenPenitenciario.art90, [.hecho "potestadDisciplinariaEnCentrosPenales"], .afirma, "correspondeAlDirectorDelCentroODelDirectorGeneral"⟩,
  ⟨RegimenPenitenciario.art93, [.hecho "sistemaPenitenciario"], .obliga, "mantenerSistemaPermanenteDeInformacionPublicaSobreDetenciones"⟩,
  ⟨RegimenPenitenciario.art94, [.hecho "personaEnPrisionPreventiva"], .derecho, "tratoDignoYHumanoYCondicionesMinimasDeHigiene"⟩
]

end Guatemala
