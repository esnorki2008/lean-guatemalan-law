import Guatemala.Textos.MedioAmbiente

namespace Guatemala

/- Lote 225: Ley de Protección y Mejoramiento del Medio Ambiente (Decreto 68-86), texto de
   1986 con la reforma del Decreto 1-93 al art. 8. Los órganos que menciona (Comisión
   Nacional del Medio Ambiente) fueron sustituidos por legislación posterior; la vigencia
   debe verificarse fuera del repositorio. Solo se modelan mandatos, prohibiciones, plazos
   y cifras expresos. -/
def reglasLote225 : List Regla := [
  ⟨MedioAmbiente.art1, [.hecho "aprovechamientoDeFaunaFloraSueloSubsueloYAgua"], .requiere, "realizarseRacionalmente"⟩,
  ⟨MedioAmbiente.art3, [.hecho "funcionamientoDeLaComisionNacionalDelMedioAmbiente"], .obliga, "estadoDestinarRecursosTecnicosYFinancieros"⟩,
  ⟨MedioAmbiente.art4, [.hecho "planificacionDelDesarrolloNacional"], .requiere, "compatibilidadConLaProteccionDelMedioAmbiente"⟩,
  ⟨MedioAmbiente.art5, [.hecho "descargaOEmisionDeContaminantes"], .requiere, "sujetarseALasNormasDeLaLeyYSusReglamentos"⟩,
  ⟨MedioAmbiente.art6, [.hecho "suelosSubsueloOAguasNacionalesComoReservorioDeDesperdiciosContaminadosORadioactivos"], .prohibe, "usarlos"⟩,
  ⟨MedioAmbiente.art6, [.hecho "materialContaminanteProhibidoEnSuPaisDeOrigen"], .prohibe, "introducirloAlTerritorioNacional"⟩,
  ⟨MedioAmbiente.art7, [.hecho "introduccionDeExcrementosBasurasLodosCloacalesODesechosToxicosIndustriales"], .prohibe, "introducirlosAlPais"⟩,
  ⟨MedioAmbiente.art8, [.hecho "proyectoObraIndustriaOActividadQuePuedeDeteriorarElAmbiente"], .requiere, "estudioDeEvaluacionDeImpactoAmbientalPrevioAprobadoPorLaComision"⟩,
  ⟨MedioAmbiente.art8, [.hecho "particularQueOmiteElEstudioDeImpactoAmbiental", .intervalo "quetzalesDeMulta" 5000 100000], .afirma, "sancionConMulta"⟩,
  ⟨MedioAmbiente.art8, [.hecho "multadoQueNoCumpleElEstudioEnSeisMeses", .minimo "mesesSinCumplirElEstudio" 6], .afirma, "negocioClausuradoHastaQueCumpla"⟩,
  ⟨MedioAmbiente.art8, [.hecho "funcionarioQueOmiteExigirElEstudioDeImpactoAmbiental"], .afirma, "responsablePersonalmentePorIncumplimientoDeDeberes"⟩,
  ⟨MedioAmbiente.art9, [.hecho "comisionVerificaElCumplimientoDeLaLey"], .permite, "requerirInformacionAPersonasIndividualesOJuridicas"⟩,
  ⟨MedioAmbiente.art10, [.hecho "inspeccionDeLaComisionEnLugarOEstablecimiento", .negativo "viviendaSinOrdenDeJuez"], .permite, "personalAutorizadoAccederAlLugar"⟩,
  ⟨MedioAmbiente.art10, [.hecho "inspeccionEnVivienda", .negativo "ordenDeJuezCompetente"], .prohibe, "accederALaVivienda"⟩,
  ⟨MedioAmbiente.art17, [.hecho "sonidoORuidoQueSobrepasaLosLimitesPermisibles"], .afirma, "actividadSusceptibleDeDegradarElAmbienteYLaSalud"⟩,
  ⟨MedioAmbiente.art22, [.hecho "coordinadorNacionalDelMedioAmbiente", .minimo "anosDeExperiencia" 2], .requiere, "mismasCalidadesQueUnMinistroYSerProfesionalOTecnicoEnLaMateria"⟩,
  ⟨MedioAmbiente.art24, [.hecho "consejoTecnicoAsesor", .intervalo "miembrosDelConsejo" 10 10], .afirma, "integradoPorDiezMiembros"⟩,
  ⟨MedioAmbiente.art27, [.hecho "casoDeEmergenciaAmbiental"], .permite, "comisionDeclararLaPeligrosidadDeLaActividadYRealizarEstudiosDeImpacto"⟩,
  ⟨MedioAmbiente.art29, [.hecho "accionUOmisionContrariaALaLeyAmbiental"], .afirma, "infraccionSancionableSinPerjuicioDeLosDelitosDelCodigoPenal"⟩,
  ⟨MedioAmbiente.art30, [.hecho "hechoActoUOmisionQueContaminaOAfectaLaCalidadDeVida"], .permite, "accionPopularParaDenunciarloAnteLaAutoridad"⟩,
  ⟨MedioAmbiente.art30, [.hecho "denunciaAmbientalSinRepresentanteDeLaComisionEnLaLocalidad"], .permite, "presentarlaAnteLaAutoridadMunicipalQueLaRemitiraALaComision"⟩,
  ⟨MedioAmbiente.art31, [.hecho "infraccionALaLeyAmbiental"], .afirma, "sancionesDeAdvertenciaCorreccionSuspensionComisoDemolicionOMulta"⟩,
  ⟨MedioAmbiente.art32, [.hecho "aplicacionDeLasSancionesAmbientales"], .afirma, "competenciaDeLaComisionNacionalDelMedioAmbiente"⟩,
  ⟨MedioAmbiente.art33, [.hecho "aplicacionDeSancionAmbiental"], .requiere, "valorarGravedadTrascendenciaCondicionesYReincidencia"⟩,
  ⟨MedioAmbiente.art34, [.hecho "sancionAmbientalPorImponerse"], .requiere, "citarYOirPreviamenteAlInfractor"⟩,
  ⟨MedioAmbiente.art35, [.hecho "infractorQueNoComparece"], .afirma, "seResuelveSinMasTramite"⟩,
  ⟨MedioAmbiente.art36, [.hecho "multaOSancionAmbientalImpuesta", .negativo "recursosPendientes"], .afirma, "seHaceEfectivaEnLosPlazosDeLaComision"⟩,
  ⟨MedioAmbiente.art37, [.hecho "personaAfectadaPorHechosDegradantesDelAmbiente"], .derecho, "acudirALaComisionParaQueSeInvestiguen"⟩,
  ⟨MedioAmbiente.art38, [.hecho "resolucionDeLaComisionNoConsentida"], .permite, "revocatoriaDeOficio"⟩,
  ⟨MedioAmbiente.art38, [.hecho "resolucionDelMinisterioDeSaludSobreRevocatoria"], .permite, "procesoContenciosoAdministrativo"⟩
]

end Guatemala
