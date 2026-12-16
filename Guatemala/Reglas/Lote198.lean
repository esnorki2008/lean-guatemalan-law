import Guatemala.Textos.Monetaria
import Guatemala.Textos.SupervisionFinanciera
import Guatemala.Textos.SociedadesFinancieras

namespace Guatemala

/- Lote 198: Ley Monetaria (Decreto 17-2002), Ley de Supervisión Financiera (Decreto 18-2002)
   y Ley de Sociedades Financieras Privadas (Decreto-Ley 208). Se omite el art. 15 de la Ley de
   Supervisión Financiera por la sentencia de la Corte de Constitucionalidad que lo afecta. -/
def reglasLote198 : List Regla := [
  ⟨Monetaria.art1, [.hecho "unidadMonetariaDeGuatemala"], .afirma, "quetzalDivididoEnCienCentavos"⟩,
  ⟨Monetaria.art2, [.hecho "emisionDeBilletesYMonedasEnLaRepublica"], .afirma, "soloElBancoDeGuatemalaPuedeEmitir"⟩,
  ⟨Monetaria.art3, [.hecho "personaDistintaDelBancoCentralQueHaceCircularPromesasDePagoAlPortadorOFichasComoMoneda"], .afirma, "sancionadaConLasPenasDelCodigoPenal"⟩,
  ⟨Monetaria.art4, [.hecho "impresionDeBilletesOAcunacionDeMonedas"], .requiere, "cantidadesYCondicionesAprobadasPorLaJuntaMonetaria"⟩,
  ⟨Monetaria.art5, [.hecho "impresionOAcunacionEnFormaOCantidadNoDispuestaPorLaJuntaMonetaria"], .afirma, "responsabilidadYPenasDelCodigoPenal"⟩,
  ⟨Monetaria.art6, [.hecho "actoONegocioDeContenidoDinerario", .negativo "pactoExpresoEnContrario"], .afirma, "quetzalEsMonedaDeCuentaYMedioDePagoConPoderLiberatorio"⟩,
  ⟨Monetaria.art6, [.hecho "honorariosSueldosSalariosOComisionesPorTrabajoOServicios"], .permite, "pactarLibrementeElPagoEnDivisas"⟩,
  ⟨Monetaria.art7, [.hecho "canjeDeBilletesOMonedasNacionalesDeCualquierSerie"], .obliga, "bancoDeGuatemalaCambiarloALaVistaYSinCargos"⟩,
  ⟨Monetaria.art8, [.hecho "billeteDeterioradoPorElUsoInadecuadoParaCirculacion", .negativo "identificacionImposible"], .obliga, "bancoDeGuatemalaAmortizarloYCanjearlo"⟩,
  ⟨Monetaria.art8, [.hecho "billeteConPerdidaDeMasDeDosQuintasPartesDeSuSuperficie"], .exime, "bancoDeGuatemalaDeLaObligacionDeCanje"⟩,
  ⟨Monetaria.art8, [.hecho "monedaConSenalesDeLimadurasRecortesOPerforaciones"], .exime, "bancoDeGuatemalaDeLaObligacionDeCanje"⟩,
  ⟨Monetaria.art9, [.hecho "monedaNacional"], .afirma, "libreConvertibilidadExternaYMovilidadDeCapitales"⟩,
  ⟨Monetaria.art11, [.hecho "billeteDeCirculacion"], .afirma, "denominacionesDeUnoCincoDiezVeinteCincuentaCienDoscientosQuinientosYMilQuetzales"⟩,
  ⟨Monetaria.art14, [.hecho "aleacionDeMoneda", .intervalo "porcentajeDeToleranciaEnAleacion" 0 2], .permite, "ponerLaMonedaEnCirculacion"⟩,
  ⟨Monetaria.art21, [.hecho "reproduccionDeBilletesDelBancoDeGuatemala", .negativo "autorizacionExpresaDelBancoCentral"], .prohibe, "reproducirGrabarOImprimirBilletes"⟩,
  ⟨Monetaria.art22, [.hecho "billetesMonedasYMetalesPreciosos"], .afirma, "libreTenenciaImportacionExportacionYComercializacion"⟩,
  ⟨Monetaria.art23, [.hecho "especieMonetariaDeCursoLegal"], .exime, "impuestosTasasArbitriosYContribuciones"⟩,
  ⟨Monetaria.art23, [.hecho "operacionDeCanjeMonetarioConformeALaLey"], .exime, "impuestosTasasArbitriosYContribuciones"⟩,
  ⟨Monetaria.art24, [.hecho "reformaALeyMonetaria"], .requiere, "votoDeDosTercerasPartesDeLosDiputados"⟩,
  ⟨SupervisionFinanciera.art5, [.hecho "nombramientoDelSuperintendenteDeBancos"], .requiere, "presidenteDeLaRepublicaEligeDeTernaDeLaJuntaMonetariaConTresCuartasPartes"⟩,
  ⟨SupervisionFinanciera.art5, [.hecho "superintendenteDeBancosNombrado", .intervalo "anosDelPeriodo" 4 4], .afirma, "periodoDeCuatroAnos"⟩,
  ⟨SupervisionFinanciera.art6, [.hecho "aspiranteASuperintendenteDeBancos", .minimo "edadEnAnos" 31], .requiere, "guatemaltecoDeOrigenEnGoceDeDerechosCiudadanosYReconocidaProbidad"⟩,
  ⟨SupervisionFinanciera.art8, [.hecho "superintendenteDeBancos"], .obliga, "dedicarseATiempoCompleto"⟩,
  ⟨SupervisionFinanciera.art8, [.hecho "superintendenteDeBancos"], .prohibe, "ejercerOtroCargoPublicoOPrivadoRemuneradoONo"⟩,
  ⟨SupervisionFinanciera.art10, [.hecho "ausenciaOImpedimentoTemporalDelSuperintendente"], .afirma, "loSustituyeUnIntendenteDesignadoPorLaJuntaMonetaria"⟩,
  ⟨SupervisionFinanciera.art12, [.hecho "vacanciaDelSuperintendenteSinSucesorNombrado"], .afirma, "actuaElIntendenteDesignadoPorLaJuntaMonetaria"⟩,
  ⟨SupervisionFinanciera.art13, [.hecho "superintendenteOSubalternoDeLaSuperintendencia"], .prohibe, "serDirectorFuncionarioEmpleadoOAsesorDeEntidadesSupervisadas"⟩,
  ⟨SupervisionFinanciera.art19, [.hecho "cuestionLitigiosaEntreTercerosYEntidadSupervisada"], .afirma, "correspondeALosTribunalesOrdinarios"⟩,
  ⟨SupervisionFinanciera.art20, [.hecho "resolucionDelSuperintendenteSobreVigilanciaEInspeccion", .negativo "aprobadaPorLaJuntaMonetaria"], .permite, "apelacionAnteLaJuntaMonetaria"⟩,
  ⟨SupervisionFinanciera.art20, [.hecho "recursoDeApelacionContraResolucionDelSuperintendente", .maximo "diasDesdeLaNotificacion" 10], .afirma, "apelacionEnTiempo"⟩,
  ⟨SociedadesFinancieras.art2, [.hecho "sociedadFinancieraPrivada"], .requiere, "constituirseComoSociedadAnonima"⟩,
  ⟨SociedadesFinancieras.art8, [.hecho "constitucionDeSociedadFinanciera", .minimo "capitalPagadoEnQuetzales" 1000000], .afirma, "capitalMinimoCumplido"⟩,
  ⟨SociedadesFinancieras.art19, [.hecho "leyDeSociedadesFinancierasPrivadas"], .afirma, "prevaleceSobreCualquierLeyOReglamentoQueSeOponga"⟩
]

end Guatemala
