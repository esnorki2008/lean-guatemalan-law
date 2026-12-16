import Guatemala.Textos.Trabajo

namespace Guatemala

/- Lote 176: Código de Trabajo (Decreto 1441), artículos restantes con reglas explícitas: definiciones,
   contrato, contrato colectivo, terminación, salario inembargable, vacaciones, riesgos de trabajo y
   organización de los tribunales de trabajo. -/
def reglasLote176 : List Regla := [
  ⟨Trabajo.art1, [.hecho "codigoDeTrabajo"], .afirma, "regulaDerechosYObligacionesDePatronosYTrabajadores"⟩,
  ⟨Trabajo.art2, [.hecho "personaIndividualOJuridicaQueUtilizaServiciosDeTrabajadores"], .afirma, "patrono"⟩,
  ⟨Trabajo.art3, [.hecho "personaIndividualQuePrestaServiciosAUnPatrono"], .afirma, "trabajador"⟩,
  ⟨Trabajo.art5, [.hecho "intermediarioQueContrataEnNombrePropio"], .afirma, "patronoObligadoSolidariamenteConElIntermediario"⟩,
  ⟨Trabajo.art9, [.hecho "ordenesOInstruccionesATrabajadores"], .prohibe, "usarIdiomasExtranjeros"⟩,
  ⟨Trabajo.art14, [.hecho "establecimientoParaUsoDeTrabajadores"], .prohibe, "discriminarPorRazaReligionCredoPoliticoOSituacionEconomica"⟩,
  ⟨Trabajo.art17, [.hecho "interpretacionDelCodigoDeTrabajo"], .requiere, "tomarEnCuentaElInteresDeLosTrabajadoresEnArmoniaConLaConvenienciaSocial"⟩,
  ⟨Trabajo.art21, [.hecho "contratoSinServicioExpresamenteDeterminado"], .afirma, "trabajadorObligadoAlServicioCompatibleConSusFuerzasYAptitudes"⟩,
  ⟨Trabajo.art24, [.hecho "incumplimientoDelContratoDeTrabajo"], .afirma, "obligaSoloALaResponsabilidadEconomicaRespectiva"⟩,
  ⟨Trabajo.art29, [.hecho "contratoEscritoDeTrabajo"], .requiere, "nombresFechaDeInicioServiciosYSalario"⟩,
  ⟨Trabajo.art40, [.hecho "contratoColectivoDeTrabajo"], .requiere, "nombreDeLasPartesEmpresaOLugarDeTrabajoYLasEstipulacionesDelContratoIndividual"⟩,
  ⟨Trabajo.art42, [.hecho "variosContratosColectivosEnLaMismaEmpresa"], .afirma, "coexistenYLasMayoresVentajasSeAplicanATrabajoEnIgualesCondiciones"⟩,
  ⟨Trabajo.art45, [.hecho "sindicatoQueSuscribeContratoColectivo"], .afirma, "respondePorLasObligacionesDeCadaUnoDeSusMiembros"⟩,
  ⟨Trabajo.art56, [.hecho "pactoColectivoEnVigor", .hecho "solicitudConjuntaDeLasPartesPorEscrito"], .permite, "organismoEjecutivoRevisarlo"⟩,
  ⟨Trabajo.art60, [.hecho "reglamentoInteriorDeTrabajo"], .requiere, "reglasTecnicasAdministrativasHigieneYSeguridad"⟩,
  ⟨Trabajo.art85, [.hecho "muerteDelTrabajadorSinProteccionDelIgss", .hecho "empresaConVeinteOMasTrabajadores", .maximo "mesesDeIndemnizacion" 15], .obliga, "patronoPagarUnMesDeSalarioPorAnoDeServicios"⟩,
  ⟨Trabajo.art85, [.hecho "muerteDelTrabajadorSinProteccionDelIgss", .hecho "empresaConMenosDeVeinteTrabajadores", .maximo "mesesDeIndemnizacion" 10], .obliga, "patronoPagarUnMesDeSalarioPorAnoDeServicios"⟩,
  ⟨Trabajo.art89, [.hecho "trabajoIgualEnPuestoYEficienciaYAntiguedadIguales"], .afirma, "correspondeSalarioIgual"⟩,
  ⟨Trabajo.art93, [.hecho "periodoDePago"], .obliga, "liquidarElSalarioCompleto"⟩,
  ⟨Trabajo.art96, [.hecho "salarioMinimo"], .afirma, "inembargable"⟩,
  ⟨Trabajo.art96, [.hecho "salarioNoMinimo", .maximo "quetzalesDeSalarioMensual" 30], .afirma, "inembargable"⟩,
  ⟨Trabajo.art96, [.hecho "salarioMensual", .intervalo "quetzalesDeSalarioMensual" 31 99], .afirma, "inembargableNoventaPorCiento"⟩,
  ⟨Trabajo.art96, [.hecho "salarioMensual", .intervalo "quetzalesDeSalarioMensual" 100 199], .afirma, "inembargableOchentaYCincoPorCiento"⟩,
  ⟨Trabajo.art96, [.hecho "salarioMensual", .intervalo "quetzalesDeSalarioMensual" 200 299], .afirma, "inembargableOchentaPorCiento"⟩,
  ⟨Trabajo.art134, [.hecho "empresaAgricolaOGanadera", .intervalo "mesesDePromedioDeRemuneraciones" 3 3], .afirma, "salarioDeVacacionesPromedioDeLosUltimosTresMeses"⟩,
  ⟨Trabajo.art134, [.hecho "salarioDeVacaciones", .negativo "empresaAgricolaOGanadera", .intervalo "mesesDePromedioDeRemuneraciones" 12 12], .afirma, "salarioDeVacacionesPromedioDelUltimoAno"⟩,
  ⟨Trabajo.art134, [.hecho "salarioDeVacaciones"], .obliga, "pagarseAnticipadamente"⟩,
  ⟨Trabajo.art135, [.hecho "faltaInjustificadaDeAsistencia", .negativo "salarioPagado"], .afirma, "noSeDescuentaDelPeriodoDeVacaciones"⟩,
  ⟨Trabajo.art197, [.hecho "empleadorNoCumplePrevencionDeAccidentes", .hecho "accidenteConMuerteIncapacidadPermanenteOPerdidaDeMiembroPrincipal"], .obliga, "indemnizarLosPerjuiciosAdemasDeLasPrestacionesDeSeguridadSocial"⟩,
  ⟨Trabajo.art201, [.hecho "laborOInstalacionQuePuedeDanarLaSaludDeLosTrabajadores"], .afirma, "insalubre"⟩,
  ⟨Trabajo.art215, [.hecho "sindicatoDeTrabajadoresDeUnaMismaProfesionUOficio"], .afirma, "sindicatoGremial"⟩,
  ⟨Trabajo.art284, [.hecho "tribunalesDeTrabajoYPrevisionSocial"], .afirma, "juzgadosTribunalesDeConciliacionYArbitrajeYSalasDeApelaciones"⟩,
  ⟨Trabajo.art295, [.hecho "representantesDeTrabajadoresYEmpleadores", .negativo "propuestosAntesDelUltimoDiaHabilDeNoviembre"], .afirma, "laCorteSupremaPuedeDesignarlosLibremente"⟩,
  ⟨Trabajo.art298, [.hecho "tribunalDeConciliacionYArbitraje"], .afirma, "presidenteDictaLasResolucionesDeTramite"⟩,
  ⟨Trabajo.art360, [.hecho "autoParaMejorProveer"], .afirma, "sentenciaDentroDelMismoPlazoContadoDesdeElVencimientoDelAuto"⟩,
  ⟨Trabajo.art363, [.hecho "autosYSentenciasQuePonenFinAlJuicio"], .obliga, "secretarioColeccionarCopiaEnLibros"⟩,
  ⟨Trabajo.art403, [.hecho "sentenciaDelTribunalDeArbitraje"], .obliga, "resolverPorSeparadoPeticionesDeDerechoYReivindicacionesEconomicas"⟩,
  ⟨Trabajo.art411, [.hecho "presidenteDelTribunalDeConciliacionYArbitraje"], .permite, "citarYNotificarPorMediosDeLaPolicia"⟩
]

end Guatemala
