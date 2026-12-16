import Guatemala.Textos.ProcuraduriaGeneral

namespace Guatemala

/- Lote 149: Ley Orgánica de la Procuraduría General de la Nación (Decreto 7-2026), arts. 1–61
   seleccionados: organización, autoridades, representación del Estado y régimen laboral. -/
def reglasLote149 : List Regla := [
  ⟨ProcuraduriaGeneral.art2, [.hecho "procuraduriaGeneralDeLaNacion"], .afirma, "institucionPublicaDeCaracterConstitucional"⟩,
  ⟨ProcuraduriaGeneral.art5, [.hecho "necesidadesInstitucionales"], .permite, "procuradorCrearModificarOSuprimirDependencias"⟩,
  ⟨ProcuraduriaGeneral.art7, [.hecho "procuradorGeneralDeLaNacion"], .afirma, "ejerceLaRepresentacionDelEstadoYDirigeLaInstitucion"⟩,
  ⟨ProcuraduriaGeneral.art8, [.hecho "procuradorGeneralDeLaNacion"], .afirma, "nombradoPorElPresidenteDeLaRepublicaParaCuatroAnos"⟩,
  ⟨ProcuraduriaGeneral.art9, [.hecho "procuradorGeneralDeLaNacion"], .afirma, "mismasPreeminenciasEInmunidadesQueLosMagistradosDeLaCorteSuprema"⟩,
  ⟨ProcuraduriaGeneral.art10, [.hecho "ausenciaDefinitivaRenunciaORemocionDelProcurador"], .obliga, "presidenteNombrarSustitutoParaTerminarElPeriodo"⟩,
  ⟨ProcuraduriaGeneral.art11, [.hecho "procuradorGeneralDeLaNacion"], .afirma, "removiblePorElPresidenteConformeALaConstitucion"⟩,
  ⟨ProcuraduriaGeneral.art12, [.hecho "procuradorGeneralDeLaNacion"], .afirma, "maximaAutoridadDeLaInstitucion"⟩,
  ⟨ProcuraduriaGeneral.art13, [.hecho "consultorDelEstado"], .requiere, "abogadoYNotarioColegiadoActivoConCalidadesDeMagistradoDeLaCorteSuprema"⟩,
  ⟨ProcuraduriaGeneral.art14, [.hecho "ausenciaDefinitivaDelConsultorDelEstado"], .obliga, "procuradorNombrarSustituto"⟩,
  ⟨ProcuraduriaGeneral.art17, [.hecho "dictamenDeLaConsultoriaDelEstado"], .afirma, "versaSoloSobrePuntosDeDerechoSinEfectosVinculantes"⟩,
  ⟨ProcuraduriaGeneral.art18, [.hecho "consultorDelEstado"], .obliga, "velarPorLaUniformidadYCongruenciaDeLosDictamenes"⟩,
  ⟨ProcuraduriaGeneral.art19, [.hecho "dictamenEmitidoPorLaConsultoria"], .obliga, "remitirDuplicadoALaSecretariaGeneral"⟩,
  ⟨ProcuraduriaGeneral.art21, [.hecho "secretarioGeneral"], .requiere, "abogadoYNotarioColegiadoActivoConCalidadesDeMagistradoDeApelaciones"⟩,
  ⟨ProcuraduriaGeneral.art24, [.hecho "subprocuradorDeDefensaDelEstado"], .requiere, "abogadoYNotarioColegiadoActivoConCalidadesDeMagistradoDeLaCorteSuprema"⟩,
  ⟨ProcuraduriaGeneral.art26, [.hecho "representacionDelEstadoDelegadaPorElProcurador"], .afirma, "laEjerceElSubprocuradorDeDefensaDelEstado"⟩,
  ⟨ProcuraduriaGeneral.art27, [.hecho "subprocuradorDeLaNinezYLaAdolescencia"], .requiere, "calidadesDeMagistradoDeApelacionesYExperienciaEnNinezYAdolescencia"⟩,
  ⟨ProcuraduriaGeneral.art29, [.hecho "ninoNinaOAdolescenteSinRepresentanteLegal"], .afirma, "laSubprocuraduriaDeLaNinezLoRepresentaEnProcesos"⟩,
  ⟨ProcuraduriaGeneral.art30, [.hecho "gerenteGeneral", .minimo "anosDeEjercicioProfesional" 5], .requiere, "profesionalColegiadoActivoConExperienciaEnAdministracionPublica"⟩,
  ⟨ProcuraduriaGeneral.art30, [.hecho "gerenteGeneral"], .afirma, "autoridadSuperiorEnMateriaAdministrativaYFinanciera"⟩,
  ⟨ProcuraduriaGeneral.art34, [.hecho "absolverPosicionesContestarDemandasODesistirEnNombreDelEstado"], .requiere, "autorizacionExpresaDelOrganismoEjecutivo"⟩,
  ⟨ProcuraduriaGeneral.art34, [.hecho "instruccionesSolicitadasAUnMinisterio", .minimo "diasSinRespuesta" 15], .permite, "procuradorFormularSuPedimentoSegunSuPropioCriterio"⟩,
  ⟨ProcuraduriaGeneral.art35, [.hecho "afectacionDeInteresesDelEstado"], .obliga, "interponerLosRecursosIdoneos"⟩,
  ⟨ProcuraduriaGeneral.art37, [.hecho "transaccionEnRepresentacionDelEstado"], .requiere, "acuerdoGubernativoDelPresidenteDeLaRepublica"⟩,
  ⟨ProcuraduriaGeneral.art38, [.hecho "medidaCautelarSolicitadaContraElEstado"], .exime, "garantiasOFianzas"⟩,
  ⟨ProcuraduriaGeneral.art39, [.hecho "estadoDeGuatemalaEnProceso", .negativo "pagoDeCostasConsideradoImperativoPorElJuez"], .exime, "condenaEnCostas"⟩,
  ⟨ProcuraduriaGeneral.art40, [.hecho "entidadPublicaORegistroPublicoRequeridoPorLaProcuraduria"], .obliga, "extenderCertificacionesEInformesDeFormaGratuita"⟩,
  ⟨ProcuraduriaGeneral.art46, [.hecho "informacionPersonalDeNinosNinasYAdolescentesProtegidos"], .afirma, "datoSensibleConfidencialYReservado"⟩,
  ⟨ProcuraduriaGeneral.art47, [.hecho "procuraduriaGeneralDeLaNacion"], .obliga, "presentarSuProyectoDePresupuestoAlOrganismoEjecutivoPorElMinisterioDeFinanzas"⟩,
  ⟨ProcuraduriaGeneral.art48, [.hecho "procuraduriaGeneralDeLaNacion"], .afirma, "contaConPatrimonioPropio"⟩,
  ⟨ProcuraduriaGeneral.art49, [.hecho "relacionLaboralDeLaProcuraduria"], .afirma, "seRigePorLaConstitucionLaLeyYLosReglamentos"⟩,
  ⟨ProcuraduriaGeneral.art51, [.hecho "funcionarioOEmpleadoDeLaProcuraduria"], .afirma, "responsablePorDelitosFaltasYOmisionesEnElEjercicioDeSuCargo"⟩,
  ⟨ProcuraduriaGeneral.art52, [.hecho "faltaDeUnServidorDeLaProcuraduria"], .afirma, "procuradorImponeMedidasDisciplinarias"⟩,
  ⟨ProcuraduriaGeneral.art54, [.hecho "personalDeLaProcuraduria"], .afirma, "seCreaLaCarreraProfesionalDeLaProcuraduria"⟩,
  ⟨ProcuraduriaGeneral.art56, [.hecho "reglamentoDeLaLeyOrganica", .maximo "mesesDesdeLaVigencia" 6], .obliga, "procuradorEmitirElReglamento"⟩,
  ⟨ProcuraduriaGeneral.art60, [.hecho "pactoColectivoDeTrabajoDeLaProcuraduria"], .afirma, "permaneceVigente"⟩
]

end Guatemala
