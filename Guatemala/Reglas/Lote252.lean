import Guatemala.Textos.ReservasTerritoriales

namespace Guatemala

/- Lote 252. Reservas territoriales. Los límites de área y frente son simultáneos.
   Se omiten el fragmento truncado del art. 19 y pasajes con alertas de inconstitucionalidad. -/
def reglasLote252 : List Regla := [
  ⟨ReservasTerritoriales.art1, [.hecho "terrenoHaciaInteriorDesdeLineaSuperiorDeMareas", .maximo "distanciaEnMetros" 3000], .afirma, "dentroDeFranjaGeograficaOceanica"⟩,
  ⟨ReservasTerritoriales.art3, [.hecho "institucionPublicaConRelacionDirectaYParticularAlAreaArrendable"], .obliga, "coordinarSegunCompetenciasParaResolverSolicitudesOCRET"⟩,
  ⟨ReservasTerritoriales.art4, [.hecho "inmuebleEnReservaTerritorial", .negativo "documentacionLegalmenteConstituida", .negativo "derechoAdquiridoAnterior"], .prohibe, "titulacionSupletoria"⟩,
  ⟨ReservasTerritoriales.art5, [.hecho "personaJuridicaSolicitaArrendamientoDeReserva"], .requiere, "constitucionLegalEnGuatemala"⟩,
  ⟨ReservasTerritoriales.art6, [.hecho "arrendamientoReservaOceanicaParaViviendaYRecreacion", .maximo "superficieMetrosCuadrados" 2000, .maximo "anchoSobreCostaMetros" 80], .afirma, "dentroDeLimitesDimensionales"⟩,
  ⟨ReservasTerritoriales.art6, [.hecho "arrendamientoReservaOceanicaParaFinesIndustriales", .maximo "superficieMetrosCuadrados" 20000, .maximo "anchoSobreCostaMetros" 250], .afirma, "dentroDeLimitesDimensionales"⟩,
  ⟨ReservasTerritoriales.art7, [.hecho "concesionArrendamientoReservaTerritorial"], .requiere, "solicitarOpinionPrevia"⟩,
  ⟨ReservasTerritoriales.art8, [.hecho "franjaDeCincuentaMetrosDesdeLineaSuperiorDeMarea", .hecho "desocupadaAlEmitirseDecreto126_97"], .prohibe, "arrendarFranjaDePlayaPublica"⟩,
  ⟨ReservasTerritoriales.art9, [.hecho "arrendamientoReservaParaVivienda", .minimo "aniosPlazoInicial" 31], .prohibe, "concederPlazoInicialSolicitado"⟩,
  ⟨ReservasTerritoriales.art10, [.hecho "arrendamientoDeReservaTerritorial"], .afirma, "rentaAnualSegunDestinoYDimensiones"⟩,
  ⟨ReservasTerritoriales.art11, [.hecho "acuerdoDeOtraFormaDePagoRentaOCRET"], .requiere, "anticipoMinimoDelVeintePorCientoDeCuotaAnual"⟩,
  ⟨ReservasTerritoriales.art12, [.hecho "ocret"], .obliga, "registrarContratosYAnotarPagosDeRenta"⟩,
  ⟨ReservasTerritoriales.art13, [.hecho "rentaOCRETProvenienteDeAreaProtegida"], .afirma, "cuarentaPorCientoParaConservacionYManejo"⟩,
  ⟨ReservasTerritoriales.art14, [.hecho "retrasoDeSeisMesesEnRentaDeReserva"], .obliga, "ocretRequerirPagoYDarTreintaDias"⟩,
  ⟨ReservasTerritoriales.art16, [.hecho "ocret"], .obliga, "mantenerCatastroActualizadoConMapas"⟩,
  ⟨ReservasTerritoriales.art17, [.hecho "solicitudDeArrendamientoDeReserva"], .requiere, "presentacionPersonalAnteOCRETConIdentificacion"⟩,
  ⟨ReservasTerritoriales.art18, [.hecho "solicitudCumpleArticulo17Decreto126_97"], .obliga, "ordenarFormacionDelExpedienteOCRET"⟩,
  ⟨ReservasTerritoriales.art20, [.hecho "resolucionAdversaDeOCRET"], .permite, "impugnarPorRevocatoria"⟩,
  ⟨ReservasTerritoriales.art21, [.hecho "resolucionFirmeDeOtorgamientoDeArrendamientoOCRET"], .obliga, "suscribirInstrumentoPublicoQueTranscribaResolucion"⟩,
  ⟨ReservasTerritoriales.art22, [.hecho "arrendatarioDeReservaTerritorial"], .prohibe, "subarrendarInmueble"⟩,
  ⟨ReservasTerritoriales.art23, [.hecho "sucesionHereditariaDeArrendamientoDeReserva"], .requiere, "certificacionDelAutoDeDeclaratoriaDeHerederos"⟩,
  ⟨ReservasTerritoriales.art24, [.hecho "arrendatarioDeReservaTerritorial"], .obliga, "pagarRentaEnFormaYTiempoDelContrato"⟩,
  ⟨ReservasTerritoriales.art25, [.hecho "solicitudDeProrrogaArrendamientoOCRET"], .requiere, "adjuntarReciboDelUltimoPago"⟩,
  ⟨ReservasTerritoriales.art26, [.hecho "arrendatarioDeReservaTerritorial"], .prohibe, "cederSoloParteDelBienArrendado"⟩,
  ⟨ReservasTerritoriales.art28, [.hecho "expedienteEnCursoAlIniciarDecreto126_97"], .afirma, "continuaTramiteConformeDecreto126_97"⟩,
  ⟨ReservasTerritoriales.art29, [.hecho "casoNoPrevistoDecreto126_97"], .afirma, "integracionPorLOJCPCMYLeyContenciosoAdministrativo"⟩,
  ⟨ReservasTerritoriales.art30, [.hecho "inicioDecreto126_97ConInmuebleEnReserva"], .obliga, "actualizarAvaluosYRentasSegunArticulo10"⟩,
  ⟨ReservasTerritoriales.art31, [.hecho "contratoDeReservaVigenteAlInicioDecreto126_97"], .afirma, "continuaHastaPlazoPactadoSegunTablasVigentes"⟩,
  ⟨ReservasTerritoriales.art32, [.hecho "poseedorDeInmuebleEnReservaAlInicioDecreto126_97", .negativo "contratoDeArrendamiento"], .obliga, "legalizarSituacionDentroDeSeisMesesDesdeVigencia"⟩,
  ⟨ReservasTerritoriales.art33, [.hecho "ocupacionIlegalDeReservaPorParticular"], .permite, "ocretIniciarAccionJudicialDeDesalojo"⟩,
  ⟨ReservasTerritoriales.art34, [.hecho "entradaEnVigorDecreto126_97"], .obliga, "magaEmitirReglamentoDentroDeSesentaDiasDesdeVigencia"⟩
]

end Guatemala
