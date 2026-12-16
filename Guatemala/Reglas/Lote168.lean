import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 168: Código Civil, medianería, propiedad horizontal, ocupación, accesión, usufructo y
   servidumbres (arts. 518–888 seleccionados). -/
def reglasLote168 : List Regla := [
  ⟨Civil.art519, [.hecho "propietarioQueLevantaLaParedMedianera", .negativo "laParedResisteLaMayorElevacion"], .obliga, "reconstruirlaASuCosto"⟩,
  ⟨Civil.art521, [.hecho "propietarioQueNoContribuyoALaMayorElevacion"], .derecho, "adquirirLaMedianeriaPagandoProporcionalmenteSuValor"⟩,
  ⟨Civil.art524, [.hecho "ventanaEnParedNoMedianeraContiguaAFincaAjena", .minimo "metrosDeAlturaSobreElSuelo" 3, .maximo "centimetrosDeMallaDeAlambre" 3], .permite, "abrirVentanasConRejaDeHierroYRedDeAlambre"⟩,
  ⟨Civil.art522, [.hecho "propietarioDeParedMedianera"], .derecho, "usarlaEnProporcionALaMancomunidad"⟩,
  ⟨Civil.art537, [.hecho "duenoDePisoQueFaltaGravementeASusObligaciones"], .permite, "juezDeclararLaExclusionDelGoceDeLaUnidad"⟩,
  ⟨Civil.art540, [.hecho "reformasQueAlteranLaEstructuraDelEdificio"], .requiere, "acuerdoDeTodosLosPropietarios"⟩,
  ⟨Civil.art542, [.hecho "estimacionDeUrgenciaDeObras"], .afirma, "correspondeALaMayoriaDeLosPropietariosOAlJuez"⟩,
  ⟨Civil.art553, [.hecho "siniestroQueDestruyeElEdificio"], .afirma, "indemnizacionDelSeguroSeEntregaAlAdministradorConFianza"⟩,
  ⟨Civil.art554, [.hecho "indemnizacionInsuficienteParaReconstruir"], .obliga, "titularesPerjudicadosPagarElCostoAdicionalEnProporcionAlValor"⟩,
  ⟨Civil.art587, [.hecho "concesionarioDePertenenciaMinera"], .afirma, "propietarioDeLasAguasHalladasEnSusLaboresMientrasConserveLaConcesion"⟩,
  ⟨Civil.art589, [.hecho "cosaMuebleOSemovienteSinDueno"], .permite, "adquirirsePorOcupacion"⟩,
  ⟨Civil.art595, [.hecho "tesoroEncontradoEnSueloAjeno"], .afirma, "seDivideEnPartesIgualesEntreElDenunciadorYElDuenoDelSuelo"⟩,
  ⟨Civil.art600, [.hecho "animalBravioOSalvaje"], .permite, "ocupacionPorCazaOPesca"⟩,
  ⟨Civil.art603, [.hecho "cazadorQueHerioAlAnimalDeModoQueNoPuedaEscapar", .hecho "persisteEnPerseguirlo"], .afirma, "elCazadorSeApoderaDelAnimal"⟩,
  ⟨Civil.art604, [.hecho "animalHeridoMuereEnTierraAjenaSinPermiso", .hecho "duenoNiegaElPermiso"], .obliga, "pagarElValorDelAnimalHerido"⟩,
  ⟨Civil.art604, [.hecho "cazadorEntraSinPermisoABuscarlo"], .afirma, "pierdeTodoDerecho"⟩,
  ⟨Civil.art605, [.hecho "animalFerozEscapadoDelEncierro"], .permite, "serDestruidoPorCualquiera"⟩,
  ⟨Civil.art610, [.hecho "animalDomesticoQueSaleDeSuDueno"], .derecho, "reclamarloPagandoLosGastosDeAlimentacion"⟩,
  ⟨Civil.art619, [.hecho "posesionActualYAnterior"], .afirma, "presumenLaPosesionIntermedia"⟩,
  ⟨Civil.art640, [.hecho "poseedorComproEnFeriaOVentaPublica"], .obliga, "propietarioReembolsarElPrecioParaRestituirsela"⟩,
  ⟨Civil.art656, [.hecho "produccionEspontaneaDeLaTierraOCriasDeAnimales"], .afirma, "frutosNaturales"⟩,
  ⟨Civil.art673, [.hecho "cauceAbandonadoPorVariarNaturalmenteElRio"], .afirma, "pertenecenALosDuenosDeLosPrediosRibereños"⟩,
  ⟨Civil.art676, [.hecho "corrienteSegregaPorcionConocidaDeTerreno"], .afirma, "elDuenoConservaLaPropiedadDeLaPorcionSegregada"⟩,
  ⟨Civil.art678, [.hecho "islaFormadaPorAcumulacionDeArrastres"], .afirma, "pertenecenALosDuenosDeLasMargenesMasCercanas"⟩,
  ⟨Civil.art680, [.hecho "cosaArrebatadaPorCorrientesDeAguasPublicas"], .permite, "cualquieraSalvarlaYPresentarlaALaAutoridad"⟩,
  ⟨Civil.art695, [.hecho "mezclaDeDosCosasNoSeparablesSinDetrimento"], .permite, "propietarioEnCuyoPoderOcurrioAdquirirLaMezcla"⟩,
  ⟨Civil.art715, [.hecho "usufructuario"], .derecho, "gozarDelAumentoPorAccesionYDeLasServidumbres"⟩,
  ⟨Civil.art723, [.hecho "usufructuarioSinPrestarGarantia"], .permite, "propietarioRetenerLosBienesComoAdministrador"⟩,
  ⟨Civil.art740, [.hecho "usufructoSobreFincaConEdificioQuePerece"], .derecho, "usufructuarioDisfrutarDelSueloYLosMateriales"⟩,
  ⟨Civil.art742, [.hecho "usufructoPorElTiempoQueTardeUnTerceroEnLlegarACiertaEdad", .negativo "concedidoSoloPorLaExistenciaDelTercero"], .afirma, "subsisteElNumeroDeAnosPrefijados"⟩,
  ⟨Civil.art762, [.hecho "terrenoDeRegadioDivididoEntreDuenos"], .obliga, "losDeLaParteSuperiorDarPasoAlAgua"⟩,
  ⟨Civil.art796, [.hecho "postesOAlambresEnFincaAjenaParaTelefonoOEnergia"], .obliga, "duenoPermitirloMedianteIndemnizacion"⟩,
  ⟨Civil.art804, [.hecho "poseedorDelFundoDominante"], .permite, "adquirirLaServidumbreAunqueSeaDeMalaFe"⟩,
  ⟨Civil.art812, [.hecho "cambioDeSitioDeServidumbre", .hecho "notoriaVentajaSinDanoAlPredioSirviente"], .permite, "aInstanciasDelDuenoDelPredioDominante"⟩,
  ⟨Civil.art843, [.hecho "unificacionDeFincasConAlgunaHipotecada", .negativo "convenioConAcreedoresHipotecarios"], .prohibe, "unificarlasEnElRegistro"⟩,
  ⟨Civil.art848, [.hecho "inmuebleRematadoEnEjecucionNoHipotecaria"], .afirma, "pasaAlAdquirenteConGravamenesInscritosAntesDeLaAnotacionDeLaDemanda"⟩,
  ⟨Civil.art860, [.hecho "creditoRepresentadoPorCedulasHipotecarias"], .permite, "constituirHipotecaSinAcreedorYEmitirCedulasAFavorDelDuenoDelInmueble"⟩,
  ⟨Civil.art864, [.hecho "bancoDeCreditoTerritorial"], .permite, "emitirCedulasOBonosHipotecariosPorElImporteTotalDeLosPrestamos"⟩,
  ⟨Civil.art865, [.hecho "hipotecaDeCedulas"], .requiere, "escrituraPublica"⟩
]

end Guatemala
