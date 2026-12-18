import Guatemala.Catalogo

namespace Guatemala

/- Lote 243. Derogaciones de instrumentos y reglas de transición. Solo se consulta
   la orden expresa del texto, sin establecer el estado del instrumento afectado. -/
def reglasLote243 : List Regla := [
  ⟨ProcesalPenal.art553, [.hecho "destinoDecreto52_73"], .afirma, "derogacionExpresa"⟩,
  ⟨RegimenPenitenciario.trans101, [.hecho "destinoDecreto56_69"], .afirma, "derogacionExpresa"⟩,
  ⟨Migracion.art242, [.hecho "destinoAcuerdo383_2001"], .afirma, "derogacionExpresa"⟩,
  ⟨Municipal.art177, [.hecho "destinoDecreto58_88"], .afirma, "derogacionExpresa"⟩,
  ⟨Lavado.art47, [.hecho "destinoDecreto51_2001", .lectura "historico67_2001"], .afirma, "derogacionExpresa"⟩,
  ⟨Armas.trans150, [.hecho "destinoDecreto39_89"], .afirma, "derogacionExpresa"⟩,
  ⟨Bancos.trans128, [.hecho "destinoDecreto4_2002"], .afirma, "derogacionExpresa"⟩,
  ⟨CarreraJudicial.art79, [.hecho "destinoDecreto41_99"], .afirma, "derogacionExpresa"⟩,
  ⟨Ninez.art264, [.hecho "destinoDecreto78_79"], .afirma, "derogacionExpresa"⟩,
  ⟨Transito.art49, [.hecho "destinoDecreto66_72"], .afirma, "derogacionExpresa"⟩,
  ⟨OrganismoJudicial.trans208, [.hecho "destinoDecreto1762"], .afirma, "derogacionExpresa"⟩,
  ⟨Contraloria.trans51, [.hecho "destinoDecreto1126"], .afirma, "nuevaDenominacionLeyDelTribunalDeCuentas"⟩,
  ⟨Presupuesto.art81, [.hecho "destinoDecretoLey2_86"], .afirma, "derogacionExpresa"⟩,
  ⟨PropiedadIndustrial.trans220, [.hecho "destinoDecretoLey153_85"], .afirma, "derogacionExpresa"⟩,
  ⟨Monetaria.art28, [.hecho "destinoDecreto203"], .afirma, "derogacionExpresa"⟩,
  ⟨Monetaria.art28, [.hecho "destinoDecreto139_96"], .afirma, "derogacionExpresa"⟩,
  ⟨BancoGuatemala.trans85, [.hecho "destinoDecreto215"], .afirma, "derogacionExpresa"⟩,
  ⟨Vivienda.trans79, [.hecho "destinoDecreto120_96"], .afirma, "derogacionExpresa"⟩,
  ⟨FondoTierras.trans58, [.hecho "destinoDecreto38_71", .hecho "comisionDelArticulo54DaPorConcluidoTrasladoDelINTAAlFontierras"], .afirma, "derogacionExpresa"⟩,
  ⟨FondoTierras.trans58, [.hecho "destinoDecreto48_72", .hecho "comisionDelArticulo54DaPorConcluidoTrasladoDelINTAAlFontierras"], .afirma, "derogacionExpresa"⟩,
  ⟨ServicioMunicipal.trans75, [.hecho "destinoDecretoLey44_83"], .afirma, "derogacionExpresa"⟩,
  ⟨Caza.art35, [.hecho "destinoDecreto8_70"], .afirma, "derogacionExpresa"⟩,
  ⟨ParcelamientosUrbanos.art36, [.hecho "destinoDecretoPresidencial447"], .afirma, "derogacionExpresa"⟩,
  ⟨ParcelamientosUrbanos.art36, [.hecho "destinoDecreto1119"], .afirma, "derogacionExpresa"⟩,
  ⟨ParcelamientosUrbanos.art36, [.hecho "destinoDecreto1164"], .afirma, "derogacionExpresa"⟩,
  ⟨SanidadVegetalAnimal.art51, [.hecho "destinoDecreto446"], .afirma, "derogacionExpresa"⟩,
  ⟨SanidadVegetalAnimal.art51, [.hecho "destinoDecreto463"], .afirma, "derogacionExpresa"⟩,
  ⟨PescaAcuicultura.art94, [.hecho "destinoDecreto1235"], .afirma, "derogacionExpresa"⟩,
  ⟨PescaAcuicultura.art94, [.hecho "destinoDecreto1470"], .afirma, "derogacionExpresa"⟩,
  ⟨ProcuraduriaGeneral.art65, [.hecho "destinoDecreto512"], .afirma, "derogacionExpresa"⟩,
  ⟨ProcuraduriaGeneral.art65, [.hecho "destinoDecreto25_97"], .afirma, "derogacionExpresa"⟩,
  ⟨CreditoHipotecario.art80, [.hecho "destinoDecretoGubernativo1040"], .afirma, "derogacionExpresa"⟩,
  ⟨CreditoHipotecario.art80, [.hecho "destinoDecretoGubernativo1098"], .afirma, "derogacionExpresa"⟩,
  ⟨Turismo.art51, [.hecho "impuestoProTurismoDeUnQuetzalDelDecreto1833"], .afirma, "derogacionExpresa"⟩,
  ⟨Turismo.art52, [.hecho "destinoDecreto1497"], .afirma, "derogacionExpresa"⟩,
  ⟨ReservasTerritoriales.art35, [.hecho "destinoDecreto11_80"], .afirma, "derogacionExpresa"⟩,
  ⟨ReservasTerritoriales.art35, [.hecho "destinoDecreto35_73"], .afirma, "derogacionExpresa"⟩,
  ⟨ReservasTerritoriales.art35, [.hecho "destinoDecreto35_79"], .afirma, "derogacionExpresa"⟩,
  ⟨AceptacionCargos.art1, [.hecho "libroCuartoProcesalPenal"], .afirma, "adicionTituloSextoProcedimientoDeAceptacionDeCargos"⟩,
  ⟨AceptacionCargos.art3, [.hecho "destinoProcesalPenal491Ter"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art5, [.hecho "destinoProcesalPenal491Quinquies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art7, [.hecho "destinoProcesalPenal491Septies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art8, [.hecho "discrepanciaConDefensorSobreAceptacionDeCargos", .hecho "garantiasJudicialesDelProcesadoSalvadas"], .afirma, "prevaleceDecisionDelProcesado"⟩,
  ⟨AceptacionCargos.art9, [.hecho "destinoProcesalPenal491Nonies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art10, [.hecho "destinoProcesalPenal491Decies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art11, [.hecho "destinoProcesalPenal491Duodecies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art12, [.hecho "destinoProcesalPenal491Terdecies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art13, [.hecho "destinoProcesalPenal491Quaterdecies"], .afirma, "adicionExpresa"⟩,
  ⟨AceptacionCargos.art14, [.hecho "procesoEnTramiteAlEntrarEnVigorDecreto10_2019", .hecho "aceptacionDeCargosProcedente"], .derecho, "rebajaDePenaSegunFaseDelProcedimiento"⟩
]

end Guatemala
