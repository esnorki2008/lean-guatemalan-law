import Guatemala.Textos.Constitucion

namespace Guatemala

/- Lote 215: Constitución Política de la República, educación superior, salud, trabajo,
   trabajadores del Estado, régimen económico y estados de excepción (arts. 81 a 138).
   Se modelan solo porcentajes, plazos y mandatos expresos. -/
def reglasLote215 : List Regla := [
  ⟨Constitucion.art81, [.hecho "tituloODiplomaExpedidoPorElEstado"], .afirma, "plenaValidezLegal"⟩,
  ⟨Constitucion.art84, [.hecho "universidadDeSanCarlos", .minimo "porcentajeDelPresupuestoOrdinarioAsignado" 5], .afirma, "asignacionPrivativaConforme"⟩,
  ⟨Constitucion.art87, [.hecho "gradoTituloODiplomaDeUniversidadNoAutorizadaEnElPais", .negativo "tratadoInternacional"], .afirma, "noReconocidoEnGuatemala"⟩,
  ⟨Constitucion.art88, [.hecho "universidad"], .exime, "impuestosArbitriosYContribuciones"⟩,
  ⟨Constitucion.art89, [.hecho "institucionNoAutorizadaLegalmenteComoUniversidad"], .prohibe, "otorgarGradosYExpedirTitulosDeEducacionSuperior"⟩,
  ⟨Constitucion.art90, [.hecho "profesionalUniversitario"], .obliga, "colegiarse"⟩,
  ⟨Constitucion.art91, [.hecho "asignacionPresupuestariaParaElDeporte", .minimo "porcentajeDelPresupuestoOrdinario" 3], .afirma, "asignacionPrivativaConforme"⟩,
  ⟨Constitucion.art92, [.hecho "autonomiaDelDeporteFederado"], .exime, "impuestosYArbitrios"⟩,
  ⟨Constitucion.art93, [.hecho "serHumano"], .derecho, "gozarDeSaludSinDiscriminacion"⟩,
  ⟨Constitucion.art95, [.hecho "personaOInstitucion"], .obliga, "velarPorLaConservacionYRestablecimientoDeLaSalud"⟩,
  ⟨Constitucion.art96, [.hecho "productoAlimenticioFarmaceuticoOQuimicoQuePuedeAfectarLaSalud"], .afirma, "controlDeCalidadPorElEstado"⟩,
  ⟨Constitucion.art97, [.hecho "estadoMunicipalidadesYHabitantes"], .obliga, "prevenirLaContaminacionYMantenerElEquilibrioEcologico"⟩,
  ⟨Constitucion.art98, [.hecho "comunidad"], .derecho, "participarEnLosProgramasDeSalud"⟩,
  ⟨Constitucion.art100, [.hecho "estadoEmpleadoresYTrabajadoresCubiertosPorElRegimen"], .obliga, "contribuirAFinanciarLaSeguridadSocial"⟩,
  ⟨Constitucion.art101, [.hecho "trabajo"], .afirma, "derechoDeLaPersonaYObligacionSocial"⟩,
  ⟨Constitucion.art102, [.hecho "trabajoPrestadoEnIgualdadDeCondicionesEficienciaYAntiguedad"], .derecho, "igualdadDeSalarioParaIgualTrabajo"⟩,
  ⟨Constitucion.art102, [.hecho "pagoAlTrabajador"], .requiere, "monedaDeCursoLegal"⟩,
  ⟨Constitucion.art103, [.hecho "conflictoRelativoAlTrabajo"], .afirma, "jurisdiccionPrivativa"⟩,
  ⟨Constitucion.art104, [.hecho "huelgaOParo", .hecho "procedimientosDeConciliacionAgotados", .hecho "razonDeOrdenEconomicoSocial"], .permite, "ejercerElDerechoDeHuelgaOParo"⟩,
  ⟨Constitucion.art106, [.hecho "estipulacionQueImplicaRenunciaDeDerechosDelTrabajador"], .afirma, "nulaIpsoJure"⟩,
  ⟨Constitucion.art107, [.hecho "trabajadorDelEstado"], .afirma, "alServicioDeLaAdministracionPublicaYNuncaDeUnPartidoOPersona"⟩,
  ⟨Constitucion.art110, [.hecho "trabajadorDelEstadoDespedidoSinCausaJustificada"], .derecho, "indemnizacionDeUnMesDeSalarioPorCadaAnoDeServicio"⟩,
  ⟨Constitucion.art110, [.hecho "trabajadorDelEstadoDespedidoSinCausaJustificada", .maximo "mesesDeSalarioDeIndemnizacion" 10], .afirma, "indemnizacionDentroDelLimiteConstitucional"⟩,
  ⟨Constitucion.art112, [.hecho "personaConUnEmpleoOCargoPublicoRemunerado", .negativo "centroDocenteOInstitucionAsistencialConHorariosCompatibles"], .prohibe, "desempenarOtroEmpleoOCargoPublicoRemunerado"⟩,
  ⟨Constitucion.art113, [.hecho "guatemaltecoQueOptaAEmpleoOCargoPublico"], .requiere, "meritosDeCapacidadIdoneidadYHonradez"⟩,
  ⟨Constitucion.art114, [.hecho "jubiladoDelEstadoQueRegresaAUnCargoPublico"], .afirma, "laJubilacionCesaDeInmediato"⟩,
  ⟨Constitucion.art115, [.hecho "jubiladoPensionadoOMontepioDelEstado"], .derecho, "coberturaGratuitaTotalDelIgss"⟩,
  ⟨Constitucion.art116, [.hecho "asociacionOSindicatoDeTrabajadoresDelEstado"], .prohibe, "participarEnActividadesDePoliticaPartidista"⟩,
  ⟨Constitucion.art116, [.hecho "huelgaDeTrabajadoresDelEstado", .hecho "afectaServiciosPublicosEsenciales"], .prohibe, "ejercerLaHuelga"⟩,
  ⟨Constitucion.art120, [.hecho "fuerzaMayorObstaculizaServicioPublicoEsencial"], .permite, "intervenirLaEmpresaPorElTiempoEstrictamenteNecesario"⟩,
  ⟨Constitucion.art122, [.hecho "fajaTerrestreDeTresKilometrosEnOceanos"], .afirma, "reservaDelEstado"⟩,
  ⟨Constitucion.art123, [.hecho "inmuebleEnFajaFronterizaDeQuinceKilometros", .negativo "guatemaltecoDeOrigenOSociedadDeEllos", .negativo "bienUrbanoODerechoInscritoAntesDe1956"], .prohibe, "serPropietarioOPoseedor"⟩,
  ⟨Constitucion.art126, [.hecho "explotacionDeRecursosForestales"], .afirma, "correspondeExclusivamenteAGuatemaltecos"⟩,
  ⟨Constitucion.art127, [.hecho "aguas"], .afirma, "bienesDeDominioPublicoInalienablesEImprescriptibles"⟩,
  ⟨Constitucion.art128, [.hecho "aprovechamientoDeAguasDeLagosYRios"], .obliga, "reforestarRiberasYCaucesYFacilitarViasDeAcceso"⟩,
  ⟨Constitucion.art130, [.hecho "monopolioOPrivilegio"], .prohibe, "monopoliosYPrivilegios"⟩,
  ⟨Constitucion.art132, [.hecho "emisionYRegulacionDeLaMoneda"], .afirma, "potestadExclusivaDelEstado"⟩,
  ⟨Constitucion.art133, [.hecho "financiamientoDelBancoDeGuatemalaAlEstadoOEntidadesNoBancarias"], .prohibe, "autorizarFinanciamientoDirectoOIndirectoGarantiaOAval"⟩,
  ⟨Constitucion.art134, [.hecho "creacionDeEntidadDescentralizadaOAutonoma", .minimo "votosDelCongresoEnProporcionDeDosTercios" 1], .requiere, "votoFavorableDeLasDosTercerasPartesDelCongreso"⟩,
  ⟨Constitucion.art137, [.hecho "peticionEnMateriaPolitica", .maximo "diasParaResolverYNotificar" 8], .obliga, "resolverYNotificar"⟩,
  ⟨Constitucion.art137, [.hecho "autoridadNoResuelveLaPeticionPoliticaEnOchoDias"], .afirma, "peticionDenegadaYRecursosDeLey"⟩,
  ⟨Constitucion.art138, [.hecho "invasionPerturbacionGraveDeLaPazActividadesContraLaSeguridadOCalamidadPublica"], .permite, "cesarLaPlenaVigenciaDeLosDerechosDelArticuloEnumerados"⟩,
  ⟨Constitucion.art139, [.hecho "leyDeOrdenPublico"], .prohibe, "afectarElFuncionamientoDeLosOrganismosDelEstadoYPartidos"⟩
]

end Guatemala
