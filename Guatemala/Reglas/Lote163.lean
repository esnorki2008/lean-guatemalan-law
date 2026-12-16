import Guatemala.Textos.AtencionCancer

namespace Guatemala

/- Lote 163: Ley para la Atención Integral del Cáncer (Decreto 7-2024), arts. 2–43 seleccionados:
   ente rector, registro, órganos, hospital, licencia, financiamiento, exenciones y reglamento. -/
def reglasLote163 : List Regla := [
  ⟨AtencionCancer.art2, [.hecho "institucionPublicaDeSalud"], .afirma, "sujetaALeyDeAtencionDelCancer"⟩,
  ⟨AtencionCancer.art2, [.hecho "organizacionPrivadaOSinFinesDeLucroQueRecibeFondosDelEstado"], .afirma, "sujetaALeyDeAtencionDelCancer"⟩,
  ⟨AtencionCancer.art6, [.hecho "personaConCancer"], .derecho, "atencionIntegralDiagnosticoTratamientoMedicamentosYCuidadosPaliativos"⟩,
  ⟨AtencionCancer.art7, [.hecho "ministerioDeSaludPublica"], .afirma, "enteRectorDeLaAtencionIntegralDelCancer"⟩,
  ⟨AtencionCancer.art9, [.hecho "ministerioDeSaludPublica"], .obliga, "formularPoliticaNacionalContraElCancerEnAdultosYPediatrico"⟩,
  ⟨AtencionCancer.art11, [.hecho "direccionNacionalDeAtencionIntegralDelCancer"], .afirma, "direccionEspecialAdscritaAlDespachoMinisterial"⟩,
  ⟨AtencionCancer.art12, [.hecho "registroNacionalDelCancer"], .afirma, "informacionPublicaDeManeraContinua"⟩,
  ⟨AtencionCancer.art13, [.hecho "profesionalOEntidadDelSectorSalud"], .obliga, "notificarAlRegistroNacionalDelCancer"⟩,
  ⟨AtencionCancer.art14, [.hecho "consejoNacionalContraElCancer"], .afirma, "organoAsesorTecnicoCientifico"⟩,
  ⟨AtencionCancer.art16, [.hecho "comiteNacionalDeFarmacoterapia"], .obliga, "definirElListadoBasicoDeMedicamentos"⟩,
  ⟨AtencionCancer.art18, [.hecho "redNacionalDeApoyoContraElCancer"], .afirma, "instanciaDeParticipacionCiudadana"⟩,
  ⟨AtencionCancer.art21, [.hecho "redDeServiciosDeSalud"], .obliga, "sistemaDeReferenciaYContrareferencia"⟩,
  ⟨AtencionCancer.art23, [.hecho "centroNacionalDeInformacionSobreElCancer"], .afirma, "atencionGratuita"⟩,
  ⟨AtencionCancer.art24, [.hecho "ministerioDeSaludPublica"], .obliga, "crearElPrimerHospitalEspecializadoContraElCancerConRadioterapia"⟩,
  ⟨AtencionCancer.art26, [.hecho "ministerioDeSaludPublica"], .obliga, "desarrollarVigilanciaEpidemiologicaDelCancer"⟩,
  ⟨AtencionCancer.art30, [.hecho "ministerioDeDesarrolloSocial"], .obliga, "desarrollarProgramaDeProteccionSocialParaPersonasConCancer"⟩,
  ⟨AtencionCancer.art31, [.hecho "ministerioDeTrabajo"], .obliga, "desarrollarProgramaDeReinsercionLaboralDeSobrevivientes"⟩,
  ⟨AtencionCancer.art32, [.hecho "personaConCancerEnEdadEscolar"], .derecho, "continuarSuEducacion"⟩,
  ⟨AtencionCancer.art35, [.hecho "trabajadorPublicoOPrivado", .intervalo "diasDeLicenciaAlAno" 1 1], .derecho, "licenciaConGoceDeSalarioParaPrevencionDelCancer"⟩,
  ⟨AtencionCancer.art35, [.hecho "licenciaParaPrevencionDelCancer"], .requiere, "acreditarloAnteElEmpleador"⟩,
  ⟨AtencionCancer.art36, [.hecho "ministerioDeFinanzasPublicas"], .obliga, "asignarLosRecursosSolicitadosPorLaEntidadRectora"⟩,
  ⟨AtencionCancer.art37, [.hecho "ministerioDeSaludPublica"], .obliga, "crearProgramaPresupuestarioDeEnfermedadesCronicasYCancer"⟩,
  ⟨AtencionCancer.art38, [.hecho "ministerioDeFinanzasPublicas", .minimo "millonesDeQuetzalesDeAporteInicial" 600], .obliga, "asignarAporteInicialAlMinisterioDeSalud"⟩,
  ⟨AtencionCancer.art40, [.hecho "presupuestoParaAtencionDelCancer"], .prohibe, "reducirloRecortarloOTransferirloAOtrosFines"⟩,
  ⟨AtencionCancer.art41, [.hecho "compraDonacionOImportacionDeInsumosOncologicosDeEntidadPublica"], .exime, "impuestoAlValorAgregadoYGravamenesArancelarios"⟩,
  ⟨AtencionCancer.art43, [.hecho "reglamentoDeLaLey", .intervalo "mesesDesdeLaVigencia" 6 6], .obliga, "publicarseSeisMesesDespuesDeLaVigencia"⟩
]

end Guatemala
