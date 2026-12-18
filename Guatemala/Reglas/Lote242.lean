import Guatemala.Catalogo

namespace Guatemala

/- Lote 242. ¿Qué cláusula ordena cambiar el artículo consultado?
   Se identifica la operación legislativa en la copia, incluso si afecta
   solo un inciso. No se aplica la reforma ni se presupone vigente. El
   número sin sufijo designa solo el artículo base. -/
private def cambio (a : Articulo) (ley : String) (n : Nat)
    (objeto := "reformaExpresa") (extra : List Condicion := []) : Regla :=
  ⟨a, [.hecho ("destino" ++ ley), .intervalo "numeroArticuloBase" n n] ++ extra, .afirma, objeto⟩

private def deroga (a : Articulo) (ley : String) (i j : Nat) : Regla :=
  ⟨a, [.hecho ("destino" ++ ley), .intervalo "numeroArticuloBase" i j], .afirma, "derogacionExpresa"⟩

def reglasLote242 : List Regla := [
  cambio Migracion.art239 "OrganismoEjecutivo" 36 "reformaPrimerParrafo",
  cambio Migracion.art239 "OrganismoEjecutivo" 36 "derogaLiteralesJyK",
  cambio Migracion.art240 "Decreto46_2007" 8,
  deroga Migracion.art241 "Decreto95_98" 1 48,
  cambio Femicidio.trans24 "Decreto70_96" 2,
  cambio Corrupcion.art2 "Penal" 38,
  cambio Corrupcion.art4 "Penal" 56 "reformaNumeralUno",
  cambio Corrupcion.art5 "Penal" 57,
  cambio Corrupcion.art9 "Penal" 214 "supresionSegundoParrafo",
  cambio Corrupcion.art10 "Penal" 215 "supresionSegundoParrafo",
  cambio Corrupcion.art11 "Penal" 220,
  cambio Corrupcion.art12 "PenalConLetraA" 274,
  cambio Corrupcion.art13 "PenalConLetraF" 274,
  cambio Corrupcion.art18 "Penal" 420,
  cambio Corrupcion.art19 "Penal" 422,
  cambio Corrupcion.art20 "Penal" 432,
  cambio Corrupcion.art21 "Penal" 433,
  cambio Corrupcion.art34 "Penal" 449 "supresionSegundoParrafo",
  cambio Corrupcion.art39 "Penal" 452,
  cambio Corrupcion.art44 "DisposicionesGeneralesPenal" 1,
  cambio Corrupcion.art45 "Decreto55_2010" 2 "reformaLiteralA5YAdicionA8",
  cambio Corrupcion.art46 "DelincuenciaOrganizada" 2 "reformaLiteralE1YAdicionE6",
  deroga DelincuenciaOrganizada.art111 "Penal" 396 396,
  cambio ViolenciaSexual.art20 "Penal" 51 "adicionNumeralSeis",
  cambio ViolenciaSexual.art21 "Penal" 107 "adicionNumeralCinco",
  cambio ViolenciaSexual.art22 "Penal" 108 "adicionNumeralSeis",
  cambio ViolenciaSexual.art39 "PenalConBis" 193 "adicionExpresa",
  cambio ViolenciaSexual.art50 "Penal" 238,
  cambio ViolenciaSexual.art51 "Penal" 239,
  cambio ViolenciaSexual.art52 "Penal" 240,
  cambio ViolenciaSexual.art54 "PenalConTer" 241 "adicionExpresa",
  cambio ViolenciaSexual.art56 "DisposicionesGeneralesPenal" 1 "reformaNumeralCuatro",
  deroga ViolenciaSexual.art69 "Penal" 175 187,
  deroga ViolenciaSexual.art69 "Penal" 194 194,
  deroga ViolenciaSexual.art69 "Penal" 236 237,
  cambio ActualizacionTributaria.art151 "IVA" 8 "reformaNumeralUno",
  cambio ActualizacionTributaria.art152 "IVA" 16 "reformaPrimerParrafo",
  cambio ActualizacionTributaria.art153 "IVA" 23,
  cambio ActualizacionTributaria.art154 "IVA" 24 "reformaNumeralCuatro",
  cambio ActualizacionTributaria.art155 "IVA" 29,
  cambio ActualizacionTributaria.art158 "IVA" 57,
  cambio ActualizacionTributaria.art161 "Decreto70_94" 12,
  cambio ActualizacionTributaria.trans178 "Decreto73_2008" 4 "reformaIncisoF",
  cambio Bancos.trans122 "SociedadesFinancieras" 3 "reformaPrimerParrafo",
  cambio Bancos.trans123 "SociedadesFinancieras" 4,
  cambio Bancos.trans124 "SociedadesFinancieras" 14,
  cambio Bancos.trans125 "SociedadesFinancieras" 15,
  deroga IVA.trans75 "IVA" 51 51,
  deroga Contraloria.trans50 "Decreto1126" 1 32,
  cambio Adopciones.art63 "Civil" 228,
  cambio Adopciones.art64 "Civil" 258 "adicionNumeralSeis",
  cambio Adopciones.art65 "Civil" 435,
  deroga Adopciones.art67 "Civil" 229 251,
  deroga Adopciones.art67 "Civil" 309 309,
  deroga Adopciones.art67 "Decreto54_77" 28 33,
  cambio PropiedadIndustrial.trans216 "Penal" 275,
  cambio PropiedadIndustrial.trans217 "Penal" 358,
  cambio PropiedadIndustrial.trans218 "Penal" 414,
  deroga MercadoValores.trans105 "Comercio" 302 302,
  cambio MercadoValores.trans27 "MercadoValores" 92 "derogaLiteralA",
  cambio MercadoValores.trans28 "DelincuenciaOrganizada" 3 "reformaLiteralE5YAdicionH",
  cambio Vivienda.trans78 "IVA" 7 "reformaNumeralDoce",
  cambio FondoTierras.trans53 "Decreto1551" 2,
  cambio FondoTierras.trans57 "Decreto38_71" 2,
  cambio GarantiasMobiliarias.art76 "Civil" 916,
  cambio GarantiasMobiliarias.art77 "Civil" 1124,
  cambio FinanciamientoTerrorismo.art2 "Penal" 391 "reformaExpresa" [.lectura "historico58_2005"],
  cambio Caza.art34 "AreasProtegidas" 46,
  cambio TarjetasCredito.art45 "Decreto6_2003ConBis" 71 "adicionExpresa",
  cambio TarjetasCredito.art46 "Decreto6_2003ConTer" 71 "adicionExpresa",
  deroga TarjetasCredito.art62 "Comercio" 757 757,
  cambio OrganismoEjecutivo.art53 "Civil" 18,
  deroga ReservasTerritoriales.art35 "Decreto35_92" 6 6
]

end Guatemala
