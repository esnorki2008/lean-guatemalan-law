import Guatemala.Textos.Penal

namespace Guatemala

/- Lote 174: Código Penal (Decreto 17-73), artículos restantes con penas explícitas: hurto agravado,
   incendio agravado, piratería, monopolio, rebelión, sedición, atentado, desorden público,
   encubrimiento, obstaculización y faltas. -/
def reglasLote174 : List Regla := [
  ⟨Penal.art19, [.hecho "delitoDeAccion"], .afirma, "realizadoEnElMomentoEnQueSeEjecutoLaAccion"⟩,
  ⟨Penal.art19, [.hecho "delitoDeOmision"], .afirma, "realizadoEnElMomentoEnQueDebioRealizarseLaAccionOmitida"⟩,
  ⟨Penal.art32, [.hecho "delitoDoloso", .hecho "delitoCulposo"], .afirma, "noExisteReincidenciaNiHabitualidadEntreAmbos"⟩,
  ⟨Penal.art42, [.hecho "penasAccesorias"], .afirma, "inhabilitacionComisoExpulsionDeExtranjerosCostasYPublicacionDeLaSentencia"⟩,
  ⟨Penal.art79, [.hecho "libertadCondicional"], .afirma, "otorgadaEnResolucionQueExpresaLasCondiciones"⟩,
  ⟨Penal.art99, [.hecho "delitoMotivadoPorHabitoViciosoOCostumbresDisolutas"], .permite, "tribunalProhibirConcurrirADeterminadosLugares"⟩,
  ⟨Penal.art121, [.hecho "reparacionDelDanoMaterial"], .afirma, "valoraElPrecioDeLaCosaYElDeAfeccionDelAgraviado"⟩,
  ⟨Penal.art247, [.hecho "hurtoAgravado", .intervalo "anosDePrision" 2 10], .afirma, "prisionPorHurtoAgravado"⟩,
  ⟨Penal.art247, [.hecho "hurtoDeVehiculosLlevadosAPredioOTallerParaDesarme"], .afirma, "propietariosYGerentesResponsablesSolidariosConLosAutores"⟩,
  ⟨Penal.art271, [.hecho "estafaMedianteInformacionesContables", .intervalo "anosDePrision" 1 6, .intervalo "quetzalesDeMulta" 5000 10000], .afirma, "prisionInconmutableYMulta"⟩,
  ⟨Penal.art283, [.hecho "incendioEnEdificioHabitadoOTransporteColectivoOEdificioPublico", .intervalo "anosDePrision" 4 12], .afirma, "prisionPorIncendioAgravado"⟩,
  ⟨Penal.art299, [.hecho "pirateria", .intervalo "anosDePrision" 3 15], .afirma, "prisionPorPirateria"⟩,
  ⟨Penal.art340, [.hecho "monopolioConPerjuicioALaEconomiaNacional", .intervalo "anosDePrision" 1 5, .intervalo "quetzalesDeMulta" 500 10000], .afirma, "prisionYMultaPorMonopolio"⟩,
  ⟨Penal.art342, [.hecho "especulacionConFalsosRumores", .intervalo "anosDePrision" 1 5, .intervalo "quetzalesDeMulta" 1000 100000], .afirma, "prisionYMultaPorEspeculacion"⟩,
  ⟨Penal.art385, [.hecho "promotorDirigenteOCabecillaDeRebelion", .intervalo "anosDePrision" 5 10, .intervalo "quetzalesDeMulta" 500 5000], .afirma, "prisionYMultaPorRebelion"⟩,
  ⟨Penal.art387, [.hecho "instigadorDirigenteOCabecillaDeSedicion", .intervalo "anosDePrision" 1 5, .intervalo "quetzalesDeMulta" 100 2000], .afirma, "prisionYMultaPorSedicion"⟩,
  ⟨Penal.art408, [.hecho "atentadoContraFuncionarioOAutoridadEnEjercicio", .intervalo "anosDePrision" 1 3], .afirma, "prisionPorAtentado"⟩,
  ⟨Penal.art415, [.hecho "desordenPublico", .intervalo "mesesDePrision" 6 12, .intervalo "quetzalesDeMulta" 50 500], .afirma, "prisionYMultaPorDesordenPublico"⟩,
  ⟨Penal.art438, [.hecho "matrimonioCelebradoSinFormalidadesLegales", .intervalo "quetzalesDeMulta" 200 1000], .afirma, "multaAlFuncionarioOMinistroDeCulto"⟩,
  ⟨Penal.art458, [.hecho "pactoColusorioParaEvitarLaCitacionAJuicio", .intervalo "anosDePrision" 1 4, .intervalo "quetzalesDeMulta" 5000 25000], .afirma, "prisionYMultaTambienParaAbogados"⟩,
  ⟨Penal.art474, [.hecho "encubrimientoPropio", .intervalo "mesesDePrision" 2 36], .afirma, "prisionPorEncubrimientoPropio"⟩,
  ⟨Penal.art475, [.hecho "albergarOProtegerHabitualmenteDelincuentes", .intervalo "anosDePrision" 2 4], .afirma, "prisionPorEncubrimientoImpropio"⟩,
  ⟨Penal.art475, [.hecho "encubrimientoImpropioPorQuienDebiaPresumirElDelito", .intervalo "quetzalesDeMulta" 50 1000], .afirma, "multa"⟩,
  ⟨Penal.art479, [.hecho "expendedorDeLoteriaOrifaNoAutorizada"], .afirma, "multaPorLoteriasIlicitas"⟩,
  ⟨Penal.art487, [.hecho "faltaDeIncendioNoComprendidoComoDelito", .intervalo "diasDeArresto" 15 60], .afirma, "arrestoPorFalta"⟩,
  ⟨Penal.art487, [.hecho "danoMenorDeQuinientosQuetzales", .maximo "quetzalesDeDano" 500, .intervalo "diasDeArresto" 15 60], .afirma, "arrestoPorFalta"⟩,
  ⟨Penal.art493, [.hecho "establecimientoQueDespachaProductosPerjudicialesALaSalud", .intervalo "diasDeArresto" 20 60], .afirma, "arrestoPorFalta"⟩,
  ⟨Penal.art494, [.hecho "custodioDeEnfermoMentalQueLoDejaVagar", .intervalo "diasDeArresto" 10 60], .afirma, "arrestoPorFalta"⟩,
  ⟨Penal.art494, [.hecho "duenoDeAnimalesFerocesSueltos", .intervalo "diasDeArresto" 10 60], .afirma, "arrestoPorFalta"⟩,
  ⟨Penal.art496, [.hecho "turbacionLeveDelOrdenPublicoOTribunal", .intervalo "diasDeArresto" 20 60], .afirma, "arrestoPorFalta"⟩
]

end Guatemala
