import Guatemala.Textos.Catastro

namespace Guatemala

/- Lote 190: Ley del Registro de Información Catastral (Decreto 41-2005), artículos restantes con
   reglas explícitas: régimen, Consejo Directivo, dirección, establecimiento y mantenimiento del
   catastro, coordinación, titulación, obligaciones y disposiciones finales. -/
def reglasLote190 : List Regla := [
  ⟨Catastro.art4, [.hecho "registroDeInformacionCatastral"], .afirma, "regidoPorSuLeyYReglamentosConAplicacionSupletoriaDelOrdenamientoNacional"⟩,
  ⟨Catastro.art5, [.hecho "personalDelRic"], .afirma, "relacionesLaboralesRegidasPorLasLeyesLaboralesYElReglamentoInterno"⟩,
  ⟨Catastro.art12, [.hecho "integranteDelConsejoDirectivoCondenadoPorSentenciaFirme"], .permite, "removerloDelConsejoDirectivo"⟩,
  ⟨Catastro.art12, [.hecho "integranteDelConsejoDirectivoDeclaradoEnInterdiccionOQuiebra"], .permite, "removerloDelConsejoDirectivo"⟩,
  ⟨Catastro.art15, [.hecho "directorEjecutivoNacional"], .afirma, "secretarioDelConsejoDirectivoConVozPeroSinVoto"⟩,
  ⟨Catastro.art15, [.hecho "seleccionDelDirectorEjecutivoNacional"], .requiere, "convocatoriaPublicaEnElDiarioOficialYUnDiarioDeMayorCirculacion"⟩,
  ⟨Catastro.art20, [.hecho "directorMunicipalDelRic"], .requiere, "serGuatemaltecoEnGoceDeDerechosCivilesYConFormacionCatastral"⟩,
  ⟨Catastro.art22, [.hecho "direccionMunicipalDelRic"], .obliga, "contarConUnaOficinaDeApoyoSocial"⟩,
  ⟨Catastro.art26, [.hecho "medicionDePoligonosCatastralesYPredios"], .requiere, "referenciaAlSistemaGeograficoNacional"⟩,
  ⟨Catastro.art28, [.hecho "antesDeLaDeclaratoriaDeZonaEnProcesoCatastral"], .obliga, "ricInvestigarElDerechoRealYFormularElDiagnosticoDePropiedad"⟩,
  ⟨Catastro.art41, [.hecho "inconformidadDeTitularesOColindantesEnElActaDeMojonesYLinderos"], .obliga, "ricCitarALasPartesParaProponerSolucionConciliatoria"⟩,
  ⟨Catastro.art44, [.hecho "ricAdministraInformacionFisicaDescriptivaDePrediosCatastrados"], .afirma, "datosTerritorialesDeLaFincaSonLosConsignadosPorElRic"⟩,
  ⟨Catastro.art44, [.hecho "registroDeLaPropiedad"], .afirma, "continuaAdministrandoElDerechoDeDominioYDemasDerechosReales"⟩,
  ⟨Catastro.art45, [.hecho "escrituraDeUnificacionODesmembracionEnZonaCatastrada"], .requiere, "certificadoDelRegistroDeInformacionCatastral"⟩,
  ⟨Catastro.art58, [.hecho "desmembracionOUnificacionEnZonaEnProcesoCatastralOCatastrada"], .requiere, "cumplirProcedimientosYNormasTecnicasCatastrales"⟩,
  ⟨Catastro.art59, [.hecho "institucionDelEstadoConInmuebles", .maximo "diasParaEnviarElInforme" 60], .obliga, "enviarAlRicInformePormenorizadoDeBienesInmuebles"⟩,
  ⟨Catastro.art61, [.hecho "prediosInconexosConElMismoNumeroDeFinca"], .afirma, "ricLosIdentificaComoPrediosIndependientes"⟩,
  ⟨Catastro.art66, [.hecho "lugarCeremonialIndigenaReconocidoEnLevantamientoCatastral", .maximo "diasParaNotificar" 30], .obliga, "ricNotificarAlPropietarioALasComunidadesYALaInstitucionCorrespondiente"⟩,
  ⟨Catastro.art68, [.hecho "predioConUnicaIrregularidadDeNoEstarInscrito"], .afirma, "titulacionYRegistroDeInteresNacional"⟩,
  ⟨Catastro.art68, [.hecho "territorioDePetenOFranjaTransversalDelNorteOAreaProtegida"], .exime, "procesoDeTitulacion"⟩,
  ⟨Catastro.art77, [.hecho "ricConElInstitutoGeograficoNacionalYElRegistroDeLaPropiedad"], .obliga, "constituirLaEscuelaDeFormacionYCapacitacion"⟩,
  ⟨Catastro.art79, [.hecho "propietarioPoseedorOTenedorDePredio"], .obliga, "permitirElAccesoAlPredioAFuncionariosDelRic"⟩,
  ⟨Catastro.art79, [.hecho "propietarioPoseedorOTenedorDePredio"], .obliga, "permitirLaColocacionDeMarcasGeodesicas"⟩,
  ⟨Catastro.art79, [.hecho "citacionDelRic"], .obliga, "concurrirPersonalmenteOPorRepresentante"⟩
]

end Guatemala
