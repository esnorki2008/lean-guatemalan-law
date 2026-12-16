-- Generado por scripts/generar.py
import Guatemala.Textos.Electoral
import Guatemala.Textos.Pensamiento
import Guatemala.Textos.Constitucion
import Guatemala.Textos.Amparo
import Guatemala.Textos.Orden
import Guatemala.Textos.ProcesalPenal
import Guatemala.Textos.Penal1889
import Guatemala.Textos.Penal
import Guatemala.Textos.RegimenPenitenciario
import Guatemala.Textos.AceptacionCargos
import Guatemala.Textos.Antejuicio
import Guatemala.Textos.Civil
import Guatemala.Textos.Comercio
import Guatemala.Textos.Migracion
import Guatemala.Textos.Trabajo
import Guatemala.Textos.Municipal
import Guatemala.Textos.ProcesalCivilMercantil
import Guatemala.Textos.Tributario
import Guatemala.Textos.Femicidio
import Guatemala.Textos.Lavado
import Guatemala.Textos.Corrupcion
import Guatemala.Textos.DelincuenciaOrganizada
import Guatemala.Textos.Narcoactividad
import Guatemala.Textos.ViolenciaIntrafamiliar
import Guatemala.Textos.ViolenciaSexual
import Guatemala.Textos.AccesoInformacion
import Guatemala.Textos.ActualizacionTributaria
import Guatemala.Textos.Armas
import Guatemala.Textos.Bancos
import Guatemala.Textos.ConsejosDesarrollo
import Guatemala.Textos.Contrataciones
import Guatemala.Textos.CarreraJudicial
import Guatemala.Textos.Probidad
import Guatemala.Textos.Ninez
import Guatemala.Textos.MedioAmbiente
import Guatemala.Textos.ServicioCivil
import Guatemala.Textos.Transito
import Guatemala.Textos.IVA
import Guatemala.Textos.OrganismoJudicial
import Guatemala.Textos.Contraloria
import Guatemala.Textos.OrganismoLegislativo
import Guatemala.Textos.Presupuesto
import Guatemala.Textos.Salud
import Guatemala.Textos.Adopciones
import Guatemala.Textos.Educacion
import Guatemala.Textos.Mineria
import Guatemala.Textos.PropiedadIndustrial
import Guatemala.Textos.MercadoValores
import Guatemala.Textos.Forestal
import Guatemala.Textos.Almacenes
import Guatemala.Textos.AreasProtegidas
import Guatemala.Textos.Microfinanzas
import Guatemala.Textos.Idiomas
import Guatemala.Textos.SociedadesFinancieras
import Guatemala.Textos.SupervisionFinanciera
import Guatemala.Textos.Descentralizacion
import Guatemala.Textos.Monetaria
import Guatemala.Textos.BancoGuatemala
import Guatemala.Textos.DesarrolloSocial
import Guatemala.Textos.DignificacionMujer
import Guatemala.Textos.Vivienda
import Guatemala.Textos.FondoTierras
import Guatemala.Textos.Catastro
import Guatemala.Textos.ServicioMunicipal
import Guatemala.Textos.ServicioCivico
import Guatemala.Textos.SeguridadAlimentaria
import Guatemala.Textos.GarantiasMobiliarias
import Guatemala.Textos.Divisas
import Guatemala.Textos.AnimalesPeligrosos
import Guatemala.Textos.FirmasElectronicas
import Guatemala.Textos.FinanciamientoTerrorismo
import Guatemala.Textos.TransitoCompilado
import Guatemala.Textos.ReglamentoContrataciones1992
import Guatemala.Textos.ReglamentoPresupuesto
import Guatemala.Textos.RegistroForestal
import Guatemala.Textos.Canteras
import Guatemala.Textos.Caza
import Guatemala.Textos.EscuelasNormales
import Guatemala.Textos.AutoridadPortuaria
import Guatemala.Textos.ParcelamientosUrbanos
import Guatemala.Textos.SanidadVegetalAnimal
import Guatemala.Textos.TarjetasCredito
import Guatemala.Textos.Vacunacion
import Guatemala.Textos.OrganismoEjecutivo
import Guatemala.Textos.PescaAcuicultura
import Guatemala.Textos.ProcuraduriaGeneral
import Guatemala.Textos.CreditoHipotecario
import Guatemala.Textos.Turismo
import Guatemala.Textos.AtencionCancer
import Guatemala.Textos.ReservasTerritoriales

namespace Guatemala

def catalogo : List Entrada := [
  ⟨.electoral, "ley-electoral-y-de-partidos-politicos", "Ley Electoral y de Partidos Políticos (Decreto 1-85 de la Asamblea Nacional Constituyente)",
    [], 277, Electoral.documentos⟩,
  ⟨.pensamiento, "ley-de-emision-del-pensamiento", "Ley de Emisión del Pensamiento (Decreto 9 de la Asamblea Constituyente)",
    [], 82, Pensamiento.documentos⟩,
  ⟨.constitucion, "constitucion-politica", "Constitución Política de la República de Guatemala",
    [], 308, Constitucion.documentos⟩,
  ⟨.amparo, "ley-de-amparo-exhibicion-personal-y-de-constitucionalidad", "Ley de Amparo, Exhibición Personal y de Constitucionalidad (Decreto 1-86 de la Asamblea Nacional Constituyente)",
    [], 195, Amparo.documentos⟩,
  ⟨.orden, "ley-de-orden-publico", "Ley de Orden Público (Decreto 7 de la Asamblea Nacional Constituyente)",
    [], 45, Orden.documentos⟩,
  ⟨.procesalPenal, "codigo-procesal-penal", "Código Procesal Penal (Decreto 51-92 del Congreso de la República)",
    ["Aviso: se incorporaron 21 artículos que faltaban en la conversión, tomados de la copia secundaria `lexifina/guatemala-law` (marcados con nota en el texto): 11 Bis, 24 Bis, 24 Ter, 24 Quater, 25 Bis, 25 Ter, 25 Quater, 25 Quinquies, 44 Ter, 107 Bis, 108 Bis, 150 Bis, 218 Bis, 218 Ter, 264 Bis, 324 Bis, 332 Bis, 465 Bis, 465 Ter, 545 Bis, 552 Bis."], 576, ProcesalPenal.documentos⟩,
  ⟨.penal1889, "codigo-penal-1889", "Código Penal de 1889 (Decreto 48 de la Asamblea Nacional Legislativa; edición de 1914)",
    ["Texto obtenido por OCR de un escaneo (edición de 1914); puede contener errores de reconocimiento. Artículos cuyo encabezado no se reconoció: ninguno."], 473, Penal1889.documentos⟩,
  ⟨.penal, "codigo-penal", "Código Penal (Decreto 17-73 del Congreso de la República, con reformas)",
    ["Texto de la compilación con reformas publicada por el Ministerio de Cultura y Deportes. Las notas `*Reformado/Adicionado/Derogado por…` del PDF se conservan dentro de cada artículo; **verificar vigencia fuera de este repo** (reformas posteriores a la compilación no incluidas).", "Aviso: se incorporaron 33 artículos que faltaban en la conversión, tomados de la copia secundaria `lexifina/guatemala-law` (marcados con nota en el texto): 132 Bis, 225 “A”, 225 “B”, 225 “C”, 255 Bis, 274 “A”, 274 “B”, 274 “C”, 274 “D”, 274 “E”, 274 “F”, 274 “G”, 275 Bis, 332 “A”, 332 “B”, 332 “C”, 332 “D”, 342 “A”, 347 “A”, 347 “B”, 347 “C”, 347 “E”, 358 “A”, 358 “B”, 358 “C”, 358 “D”, 407 “A”, 407 “B”, 407 “C”, 407 “D”, 407 “E”, 438 Bis, 472 “A”."], 552, Penal.documentos⟩,
  ⟨.regimenPenitenciario, "ley-del-regimen-penitenciario", "Ley del Régimen Penitenciario (Decreto 33-2006 del Congreso de la República)",
    ["Texto original de 2006 (copia de Plaza Pública). **No incorpora reformas posteriores** (p. ej. Decreto 3-2025 del Congreso); verificar vigencia."], 102, RegimenPenitenciario.documentos⟩,
  ⟨.aceptacionCargos, "ley-de-aceptacion-de-cargos", "Ley de Aceptación de Cargos (Decreto 10-2019 del Congreso de la República; reforma el Código Procesal Penal)",
    ["**Aviso de calidad:** transcripción por OCR de la edición del Diario de Centro América del 16-dic-2019 (puede haber errores de reconocimiento; el OCR leyó un artículo 5 como \"6\", aquí los artículos se numeran en orden de aparición: 1 a 15). Los artículos del decreto **adicionan al Código Procesal Penal los artículos 491 Bis a 491 Quaterdecies** (Título VI, Libro IV). Estado de vigencia (suspensión provisional y su revocatoria por la Corte de Constitucionalidad): verificar fuera del repo."], 15, AceptacionCargos.documentos⟩,
  ⟨.antejuicio, "ley-en-materia-de-antejuicio", "Ley en Materia de Antejuicio (Decreto 85-2002 del Congreso de la República)",
    ["Transcripción manual de un escaneo (sin capa de texto) del Diario de Centro América, 24-dic-2002; texto original de 2002 sin reformas ni resoluciones de la Corte de Constitucionalidad. Verificar vigencia."], 23, Antejuicio.documentos⟩,
  ⟨.civil, "codigo-civil", "Código Civil (Decreto Ley 106, con reformas hasta 2010)",
    ["Copia del ICNL (texto con reformas hasta 2010). Los artículos 560-578 y 2037-2042 no aparecen en el PDF fuente (posible derogación/omisión); verificar reformas posteriores.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 560, 561, 562, 563, 564, 565, 566, 567, 568, 569, 570, 571, 572, 573, 574, 575, 576, 577, 578, 2037, 2038, 2039, 2040, 2041, 2042, 2043, 2044, 2045, 2046, 2047, 2048, 2049, 2050, 2051, 2052, 2053, 2054, 2055, 2056, 2057, 2058, 2059, 2060, 2061, 2062, 2063, 2064, 2065, 2066, 2067, 2068, 2069, 2070, 2071, 2072, 2073, 2074, 2075, 2076, 2077 …."], 2096, Civil.documentos⟩,
  ⟨.comercio, "codigo-de-comercio", "Código de Comercio (Decreto 2-70 del Congreso de la República)",
    ["Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 88, 168, 198, 280, 281, 283, 284, 285, 286, 288, 289, 290, 291, 352, 402, 435, 444, 485, 490, 546, 667, 680, 791, 834, 855, 913, 968, 1016, 1028.", "Aviso: se incorporaron 45 artículos que faltaban en la conversión, tomados de la copia secundaria `lexifina/guatemala-law` (marcados con nota en el texto): 88, 168, 198, 280, 281, 283, 284, 285, 286, 288, 289, 290, 291, 352, 402, 435, 444, 485, 490, 546, 667, 680, 791, 834, 855, 913, 968, 1016, 1028, 1040, 1041, 1042, 1043, 1044, 1045, 1046, 1047, 1048, 1049, 1050, 1051, 1052, 1053, 1054, 1055.", "El orden en 04-libro-iv.md difiere del índice. Se conserva el orden del texto."], 1059, Comercio.documentos⟩,
  ⟨.migracion, "codigo-de-migracion", "Código de Migración (Decreto 44-2016)",
    ["**Aviso de calidad:** OCR de la edición del Diario de Centro América; puede haber errores de reconocimiento. Ante dudas, el PDF es la fuente de verdad.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 12, 18, 96, 110."], 242, Migracion.documentos⟩,
  ⟨.trabajo, "codigo-de-trabajo", "Código de Trabajo (Decreto 1441 del Congreso de la República)",
    ["Edición del Ministerio de Trabajo; se excluyen los anexos (reglamentos y convenios) que acompañan al código en el PDF. Verificar reformas posteriores (p. ej. Decreto 7-2017).", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 90, 102, 116, 128, 133, 159, 201, 210, 225, 234, 349, 358, 378, 389, 414, 427, 429.", "Aviso: se incorporaron 22 artículos que faltaban en la conversión, tomados de la copia secundaria `lexifina/guatemala-law` (marcados con nota en el texto): 14 Bis, 90, 102, 116, 128, 133, 137 Bis, 159, 197 Bis, 201, 210, 225, 234, 271 Bis, 326 Bis, 349, 358, 378, 389, 414, 427, 429.", "El orden en 11-titulo-duodecimo-procedimiento-en-la-resolucion-de-los-.md difiere del índice. Se conserva el orden del texto."], 436, Trabajo.documentos⟩,
  ⟨.municipal, "codigo-municipal", "Código Municipal (Decreto 12-2002)",
    [], 181, Municipal.documentos⟩,
  ⟨.procesalCivilMercantil, "codigo-procesal-civil-y-mercantil", "Código Procesal Civil y Mercantil (Decreto Ley 107)",
    [], 635, ProcesalCivilMercantil.documentos⟩,
  ⟨.tributario, "codigo-tributario", "Código Tributario (Decreto 6-91 del Congreso de la República)",
    ["Transcripción de Wikisource (no es fuente oficial); puede diferir del texto vigente (reformas posteriores, p. ej. Decretos 20-2006 y 10-2012). Verificar contra el Diario de Centro América.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 36, 40, 47, 55, 61, 69, 85, 86, 89, 90, 94, 106, 120, 133, 146, 154, 155, 156, 157, 158, 159, 172, 182, 183."], 169, Tributario.documentos⟩,
  ⟨.femicidio, "ley-contra-el-femicidio", "Ley contra el Femicidio y otras Formas de Violencia contra la Mujer (Decreto 22-2008)",
    [], 28, Femicidio.documentos⟩,
  ⟨.lavado, "ley-contra-el-lavado-de-dinero", "Ley contra el Lavado de Dinero u Otros Activos (Decreto 67-2001)",
    ["**Posiblemente derogada**: según Prensa Libre y un boletín de Andersen, el Decreto 15-2026 (publicado el 17-jun-2026, Ley Integral para la Prevención y Represión del Lavado de Dinero u Otros Activos y del Financiamiento del Terrorismo) deroga el Decreto 67-2001. Verificar. Texto histórico."], 50, Lavado.documentos⟩,
  ⟨.corrupcion, "ley-contra-la-corrupcion", "Ley contra la Corrupción (Decreto 31-2012)",
    [], 47, Corrupcion.documentos⟩,
  ⟨.delincuenciaOrganizada, "ley-contra-la-delincuencia-organizada", "Ley contra la Delincuencia Organizada (Decreto 21-2006)",
    [], 118, DelincuenciaOrganizada.documentos⟩,
  ⟨.narcoactividad, "ley-contra-la-narcoactividad", "Ley contra la Narcoactividad (Decreto 48-92 del Congreso de la República, con reformas)",
    [], 80, Narcoactividad.documentos⟩,
  ⟨.violenciaIntrafamiliar, "ley-contra-la-violencia-intrafamiliar", "Ley para Prevenir, Sancionar y Erradicar la Violencia Intrafamiliar (Decreto 97-96)",
    [], 14, ViolenciaIntrafamiliar.documentos⟩,
  ⟨.violenciaSexual, "ley-contra-la-violencia-sexual-explotacion-y-trata", "Ley contra la Violencia Sexual, Explotación y Trata de Personas (Decreto 9-2009)",
    [], 70, ViolenciaSexual.documentos⟩,
  ⟨.accesoInformacion, "ley-de-acceso-a-la-informacion-publica", "Ley de Acceso a la Información Pública (Decreto 57-2008)",
    [], 72, AccesoInformacion.documentos⟩,
  ⟨.actualizacionTributaria, "ley-de-actualizacion-tributaria", "Ley de Actualización Tributaria (Decreto 10-2012: ISR, vehículos, IVA y otros)",
    ["Copia del ICNL del texto original de 2012; no incorpora reformas posteriores (p. ej. 2019, 2022); verificar vigencia."], 181, ActualizacionTributaria.documentos⟩,
  ⟨.armas, "ley-de-armas-y-municiones", "Ley de Armas y Municiones (Decreto 15-2009)",
    [], 151, Armas.documentos⟩,
  ⟨.bancos, "ley-de-bancos-y-grupos-financieros", "Ley de Bancos y Grupos Financieros (Decreto 19-2002)",
    ["Copia publicada por el Banguat (versión 2021); verificar reformas posteriores."], 144, Bancos.documentos⟩,
  ⟨.consejosDesarrollo, "ley-de-consejos-de-desarrollo-urbano-y-rural", "Ley de los Consejos de Desarrollo Urbano y Rural (Decreto 11-2002)",
    [], 36, ConsejosDesarrollo.documentos⟩,
  ⟨.contrataciones, "ley-de-contrataciones-del-estado", "Ley de Contrataciones del Estado (Decreto 57-92)",
    [], 108, Contrataciones.documentos⟩,
  ⟨.carreraJudicial, "ley-de-la-carrera-judicial", "Ley de la Carrera Judicial (Decreto 32-2016)",
    ["Texto original de 2016; no incorpora el Decreto 17-2017 ni reformas posteriores; verificar vigencia.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 19, 20, 47, 59."], 76, CarreraJudicial.documentos⟩,
  ⟨.probidad, "ley-de-probidad", "Ley de Probidad y Responsabilidades de Funcionarios y Empleados Públicos (Decreto 89-2002)",
    [], 33, Probidad.documentos⟩,
  ⟨.ninez, "ley-de-proteccion-integral-de-la-ninez-y-adolescencia", "Ley de Protección Integral de la Niñez y Adolescencia (Decreto 27-2003)",
    ["Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 172."], 281, Ninez.documentos⟩,
  ⟨.medioAmbiente, "ley-de-proteccion-y-mejoramiento-del-medio-ambiente", "Ley de Protección y Mejoramiento del Medio Ambiente (Decreto 68-86)",
    ["Verificar reformas (Decretos 75-91, 1-93 y 90-2000)."], 42, MedioAmbiente.documentos⟩,
  ⟨.servicioCivil, "ley-de-servicio-civil", "Ley de Servicio Civil (Decreto 1748 del Congreso de la República)",
    [], 94, ServicioCivil.documentos⟩,
  ⟨.transito, "ley-de-transito", "Ley de Tránsito (Decreto 132-96)",
    ["Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 23."], 49, Transito.documentos⟩,
  ⟨.iva, "ley-del-impuesto-al-valor-agregado", "Ley del Impuesto al Valor Agregado (Decreto 27-92), texto de copia del TSE",
    ["Copia del TSE con reformas. Los artículos 179 y 181 que aparecen al final pertenecen al Decreto 10-2012 (reformas); los artículos 59-70 y 78-… no se reconocieron o fueron derogados; verificar vigencia.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125 …."], 67, IVA.documentos⟩,
  ⟨.organismoJudicial, "ley-del-organismo-judicial", "Ley del Organismo Judicial (Decreto 2-89 del Congreso de la República)",
    ["Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 166."], 208, OrganismoJudicial.documentos⟩,
  ⟨.contraloria, "ley-organica-de-la-contraloria-general-de-cuentas", "Ley Orgánica de la Contraloría General de Cuentas (Decreto 31-2002, actualizada a 2016)",
    [], 59, Contraloria.documentos⟩,
  ⟨.organismoLegislativo, "ley-organica-del-organismo-legislativo", "Ley Orgánica del Organismo Legislativo (Decreto 63-94 y sus reformas)",
    [], 180, OrganismoLegislativo.documentos⟩,
  ⟨.presupuesto, "ley-organica-del-presupuesto", "Ley Orgánica del Presupuesto (Decreto 101-97, con reformas)",
    ["Copia con reformas (Decreto 13-2013 y anteriores). Verificar reformas posteriores."], 102, Presupuesto.documentos⟩,
  ⟨.salud, "codigo-de-salud", "Código de Salud (Decreto 90-97)",
    ["Copia de la BVS-USAC; verificar reformas."], 245, Salud.documentos⟩,
  ⟨.adopciones, "ley-de-adopciones", "Ley de Adopciones (Decreto 77-2007)",
    [], 68, Adopciones.documentos⟩,
  ⟨.educacion, "ley-de-educacion-nacional", "Ley de Educación Nacional (Decreto Legislativo 12-91)",
    ["Copia de SITEAL/UNESCO; verificar reformas.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 6, 42, 87, 99."], 104, Educacion.documentos⟩,
  ⟨.mineria, "ley-de-mineria", "Ley de Minería (Decreto 48-97)",
    ["Copia del CENTER; verificar reformas y fallos de la Corte de Constitucionalidad (p. ej. art. 71).", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 5."], 94, Mineria.documentos⟩,
  ⟨.propiedadIndustrial, "ley-de-propiedad-industrial", "Ley de Propiedad Industrial (Decreto 57-2000)",
    ["Copia de FAOLEX del texto original; no incorpora reformas (Decreto 11-2006, 9-2003, 3-2013, etc.)."], 221, PropiedadIndustrial.documentos⟩,
  ⟨.mercadoValores, "ley-del-mercado-de-valores-y-mercancias", "Ley del Mercado de Valores y Mercancías (Decreto 34-96)",
    ["Copia de la SSF de El Salvador que incluye las reformas del Decreto 49-2008; verificar reformas posteriores."], 116, MercadoValores.documentos⟩,
  ⟨.forestal, "ley-forestal", "Ley Forestal (Decreto 101-96)",
    ["Copia del INAB; verificar reformas (p. ej. Decreto 90-2000)."], 117, Forestal.documentos⟩,
  ⟨.almacenes, "ley-de-almacenes-generales-de-deposito", "Ley de Almacenes Generales de Depósito (Decreto 1746)",
    ["Copia del Banguat; verificar reformas."], 33, Almacenes.documentos⟩,
  ⟨.areasProtegidas, "ley-de-areas-protegidas", "Ley de Áreas Protegidas (Decreto 4-89)",
    ["Copia de Defensores de la Naturaleza; verificar reformas (Decretos 18-89, 110-96, 117-97).", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 1, 17, 18, 19, 20, 21."], 89, AreasProtegidas.documentos⟩,
  ⟨.microfinanzas, "ley-de-entidades-de-microfinanzas-y-de-microfinanzas-sin-fines-de-lucro", "Ley de Entidades de Microfinanzas y de Entidades de Microfinanzas sin Fines de Lucro (Decreto 25-2016)",
    ["Copia del Banguat (2021)."], 87, Microfinanzas.documentos⟩,
  ⟨.idiomas, "ley-de-idiomas-nacionales", "Ley de Idiomas Nacionales (Decreto 19-2003)",
    [], 28, Idiomas.documentos⟩,
  ⟨.sociedadesFinancieras, "ley-de-sociedades-financieras-privadas", "Ley de Sociedades Financieras Privadas (Decreto-Ley 208)",
    ["Copia del Banguat; verificar reformas."], 20, SociedadesFinancieras.documentos⟩,
  ⟨.supervisionFinanciera, "ley-de-supervision-financiera", "Ley de Supervisión Financiera (Decreto 18-2002)",
    ["Copia del Banguat (2013); verificar reformas."], 23, SupervisionFinanciera.documentos⟩,
  ⟨.descentralizacion, "ley-general-de-descentralizacion", "Ley General de Descentralización (Decreto 14-2002)",
    [], 23, Descentralizacion.documentos⟩,
  ⟨.monetaria, "ley-monetaria", "Ley Monetaria (Decreto 17-2002)",
    ["Copia del Banguat; verificar reformas."], 29, Monetaria.documentos⟩,
  ⟨.bancoGuatemala, "ley-organica-del-banco-de-guatemala", "Ley Orgánica del Banco de Guatemala (Decreto 16-2002)",
    ["Copia del Banguat (2013); verificar reformas."], 88, BancoGuatemala.documentos⟩,
  ⟨.desarrolloSocial, "ley-de-desarrollo-social", "Ley de Desarrollo Social (Decreto 42-2001)",
    [], 51, DesarrolloSocial.documentos⟩,
  ⟨.dignificacionMujer, "ley-de-dignificacion-y-promocion-integral-de-la-mujer", "Ley de Dignificación y Promoción Integral de la Mujer (Decreto 7-99)",
    [], 30, DignificacionMujer.documentos⟩,
  ⟨.vivienda, "ley-de-vivienda", "Ley de Vivienda (Decreto 9-2012)",
    [], 80, Vivienda.documentos⟩,
  ⟨.fondoTierras, "ley-del-fondo-de-tierras", "Ley del Fondo de Tierras (Decreto 24-99)",
    ["Verificar reformas (Decreto 7-2010).", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 50."], 58, FondoTierras.documentos⟩,
  ⟨.catastro, "ley-del-registro-de-informacion-catastral", "Ley del Registro de Información Catastral (Decreto 41-2005)",
    [], 92, Catastro.documentos⟩,
  ⟨.servicioMunicipal, "ley-del-servicio-municipal", "Ley del Servicio Municipal (Decreto 1-87)",
    ["Copia de la SCP; verificar reformas."], 76, ServicioMunicipal.documentos⟩,
  ⟨.seguridadAlimentaria, "ley-del-sistema-nacional-de-seguridad-alimentaria-y-nutricional", "Ley del Sistema Nacional de Seguridad Alimentaria y Nutricional (Decreto 32-2005)",
    [], 44, SeguridadAlimentaria.documentos⟩,
  ⟨.garantiasMobiliarias, "ley-de-garantias-mobiliarias", "Ley de Garantías Mobiliarias (Decreto 51-2007)",
    ["Copia del Banguat (2013, incorpora reformas hasta esa fecha); verificar reformas posteriores."], 82, GarantiasMobiliarias.documentos⟩,
  ⟨.divisas, "ley-de-libre-negociacion-de-divisas", "Ley de Libre Negociación de Divisas (Decreto 94-2000)",
    ["Copia del Banguat (2013); verificar reformas posteriores."], 10, Divisas.documentos⟩,
  ⟨.animalesPeligrosos, "ley-para-el-control-de-animales-peligrosos", "Ley para el Control de Animales Peligrosos (Decreto 22-2003)",
    [], 50, AnimalesPeligrosos.documentos⟩,
  ⟨.firmasElectronicas, "ley-para-el-reconocimiento-de-las-comunicaciones-y-firmas-electronicas", "Ley para el Reconocimiento de las Comunicaciones y Firmas Electrónicas (Decreto 47-2008)",
    ["Escaneo de la publicación del Diario de Centro América con capa de texto; puede traer texto ajeno al decreto y errores.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 3, 8, 13, 15, 18, 25, 26, 33, 34, 51."], 48, FirmasElectronicas.documentos⟩,
  ⟨.financiamientoTerrorismo, "ley-para-prevenir-y-reprimir-el-financiamiento-del-terrorismo", "Ley para Prevenir y Reprimir el Financiamiento del Terrorismo (Decreto 58-2005)",
    ["**Posiblemente derogada**: según Prensa Libre y un boletín de Andersen, el Decreto 15-2026 (publicado el 17-jun-2026) la deroga junto con el Decreto 67-2001. Verificar. Texto histórico."], 26, FinanciamientoTerrorismo.documentos⟩,
  ⟨.transitoCompilado, "ley-de-transito-y-su-reglamento-compilado", "Ley de Tránsito y su Reglamento (compilado con reformas: AG 273-98, 395-2013, 335-2014)",
    ["Compilado de terceros (Soy502). **La numeración de artículos se reinicia** entre la Ley (Decreto 132-96) y el Reglamento; verificar en el PDF.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 83."], 197, TransitoCompilado.documentos⟩,
  ⟨.reglamentoContrataciones1992, "reglamento-de-la-ley-de-contrataciones-del-estado-1992", "Reglamento de la Ley de Contrataciones del Estado (Acuerdo Gubernativo 1056-92)",
    ["**Derogado** por el Acuerdo Gubernativo 122-2016 (según fuentes secundarias); texto histórico. Falta el AG 122-2016 (ver PENDIENTES.md).", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 25, 59, 60, 62."], 78, ReglamentoContrataciones1992.documentos⟩,
  ⟨.reglamentoPresupuesto, "reglamento-de-la-ley-organica-del-presupuesto", "Reglamento de la Ley Orgánica del Presupuesto (Acuerdo Gubernativo 540-2013)",
    ["Publicación del Diario de Centro América del 3-ene-2014 (copia USAC); no incorpora reformas posteriores.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 84."], 92, ReglamentoPresupuesto.documentos⟩,
  ⟨.registroForestal, "reglamento-del-registro-nacional-forestal", "Reglamento del Registro Nacional Forestal (certificación del acta JD.26.2015 del INAB)",
    ["Reglamento del Registro Nacional Forestal (no el Reglamento de la Ley Forestal). Verificar reformas.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 10."], 32, RegistroForestal.documentos⟩,
  ⟨.canteras, "ley-de-canteras", "Ley de Canteras (Decreto 47-69)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1969/47-69-y-mo-1-o-ley-de-canteras), un archivo por artículo concatenados; Decreto Número 47-69 del Congreso de la República de Guatemala. Publicado en el Diario de Centro América el 1969-09-19. En vigor desde 1969-09-20 (publication + 1 day (its own in-force clause); public Sin reformas posteriores garantizadas; verificar vigencia.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 1, 2, 3, 4, 5, 6, 7, 8, 9, 10."], 24, Canteras.documentos⟩,
  ⟨.caza, "ley-de-caza", "Ley de Caza (Decreto 36-2004)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2004/36-04-ley-de-caza), un archivo por artículo concatenados; Texto: copia secundaria de FAOLEX, <https://faolex.fao.org/en/documents/LEX-FAOC054703/decreto-n-36-04-ley-de-caza-gtm-2004>. Sin reformas posteriores garantizadas; verificar vigencia."], 36, Caza.documentos⟩,
  ⟨.escuelasNormales, "ley-de-escuelas-e-institutos-normales-con-especialidades", "Ley de Escuelas e Institutos Normales con Especialidades (Decreto 4-2026)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2026/4-2026-ley-de-escuelas-e-institutos-normales-con-especialidades), un archivo por artículo concatenados; Texto: copia secundaria, la edición del Diario de Centro América que publica el Congreso (<https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/594ac-4-2026.pdf>), leída de la copia de Sin reformas posteriores garantizadas; verificar vigencia."], 49, EscuelasNormales.documentos⟩,
  ⟨.autoridadPortuaria, "ley-de-la-autoridad-designada-del-sistema-portuario-nacional", "Ley de la Autoridad Designada del Sistema Portuario Nacional (Decreto 26-2024)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2024/26-2024-ley-de-la-autoridad-designada-del-sistema-portuario-nacional), un archivo por artículo concatenados; Texto: copia secundaria, la edición del Diario de Centro América que publica el Congreso (<https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/a4009-26-2024.pdf>), leída de la copia d Sin reformas posteriores garantizadas; verificar vigencia."], 51, AutoridadPortuaria.documentos⟩,
  ⟨.parcelamientosUrbanos, "ley-de-parcelamientos-urbanos", "Ley de Parcelamientos Urbanos (Decreto 1427)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1961/1-427-61-ley-de-parcelamientos-urbanos), un archivo por artículo concatenados; Texto: copia secundaria de FAOLEX, <https://faolex.fao.org/en/documents/LEX-FAOC061742/decreto-n-1-427-61-ley-de-parcelamientos-urbanos-gtm-1961>. Sin reformas posteriores garantizadas; verificar vigencia."], 36, ParcelamientosUrbanos.documentos⟩,
  ⟨.sanidadVegetalAnimal, "ley-de-sanidad-vegetal-y-animal", "Ley de Sanidad Vegetal y Animal (Decreto 36-98)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1998/36-98-ley-de-sanidad-vegetal-y-animal), un archivo por artículo concatenados; Texto: copia secundaria de FAOLEX, <https://faolex.fao.org/en/documents/LEX-FAOC014897/decreto-n-36-98-ley-de-sanidad-vegetal-y-animal-gtm-1998>. Sin reformas posteriores garantizadas; verificar vigencia."], 52, SanidadVegetalAnimal.documentos⟩,
  ⟨.tarjetasCredito, "ley-de-tarjetas-de-credito", "Ley de Tarjetas de Crédito (Decreto 2-2024)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2024/2-2024-ley-de-tarjetas-de-credito), un archivo por artículo concatenados; Texto: copia secundaria, la copia escaneada que publica el Congreso (<https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/0ede1-02-2024.pdf>), leída de la copia del Internet Archive < Sin reformas posteriores garantizadas; verificar vigencia."], 63, TarjetasCredito.documentos⟩,
  ⟨.vacunacion, "ley-de-vacunacion", "Ley de Vacunación (Decreto 25-2024)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2024/25-2024-ley-de-vacunacion), un archivo por artículo concatenados; Texto: copia secundaria, la edición del Diario de Centro América que publica el Congreso (<https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/15302-25-2024.pdf>), leída de la copia d Sin reformas posteriores garantizadas; verificar vigencia."], 30, Vacunacion.documentos⟩,
  ⟨.organismoEjecutivo, "ley-del-organismo-ejecutivo", "Ley del Organismo Ejecutivo (Decreto 114-97)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1997/114-97-ley-del-organismo-ejecutivo), un archivo por artículo concatenados; Texto: copia secundaria de WIPO Lex, <https://www.wipo.int/wipolex/en/legislation/details/2017>. Sin reformas posteriores garantizadas; verificar vigencia.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 38."], 55, OrganismoEjecutivo.documentos⟩,
  ⟨.pescaAcuicultura, "ley-general-de-pesca-y-acuicultura", "Ley General de Pesca y Acuicultura (Decreto 80-2002)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2002/80-02-ley-general-de-pesca-y-acuicultura), un archivo por artículo concatenados; Texto: copia secundaria de FAOLEX, <https://faolex.fao.org/en/documents/LEX-FAOC038848/decreto-n-80-02-ley-general-de-pesca-y-acuicultura-gtm-2002>. Sin reformas posteriores garantizadas; verificar vigencia."], 95, PescaAcuicultura.documentos⟩,
  ⟨.procuraduriaGeneral, "ley-organica-de-la-procuraduria-general-de-la-nacion", "Ley Orgánica de la Procuraduría General de la Nación (Decreto 7-2026)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2026/7-2026-ley-organica-de-la-procuraduria-general-de-la-nacion), un archivo por artículo concatenados; Texto: copia secundaria, la edición del Diario de Centro América que publica el Congreso (<https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/d6a1c-7-2026.pdf>), leída de la copia de Sin reformas posteriores garantizadas; verificar vigencia."], 66, ProcuraduriaGeneral.documentos⟩,
  ⟨.creditoHipotecario, "ley-organica-del-credito-hipotecario-nacional", "Ley Orgánica del Crédito Hipotecario Nacional de Guatemala (Decreto 25-79)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1979/25-79-ley-organica-del-credito-hipotecario-nacional-de-guatemala), un archivo por artículo concatenados; Decreto Número 25-79 del Congreso de la República de Guatemala. Publicado en el Diario de Centro América el 1979-05-30. En vigor desde 1979-06-14 (publication + 15 days (its own in-force clause); publ Sin reformas posteriores garantizadas; verificar vigencia.", "Números de artículo no reconocidos en el PDF (derogados, omitidos o con encabezado ilegible; consultar el PDF): 56."], 81, CreditoHipotecario.documentos⟩,
  ⟨.turismo, "ley-organica-del-instituto-guatemalteco-de-turismo", "Ley Orgánica del Instituto Guatemalteco de Turismo (Decreto 1701)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1967/1701-ley-organica-del-instituto-guatemalteco-de-turismo), un archivo por artículo concatenados; Texto: copia secundaria de FAOLEX, <https://faolex.fao.org/en/documents/LEX-FAOC206964/decreto-n-1701-ley-organica-del-instituto-guatemalteco-de-tu-gtm-1967>. Sin reformas posteriores garantizadas; verificar vigencia."], 55, Turismo.documentos⟩,
  ⟨.atencionCancer, "ley-para-la-atencion-integral-del-cancer", "Ley para la Atención Integral del Cáncer (Decreto 7-2024)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/2024/7-2024-ley-para-la-atencion-integral-del-cancer), un archivo por artículo concatenados; Texto: copia secundaria, la edición del Diario de Centro América que publica el Congreso (<https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/bef42-07-2024.pdf>), leída de la copia d Sin reformas posteriores garantizadas; verificar vigencia."], 44, AtencionCancer.documentos⟩,
  ⟨.reservasTerritoriales, "ley-reguladora-de-las-areas-de-reserva-territoriales", "Ley Reguladora de las Áreas de Reserva Territoriales del Estado (Decreto 126-97)",
    ["Fuente: copia secundaria `lexifina/guatemala-law` (decretos/1997/126-97-ley-reguladora-de-las-areas-de-reserva-territoriales), un archivo por artículo concatenados; Texto: copia secundaria de FAOLEX, <https://faolex.fao.org/en/documents/LEX-FAOC061842/decreto-n-126-97-ley-reguladora-de-las-areas-de-reserva-terr-gtm-1997>. Sin reformas posteriores garantizadas; verificar vigencia."], 36, ReservasTerritoriales.documentos⟩,
  ⟨.servicioCivico, "ley-del-servicio-civico", "Ley del Servicio Cívico (Decreto 20-2003)",
    [], 53, ServicioCivico.documentos⟩]

end Guatemala
