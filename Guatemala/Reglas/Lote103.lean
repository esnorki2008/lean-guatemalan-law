import Guatemala.Textos.Comercio

namespace Guatemala

/- Lote 103: Código de Comercio (Decreto 2-70), arts. 2–290: comerciantes, sociedades mercantiles
   (colectiva, comandita, responsabilidad limitada, anónima), administración, disolución, liquidación,
   fusión, auxiliares de comercio y agentes. -/
def reglasLote103 : List Regla := [
  ⟨Comercio.art7, [.hecho "incapazQueAdquierePorHerenciaOEmpresaMercantil"], .afirma, "juezDecideConInformeDeExpertoSiContinuaLaNegociacion"⟩,
  ⟨Comercio.art8, [.hecho "extranjeroQueEjerceElComercio"], .requiere, "inscripcionConformeALasDisposicionesLegales"⟩,
  ⟨Comercio.art12, [.hecho "bancoAseguradoraAfianzadoraOAnaloga"], .afirma, "seRigePorSusLeyesEspecialesYSupletoriamenteElCodigo"⟩,
  ⟨Comercio.art15, [.hecho "sociedadMercantil"], .afirma, "seRigePorLaEscrituraSocialYElCodigo"⟩,
  ⟨Comercio.art31, [.hecho "cosaCiertaNoFungibleAportadaSoloParaUsoFrutosOProductos"], .afirma, "riesgoDelSocioPropietario"⟩,
  ⟨Comercio.art47, [.hecho "administradorOGerenteNombrado"], .afirma, "todasLasFacultadesParaRepresentarJudicialmenteALaSociedad"⟩,
  ⟨Comercio.art54, [.hecho "administradorSinFacultadesParaUnNegocio"], .afirma, "losSociosResuelven"⟩,
  ⟨Comercio.art56, [.hecho "todosLosSociosSonAdministradores"], .obliga, "darseCuentaReciprocaDeLaAdministracion"⟩,
  ⟨Comercio.art70, [.hecho "personaNoSocioComanditadoQueHaceFigurarSuNombreEnLaRazonSocial"], .afirma, "obligadaEnFavorDeTercerosComoComanditado"⟩,
  ⟨Comercio.art74, [.hecho "socioComanditarioQueAsisteAJuntasConVozSinVoto"], .afirma, "noEsActoDeAdministracion"⟩,
  ⟨Comercio.art84, [.hecho "personaExtranaQueHaceFigurarSuNombreEnLaRazonSocialDeSociedadLimitada"], .afirma, "respondeHastaElMontoDeLaMayorAportacion"⟩,
  ⟨Comercio.art87, [.hecho "sociedadAnonima"], .requiere, "denominacionConLaLeyendaSociedadAnonimaOSA"⟩,
  ⟨Comercio.art88, [.hecho "capitalAutorizadoDeSociedadAnonima"], .afirma, "sumaMaximaEmisibleSinFormalizarAumento"⟩,
  ⟨Comercio.art91, [.hecho "accionesPagadasConAportacionesEnEspecie"], .requiere, "cumplirElArticuloVeintisiete"⟩,
  ⟨Comercio.art103, [.hecho "accionSuscritaConLlamamientosCubiertos", .negativo "pactoEnContrarioEnLaEscritura"], .derecho, "votoDelTenedor"⟩,
  ⟨Comercio.art105, [.hecho "accionista"], .derecho, "participarEnUtilidadesYPatrimonioYEnLasAsambleas"⟩,
  ⟨Comercio.art109, [.hecho "transferenteDeCertificadosProvisionales"], .obliga, "registrarElTraspasoEnLaSociedad"⟩,
  ⟨Comercio.art123, [.hecho "modificacionDeIndicacionesDeTitulosOCertificados"], .obliga, "canjearYAnularLosTitulos"⟩,
  ⟨Comercio.art136, [.hecho "asambleaGeneral"], .permite, "designarEjecutoresEspecialesDeSusAcuerdos"⟩,
  ⟨Comercio.art142, [.hecho "asambleaAnualNoConvocada"], .permite, "accionistaPromoverJudicialmenteLaConvocatoria"⟩,
  ⟨Comercio.art152, [.hecho "desintegracionDelQuorumDePresencia", .hecho "acuerdosConMayoriasLegales"], .permite, "continuarLaAsamblea"⟩,
  ⟨Comercio.art165, [.hecho "escrituraSocialQueLoAutorizaExpresamente"], .permite, "administradorSerRepresentadoPorOtroAdministradorConCarta"⟩,
  ⟨Comercio.art168, [.hecho "escrituraSocialQueDisponeAdministradoresSuplentes"], .afirma, "suplentesLlenanVacantesTemporalesODefinitivas"⟩,
  ⟨Comercio.art172, [.hecho "administradoresDeSociedadAnonima"], .afirma, "solidariamenteResponsablesDeLaEfectividadDeLasAportaciones"⟩,
  ⟨Comercio.art177, [.hecho "accionDeAcreedoresContraAdministradoresNoEjercidaPorLaSociedad"], .permite, "acreedoresDirigirseContraLosAdministradores"⟩,
  ⟨Comercio.art182, [.hecho "gerente"], .derecho, "facultadesDeLaEscrituraSocialYDelConsejoDeAdministracion"⟩,
  ⟨Comercio.art186, [.hecho "noSeDesignanAuditoresOComisarios"], .derecho, "accionistasExaminarLaContabilidadPorSiOPorExpertos"⟩,
  ⟨Comercio.art188, [.hecho "auditorOComisario"], .obliga, "fiscalizarLaAdministracionYExaminarElBalance"⟩,
  ⟨Comercio.art201, [.hecho "socioComanditadoQueCesaComoAdministrador"], .exime, "responsabilidadPorObligacionesPosterioresALaInscripcionDelCese"⟩,
  ⟨Comercio.art207, [.hecho "aumentoDeCapitalSocial"], .permite, "pagoEnDineroOBienesOPorCompensacionDeCreditos"⟩,
  ⟨Comercio.art210, [.hecho "reduccionDelCapital"], .permite, "disminuirAportacionesValorNominalOAmortizarAcciones"⟩,
  ⟨Comercio.art214, [.hecho "sociedadExtranjeraQueOperaEnElPais"], .requiere, "cumplirLasDisposicionesDelCodigo"⟩,
  ⟨Comercio.art220, [.hecho "sociedadExtranjeraSoloParteEnJuicioOGestion"], .exime, "autorizacionYRegistroEnElPais"⟩,
  ⟨Comercio.art226, [.hecho "socioQueIncumpleObligacionesDeLaEscrituraOElCodigo"], .permite, "excluirloDeLaSociedad"⟩,
  ⟨Comercio.art231, [.hecho "sociedadPorAccionesQueCambiaObjetoOProrrogaDuracion"], .derecho, "socioDisidenteObtenerSuSeparacion"⟩,
  ⟨Comercio.art238, [.hecho "transcursoDelPlazoDeLaEscrituraSocial"], .afirma, "disolucionDeLaSociedad"⟩,
  ⟨Comercio.art242, [.hecho "liquidacionSinPactoEnLaEscritura"], .afirma, "liquidadoresNombradosPorAcuerdoDeLosSocios"⟩,
  ⟨Comercio.art251, [.hecho "liquidacionDeSociedadAccionada"], .obliga, "liquidadoresDistribuirElRemanenteEntreLosSocios"⟩,
  ⟨Comercio.art254, [.hecho "sociedadEnLiquidacion"], .afirma, "continuaRigiendoseCompatiblementePorLaEscrituraYElCodigo"⟩,
  ⟨Comercio.art256, [.hecho "fusionDeSociedades"], .permite, "crearNuevaSociedadODisolverlasOAbsorcion"⟩,
  ⟨Comercio.art264, [.hecho "factor"], .requiere, "capacidadParaRepresentarAOtroSegunLasLeyesCiviles"⟩,
  ⟨Comercio.art266, [.hecho "factorSinMandatoConRepresentacion"], .afirma, "facultadParaOperacionesYContratosCorrientesDeLaEmpresa"⟩,
  ⟨Comercio.art275, [.hecho "dependienteViajero"], .afirma, "autorizadoParaOperarYRecibirElPrecioDeLasMercaderiasVendidas"⟩,
  ⟨Comercio.art278, [.hecho "dependiente"], .prohibe, "derogarOModificarLasCondicionesGeneralesDeContratacion"⟩,
  ⟨Comercio.art282, [.hecho "principalQueCambiaLasCondicionesDelAgenteDependiente"], .afirma, "lasModificacionesObliganAlAgente"⟩,
  ⟨Comercio.art284, [.hecho "agenteDeComercio", .negativo "autorizacionExpresaDelPrincipal"], .prohibe, "contratarCobrarOConcederDescuentosEnNombreDelPrincipal"⟩
]

end Guatemala
