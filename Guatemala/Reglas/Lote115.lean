import Guatemala.Textos.Civil

namespace Guatemala

/- Lote 115: Código Civil (Decreto Ley 106), arts. 1803–2174: compraventa, arrendamiento, mutuo, comodato,
   depósito, obra, renta vitalicia, transacción y compromiso. -/
def reglasLote115 : List Regla := [
  ⟨Civil.art1803, [.hecho "cosaQueDebeEntregarseEnLugarDeterminado"], .afirma, "compraCelebradaBajoCondicionDeQueLaCosaLlegueAlDestino"⟩,
  ⟨Civil.art1810, [.hecho "entregaDeLaCosaVendida"], .afirma, "puedeSerRealSimbolicaOLegal"⟩,
  ⟨Civil.art1816, [.hecho "vendedorQueConsumeAlteraOEnajenaLasCosasVendidasDespuesDePerfeccionadaLaVenta"], .afirma, "compradorPuedeExigirOtrasEquivalentes"⟩,
  ⟨Civil.art1821, [.hecho "compradorQueNoPuedePagarInmediatamenteLaDiferencia"], .obliga, "vendedorConcederleUnTerminoParaElPago"⟩,
  ⟨Civil.art1840, [.hecho "vendedor"], .permite, "reservarseLaEntregaMaterialHastaQueSeHayaPagadoElPrecio"⟩,
  ⟨Civil.art1844, [.hecho "partesDeCompraventa"], .permite, "estipularQueLaVentaSeRescindeSiNoSePagaElPrecioEnDiaDeterminado"⟩,
  ⟨Civil.art1896, [.hecho "arrendamientoDeBienesNacionalesMunicipalesOAutonomos"], .afirma, "sujetoASusLeyesRespectivasYSubsidiariamenteAlCodigo"⟩,
  ⟨Civil.art1898, [.hecho "arrendadorDeBuenaFeDeCosaAjena", .hecho "presentaOtraDeIgualesOMejoresCondiciones"], .afirma, "seLibraDeResponsabilidad"⟩,
  ⟨Civil.art1910, [.hecho "deteriorosOrdinariosPorCulpaDelArrendatario"], .afirma, "reparacionesLocativasACargoDelArrendatario"⟩,
  ⟨Civil.art1916, [.hecho "mejoraQueImpideLaDestruccionODeteriorodeLaCosa"], .afirma, "mejoraNecesaria"⟩,
  ⟨Civil.art1919, [.hecho "arrendador"], .permite, "autorizarAlArrendatarioAInvertirUnaOMasRentasEnMejorarLaCosa"⟩,
  ⟨Civil.art1922, [.hecho "tasacionDeMejoras"], .afirma, "seArreglaAlConvenioDeLasPartesYALoGastadoEnPonerlasYConservarlas"⟩,
  ⟨Civil.art1933, [.hecho "gastosCorrientesPorDisposicionesDeLimpiezaSalubridadEHigiene", .negativo "modificacionesOMejorasPermanentes"], .afirma, "aCargoDelArrendatario"⟩,
  ⟨Civil.art1937, [.hecho "inquilinoAlFinDelArrendamiento"], .obliga, "devolverLaCasaOLocalEnElEstadoEnQueFueEntregado"⟩,
  ⟨Civil.art1941, [.hecho "leyEspecialDeInquilinatoOLeyDeEmergencia"], .afirma, "prevaleceSobreLasDisposicionesDelCapituloDeArrendamiento"⟩,
  ⟨Civil.art1945, [.hecho "mutuanteQueIgnorabaLosViciosOcultosDeLaCosa"], .afirma, "soloSufreLaReduccionProporcionalDeSuValor"⟩,
  ⟨Civil.art1947, [.hecho "interesLegal"], .afirma, "promedioPonderadoDeTasasActivasMenosDosPuntosPorcentuales"⟩,
  ⟨Civil.art1947, [.hecho "faltaDePublicacionODudaSobreLaTasa"], .requiere, "informeDeLaSuperintendenciaDeBancosDefinitivo"⟩,
  ⟨Civil.art1954, [.hecho "mutuarioSinPosibilidadDeRestituirEnGenero"], .permite, "pagarElValorDeLaCosaElDiaEnQueDebiaDevolverse"⟩,
  ⟨Civil.art1970, [.hecho "cosaHalladaPorElComodante"], .permite, "retenerlaRestituyendoElPrecioOQuedarseConElPrecio"⟩,
  ⟨Civil.art1987, [.hecho "depositoHechoPorApoderadoOAdministradorCuyoCargoTermino"], .obliga, "devolverLaCosaAlDuenoOASuNuevoRepresentante"⟩,
  ⟨Civil.art1992, [.hecho "depositoSinPlazo"], .permite, "depositarioDevolverLaCosaAvisandoConPrudenteAnticipacion"⟩,
  ⟨Civil.art2024, [.hecho "obraAjustadaSinDesignarNumeroDePiezasOMedidaTotal"], .permite, "resolverseElContratoPorUnoYOtroContratanteAlConcluirLasPartesDesignadas"⟩,
  ⟨Civil.art2031, [.hecho "variosProfesionalesEnUnMismoAsunto"], .derecho, "retribucionProporcionalALosServiciosYReembolsoDeGastos"⟩,
  ⟨Civil.art2129, [.hecho "garantiaDeRentaDisminuidaOInsuficiente"], .permite, "rentistaSolicitarSuAmpliacion"⟩,
  ⟨Civil.art2135, [.hecho "terceroRentistaATituloGratuito", .negativo "facultadExpresaDeQuienEstablecioLaRenta"], .prohibe, "enajenarOGravarSuDerechoALaRenta"⟩,
  ⟨Civil.art2144, [.hecho "loteriasORifasPermitidas"], .afirma, "sujetasALeyesYReglamentosEspeciales"⟩,
  ⟨Civil.art2161, [.hecho "administradorDeBienesNacionalesOMunicipales"], .requiere, "autorizacionOAprobacionDelEjecutivoParaTransigir"⟩,
  ⟨Civil.art2164, [.hecho "depositario"], .prohibe, "transigirSobreLaCosaObjetoDelDeposito"⟩,
  ⟨Civil.art2165, [.hecho "socioAdministradorORepresentanteQueTransigeSobreBienesDeLaSociedad"], .requiere, "autorizacionExpresa"⟩,
  ⟨Civil.art2167, [.hecho "errorDeCalculoEnLaTransaccion"], .afirma, "debeEnmendarseYNoEsCausaDeNulidad"⟩,
  ⟨Civil.art2169, [.hecho "transaccion"], .requiere, "constarPorEscritoEnEscrituraPublicaDocumentoPrivadoLegalizadoOActaJudicial"⟩,
  ⟨Civil.art2172, [.hecho "asuntoEnQueEstaProhibidoTransigir"], .prohibe, "someterloAArbitros"⟩,
  ⟨Civil.art2173, [.hecho "conyugeQueComprometeEnArbitrosNegociosQueAfectanBienesComunes", .negativo "consentimientoDelOtroConyuge"], .prohibe, "comprometerlosEnArbitros"⟩,
  ⟨Civil.art2174, [.hecho "representanteDeMenorIncapazOAusente"], .requiere, "autorizacionJudicialParaComprometerEnArbitros"⟩
]

end Guatemala
