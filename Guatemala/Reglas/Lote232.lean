import Guatemala.Textos.Salud

namespace Guatemala

/- Lote 232: Código de Salud (Decreto 90-97), artículos restantes con mandatos,
   competencias y deberes expresos del Ministerio de Salud y del sector. -/
def reglasLote232 : List Regla := [
  ⟨Salud.art23, [.hecho "municipalidadOOrganizacionLocalNacionalOInternacional"], .permite, "destinarRecursosFinancierosAServiciosDeSaludDeSuJurisdiccion"⟩,
  ⟨Salud.art23, [.hecho "organizacionNoGubernamentalQueFinanciaServiciosDeSalud"], .requiere, "coordinacionConElMinisterioDeSalud"⟩,
  ⟨Salud.art27, [.hecho "formulacionDePlanesDeFormacionDeRecursosHumanosEnSalud"], .obliga, "ministerioDeSaludParticiparConjuntamenteConLasUniversidades"⟩,
  ⟨Salud.art46, [.hecho "prevencionYControlDeAccidentes"], .obliga, "ministerioDeSaludCoordinarConIgssTrabajoYMunicipalidades"⟩,
  ⟨Salud.art48, [.hecho "consumoDeDrogasOBebidasAlcoholicasClandestinas"], .afirma, "sustanciaProhibidaCuyoConsumoSeBuscaErradicar"⟩,
  ⟨Salud.art129, [.hecho "proteccionEInocuidadDeLosAlimentos"], .afirma, "ministerioDeSaludFormulaLasPoliticasYSeCreaElProgramaNacionalDeControlDeAlimentos"⟩,
  ⟨Salud.art147, [.hecho "productoDeAyudaAlimentaria", .hecho "acordeALasCostumbresDelPais"], .afirma, "productoAceptable"⟩,
  ⟨Salud.art155, [.hecho "casoDeAltaEspecialidad"], .obliga, "ministerioDeSaludYSectorProponerModelosDePrestacionConjunta"⟩,
  ⟨Salud.art175, [.hecho "tratadoInternacionalEnMateriaDeMedicamentos"], .requiere, "tratoReciprocoYProcedimientosArmonizadosAprobadosPorElMinisterioDeSalud"⟩,
  ⟨Salud.art192, [.hecho "menorDeConductaEspecial"], .derecho, "proteccionAsistenciaYRehabilitacionDelMinisterioDeSalud"⟩,
  ⟨Salud.art203, [.hecho "inobservanciaDeLasDisposicionesDelLibroSobreSalud"], .afirma, "sancionadaSegunElLibroDeSanciones"⟩,
  ⟨Salud.art211, [.hecho "importadorDeArticulosRadioactivosOElectronicosEmisoresDeRadiacion"], .obliga, "garantizarQueLasRadiacionesEstenDentroDeLasNormas"⟩,
  ⟨Salud.art211, [.hecho "utilizacionDeArticulosRadioactivosOEmisoresDeRadiacion"], .obliga, "ministerioDeSaludInformarDeLosRiesgosParaLaSalud"⟩,
  ⟨Salud.art243, [.hecho "entradaEnVigenciaDelCodigoDeSalud"], .afirma, "derogadoElDecretoCuarentaYCincoSetentaYNueve"⟩
]

end Guatemala
