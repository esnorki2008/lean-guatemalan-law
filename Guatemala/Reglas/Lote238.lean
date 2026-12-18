import Guatemala.Catalogo

namespace Guatemala

/- Lote 238. Umbral inicial declarado en cada copia. Los días, meses y años
   transcurridos desde la publicación íntegra oficial los aporta el caso,
   igual que la fecha civil válida AAAAMMDD. No se decide vigencia actual.
   Cada consulta se circunscribe al instrumento y al régimen indicado. -/
private def inicio (a : Articulo) (ambito magnitud : String) (n : Nat)
    (otras : List Condicion := []) : List Regla :=
  let base := Condicion.hecho ("inicio" ++ ambito) :: otras
  let obj := "umbralInicial" ++ ambito
  let si : Regla := ⟨a, base ++ [.minimo magnitud n], .afirma, obj⟩
  if n == 0 then [si]
  else [si, ⟨a, base ++ [.maximo magnitud (n-1)], .niega, obj⟩]

private def dias (a : Articulo) (ambito : String) (n : Nat)
    (otras : List Condicion := []) :=
  inicio a ambito "diasDesdePublicacionOficialIntegra" n otras

private def meses (a : Articulo) (ambito : String) (n : Nat) :=
  inicio a ambito "mesesDesdePublicacionOficialIntegra" n

private def fecha (a : Articulo) (ambito : String) (n : Nat) :=
  inicio a ambito "fechaCivilValidaAAAAMMDD" n

def reglasLote238 : List Regla := List.flatten [
  inicio ProcesalPenal.art555 "ProcesalPenal" "aniosDesdePublicacionOficialIntegra" 1,
  meses RegimenPenitenciario.trans102 "RegimenPenitenciario" 6,
  fecha Antejuicio.trans23 "Antejuicio" 20030201,
  fecha Civil.art2178 "Civil" 19640701,
  dias Migracion.art246 "Migracion" 60 [.negativo "regimenEspecialMigracion"],
  dias Migracion.art246 "MigracionArticulo246" 0,
  fecha Municipal.art178 "Municipal" 20020701,
  fecha Tributario.art189 "Tributario" 19911002,
  dias Femicidio.trans28 "Femicidio" 8,
  dias Lavado.art48 "Decreto67_2001" 0 [.lectura "historico67_2001"],
  dias DelincuenciaOrganizada.art113 "DelincuenciaOrganizada" 15,
  dias Narcoactividad.art80 "Narcoactividad" 15,
  dias ViolenciaIntrafamiliar.art14 "ViolenciaIntrafamiliar" 30,
  dias ViolenciaSexual.art70 "ViolenciaSexual" 15,
  dias AccesoInformacion.art72 "AccesoInformacion" 180 [.negativo "articulo6o68o72"],
  dias AccesoInformacion.art72 "AccesoInformacion" 0 [.hecho "articulo6o68o72"],
  dias ActualizacionTributaria.trans181 "ActualizacionTributaria" 8 [.negativo "excepcionArticulo181"],
  fecha ActualizacionTributaria.trans181 "ISRLibroI" 20130101,
  dias Armas.trans151 "Armas" 8,
  fecha Bancos.trans131 "Bancos" 20020601,
  dias ConsejosDesarrollo.trans36 "ConsejosDesarrollo" 8,
  dias Contrataciones.trans108 "Contrataciones" 15,
  meses CarreraJudicial.art80 "CarreraJudicial" 4,
  fecha Probidad.trans33 "Probidad" 20030201,
  dias Ninez.art265 "Ninez" 1,
  dias MedioAmbiente.art42 "MedioAmbiente" 8,
  dias Transito.art50 "Transito" 8,
  dias OrganismoJudicial.trans209 "OrganismoJudicial" 60,
  dias Contraloria.trans53 "Contraloria" 30,
  fecha Presupuesto.art82 "Presupuesto" 19980101,
  fecha Adopciones.art68 "Adopciones" 20071231,
  dias Educacion.art108 "Educacion" 1,
  dias Mineria.art95 "Mineria" 1,
  fecha PropiedadIndustrial.trans221 "PropiedadIndustrial" 20001101,
  meses MercadoValores.trans107 "MercadoValores" 6,
  dias Forestal.trans117 "Forestal" 8,
  dias Almacenes.art33 "Almacenes" 1,
  dias AreasProtegidas.trans95 "AreasProtegidas" 3,
  meses Microfinanzas.trans87 "Microfinanzas" 6,
  dias Idiomas.trans28 "Idiomas" 0,
  dias SociedadesFinancieras.art20 "SociedadesFinancieras" 1,
  fecha SupervisionFinanciera.art23 "SupervisionFinanciera" 20020601,
  fecha Descentralizacion.trans23 "Descentralizacion" 20020701,
  fecha Monetaria.art29 "Monetaria" 20020601,
  fecha BancoGuatemala.trans88 "BancoGuatemala" 20020601,
  dias DesarrolloSocial.art51 "DesarrolloSocial" 1,
  dias DignificacionMujer.trans30 "DignificacionMujer" 8,
  dias Vivienda.trans80 "Vivienda" 8,
  dias FondoTierras.trans59 "FondoTierras" 8,
  dias Catastro.trans92 "Catastro" 30,
  dias ServicioMunicipal.trans76 "ServicioMunicipal" 15,
  dias SeguridadAlimentaria.art44 "SeguridadAlimentaria" 1,
  fecha GarantiasMobiliarias.art82 "GarantiasMobiliarias" 20080101,
  fecha Divisas.art10 "Divisas" 20010501,
  dias AnimalesPeligrosos.trans7 "AnimalesPeligrosos" 1,
  dias FinanciamientoTerrorismo.trans26 "Decreto58_2005" 0 [.lectura "historico58_2005"],
  dias TransitoCompilado.art197 "ReglamentoTransito" 1,
  dias ReglamentoContrataciones1992.trans80 "Acuerdo1056_92" 1 [.lectura "historico1056_92"],
  fecha RegistroForestal.art33 "RegistroForestal" 20160104,
  dias Caza.art36 "Caza" 8,
  dias EscuelasNormales.art49 "EscuelasNormales" 8,
  dias AutoridadPortuaria.art51 "AutoridadPortuaria" 8,
  dias SanidadVegetalAnimal.art52 "SanidadVegetalAnimal" 8,
  dias Vacunacion.art30 "Vacunacion" 30,
  dias OrganismoEjecutivo.art56 "OrganismoEjecutivo" 8 [.negativo "incisoLArticulo36"],
  dias PescaAcuicultura.art95 "PescaAcuicultura" 8,
  dias ProcuraduriaGeneral.art66 "ProcuraduriaGeneral" 8,
  dias CreditoHipotecario.art82 "CreditoHipotecario" 15,
  dias Turismo.art53 "Turismo" 15,
  dias AtencionCancer.art44 "AtencionCancer" 8,
  dias ReservasTerritoriales.art36 "ReservasTerritoriales" 30,
  dias ServicioCivico.trans53 "ServicioCivico" 8
]

end Guatemala
