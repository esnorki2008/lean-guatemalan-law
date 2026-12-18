# AGENTS.md

Repositorio de legislación de Guatemala convertida a texto legible por LLM. Idioma: español.

## Estructura

- `leyes_raw/` — originales de trabajo de solo lectura. Se conservan fuera de esta distribución. Para dudas de transcripción, cotejar el documento de origen.
- `leyes/` — una carpeta por ley, con archivos `.md` generados desde los PDFs.
- `leyes/INDEX.md` — **mapa global**: por cada archivo, su contenido, rango de artículos, estructura (Títulos/Capítulos) y palabras clave. **Empezar siempre por aquí.**
- `leyes/<ley>/index.md` — resumen por archivo + lista de todos los artículos con su título (o primeras palabras si no tiene título).

## Leyes disponibles

| Carpeta | Ley | Archivos | Artículos | PDF original |
|---|---|---|---|---|
| `leyes/ley-electoral-y-de-partidos-politicos/` | Ley Electoral y de Partidos Políticos (Decreto 1-85 de la Asamblea Nacional Constituyente) | 10 | 277 | `leyes_raw/38e82-ley-electoral-y-de-partidos-politicos.pdf` |
| `leyes/ley-de-emision-del-pensamiento/` | Ley de Emisión del Pensamiento (Decreto 9 de la Asamblea Constituyente) | 10 | 82 | `leyes_raw/7c326-ley-de-emision-del-pensamiento.pdf` |
| `leyes/constitucion-politica/` | Constitución Política de la República de Guatemala | 9 | 308 | `leyes_raw/b376c-cprg.pdf` |
| `leyes/ley-de-amparo-exhibicion-personal-y-de-constitucionalidad/` | Ley de Amparo, Exhibición Personal y de Constitucionalidad (Decreto 1-86 de la Asamblea Nacional Constituyente) | 7 | 195 | `leyes_raw/c7796-ley-de-amparo-exhibicion-personal-y-de-constitucionalidad.pdf` |
| `leyes/ley-de-orden-publico/` | Ley de Orden Público (Decreto 7 de la Asamblea Nacional Constituyente) | 1 | 45 | `leyes_raw/e9c46-ley-de-orden-publico.pdf` |
| `leyes/codigo-procesal-penal/` | Código Procesal Penal (Decreto 51-92 del Congreso de la República) | 7 | 576 (incl. 21 Bis/Ter… de lexifina) | `leyes_raw/CODIGO_PROCESAL_PENAL.pdf` |
| `leyes/codigo-penal-1889/` | Código Penal de 1889 (Decreto 48; edición de 1914, **histórico, texto por OCR**) | 5 | 473 | `leyes_raw/27234.pdf` |
| `leyes/codigo-penal/` | Código Penal vigente (Decreto 17-73 del Congreso, compilación con reformas; notas `*Reformado/Adicionado…` dentro de cada artículo) | 4 | 552 (con `Bis` y letras; 33 incorporados de lexifina) | `leyes_raw/CODIGO_PENAL_17-73.pdf` |
| `leyes/ley-del-regimen-penitenciario/` | Ley del Régimen Penitenciario (Decreto 33-2006), texto original de 2006 | 1 | 102 | `leyes_raw/LEY_REGIMEN_PENITENCIARIO_33-2006.pdf` |
| `leyes/ley-de-aceptacion-de-cargos/` | Ley de Aceptación de Cargos (Decreto 10-2019; adiciona los arts. 491 Bis–491 Quaterdecies al Código Procesal Penal). OCR | 1 | 15 (del decreto) | `leyes_raw/LEY_ACEPTACION_DE_CARGOS_10-2019.pdf` |
| `leyes/ley-en-materia-de-antejuicio/` | Ley en Materia de Antejuicio (Decreto 85-2002), texto original de 2002. **Transcrita a mano de un escaneo** | 1 | 23 | `leyes_raw/LEY_ANTEJUICIO_85-2002.pdf` |
| `leyes/codigo-civil/` | Código Civil (Decreto Ley 106, con reformas hasta 2010) | 6 | 2096 | `leyes_raw/CODIGO_CIVIL_DL106.pdf` |
| `leyes/codigo-de-comercio/` | Código de Comercio (Decreto 2-70 del Congreso de la República) | 5 | 1059 (45 incorporados de lexifina) | `leyes_raw/CODIGO_DE_COMERCIO_2-70.pdf` |
| `leyes/codigo-de-migracion/` | Código de Migración (Decreto 44-2016) | 1 | 242 | `leyes_raw/CODIGO_DE_MIGRACION_44-2016.pdf` |
| `leyes/codigo-de-trabajo/` | Código de Trabajo (Decreto 1441 del Congreso de la República) | 17 | 436 (22 incorporados de lexifina) | `leyes_raw/CODIGO_DE_TRABAJO_1441.pdf` |
| `leyes/codigo-municipal/` | Código Municipal (Decreto 12-2002) | 1 | 181 | `leyes_raw/CODIGO_MUNICIPAL_12-2002.pdf` |
| `leyes/codigo-procesal-civil-y-mercantil/` | Código Procesal Civil y Mercantil (Decreto Ley 107) | 7 | 635 | `leyes_raw/CODIGO_PROCESAL_CIVIL_Y_MERCANTIL_DL107.pdf` |
| `leyes/codigo-tributario/` | Código Tributario (Decreto 6-91 del Congreso de la República) | 7 | 169 | `leyes_raw/CODIGO_TRIBUTARIO_6-91_wikisource.txt` |
| `leyes/ley-contra-el-femicidio/` | Ley contra el Femicidio y otras Formas de Violencia contra la Mujer (Decreto 22-2008) | 1 | 28 | `leyes_raw/LEY_CONTRA_FEMICIDIO_22-2008.pdf` |
| `leyes/ley-contra-el-lavado-de-dinero/` | Ley contra el Lavado de Dinero u Otros Activos (Decreto 67-2001) | 1 | 50 | `leyes_raw/LEY_CONTRA_LAVADO_DE_DINERO_67-2001.pdf` |
| `leyes/ley-contra-la-corrupcion/` | Ley contra la Corrupción (Decreto 31-2012) | 1 | 47 | `leyes_raw/LEY_CONTRA_LA_CORRUPCION_31-2012.pdf` |
| `leyes/ley-contra-la-delincuencia-organizada/` | Ley contra la Delincuencia Organizada (Decreto 21-2006) | 1 | 118 | `leyes_raw/LEY_CONTRA_DELINCUENCIA_ORGANIZADA_21-2006.pdf` |
| `leyes/ley-contra-la-narcoactividad/` | Ley contra la Narcoactividad (Decreto 48-92 del Congreso de la República, con reformas) | 1 | 80 | `leyes_raw/LEY_CONTRA_NARCOACTIVIDAD_48-92.pdf` |
| `leyes/ley-contra-la-violencia-intrafamiliar/` | Ley para Prevenir, Sancionar y Erradicar la Violencia Intrafamiliar (Decreto 97-96) | 1 | 14 | `leyes_raw/LEY_VIOLENCIA_INTRAFAMILIAR_97-96.pdf` |
| `leyes/ley-contra-la-violencia-sexual-explotacion-y-trata/` | Ley contra la Violencia Sexual, Explotación y Trata de Personas (Decreto 9-2009) | 1 | 70 | `leyes_raw/LEY_VIOLENCIA_SEXUAL_TRATA_9-2009.pdf` |
| `leyes/ley-de-acceso-a-la-informacion-publica/` | Ley de Acceso a la Información Pública (Decreto 57-2008) | 1 | 72 | `leyes_raw/LEY_ACCESO_INFORMACION_PUBLICA_57-2008.pdf` |
| `leyes/ley-de-actualizacion-tributaria/` | Ley de Actualización Tributaria (Decreto 10-2012: ISR, vehículos, IVA y otros) | 8 | 181 | `leyes_raw/LEY_ACTUALIZACION_TRIBUTARIA_10-2012.pdf` |
| `leyes/ley-de-armas-y-municiones/` | Ley de Armas y Municiones (Decreto 15-2009) | 1 | 151 | `leyes_raw/LEY_DE_ARMAS_Y_MUNICIONES_15-2009.pdf` |
| `leyes/ley-de-bancos-y-grupos-financieros/` | Ley de Bancos y Grupos Financieros (Decreto 19-2002) | 1 | 144 | `leyes_raw/LEY_DE_BANCOS_19-2002.pdf` |
| `leyes/ley-de-consejos-de-desarrollo-urbano-y-rural/` | Ley de los Consejos de Desarrollo Urbano y Rural (Decreto 11-2002) | 1 | 36 | `leyes_raw/LEY_CONSEJOS_DESARROLLO_11-2002.pdf` |
| `leyes/ley-de-contrataciones-del-estado/` | Ley de Contrataciones del Estado (Decreto 57-92) | 1 | 108 | `leyes_raw/LEY_CONTRATACIONES_DEL_ESTADO_57-92.pdf` |
| `leyes/ley-de-la-carrera-judicial/` | Ley de la Carrera Judicial (Decreto 32-2016) | 1 | 76 | `leyes_raw/LEY_CARRERA_JUDICIAL_32-2016.pdf` |
| `leyes/ley-de-probidad/` | Ley de Probidad y Responsabilidades de Funcionarios y Empleados Públicos (Decreto 89-2002) | 1 | 33 | `leyes_raw/LEY_DE_PROBIDAD_89-2002.pdf` |
| `leyes/ley-de-proteccion-integral-de-la-ninez-y-adolescencia/` | Ley de Protección Integral de la Niñez y Adolescencia (Decreto 27-2003) | 4 | 281 | `leyes_raw/LEY_PINA_27-2003.pdf` |
| `leyes/ley-de-proteccion-y-mejoramiento-del-medio-ambiente/` | Ley de Protección y Mejoramiento del Medio Ambiente (Decreto 68-86) | 1 | 42 | `leyes_raw/LEY_MEDIO_AMBIENTE_68-86.pdf` |
| `leyes/ley-de-servicio-civil/` | Ley de Servicio Civil (Decreto 1748 del Congreso de la República) | 1 | 94 | `leyes_raw/LEY_DE_SERVICIO_CIVIL_1748.pdf` |
| `leyes/ley-de-transito/` | Ley de Tránsito (Decreto 132-96) | 1 | 49 | `leyes_raw/LEY_DE_TRANSITO_132-96.pdf` |
| `leyes/ley-del-impuesto-al-valor-agregado/` | Ley del Impuesto al Valor Agregado (Decreto 27-92), texto de copia del TSE | 1 | 67 | `leyes_raw/LEY_IVA_27-92.pdf` |
| `leyes/ley-del-organismo-judicial/` | Ley del Organismo Judicial (Decreto 2-89 del Congreso de la República) | 1 | 208 | `leyes_raw/LEY_DEL_ORGANISMO_JUDICIAL_2-89.pdf` |
| `leyes/ley-organica-de-la-contraloria-general-de-cuentas/` | Ley Orgánica de la Contraloría General de Cuentas (Decreto 31-2002, actualizada a 2016) | 1 | 59 | `leyes_raw/LEY_ORGANICA_CGC_31-2002.pdf` |
| `leyes/ley-organica-del-organismo-legislativo/` | Ley Orgánica del Organismo Legislativo (Decreto 63-94 y sus reformas) | 12 | 180 | `leyes_raw/LEY_ORGANICA_ORGANISMO_LEGISLATIVO_63-94.pdf` |
| `leyes/ley-organica-del-presupuesto/` | Ley Orgánica del Presupuesto (Decreto 101-97, con reformas) | 1 | 102 | `leyes_raw/LEY_ORGANICA_DEL_PRESUPUESTO_101-97.pdf` |
| `leyes/codigo-de-salud/` | Código de Salud (Decreto 90-97) | 4 | 245 | `leyes_raw/CODIGO_DE_SALUD_90-97.pdf` |
| `leyes/ley-de-adopciones/` | Ley de Adopciones (Decreto 77-2007) | 1 | 68 | `leyes_raw/LEY_ADOPCIONES_77-2007.pdf` |
| `leyes/ley-de-educacion-nacional/` | Ley de Educación Nacional (Decreto Legislativo 12-91) | 1 | 104 | `leyes_raw/LEY_EDUCACION_NACIONAL_12-91.pdf` |
| `leyes/ley-de-mineria/` | Ley de Minería (Decreto 48-97) | 1 | 94 | `leyes_raw/LEY_DE_MINERIA_48-97.pdf` |
| `leyes/ley-de-propiedad-industrial/` | Ley de Propiedad Industrial (Decreto 57-2000) | 8 | 221 | `leyes_raw/LEY_PROPIEDAD_INDUSTRIAL_57-2000.pdf` |
| `leyes/ley-del-mercado-de-valores-y-mercancias/` | Ley del Mercado de Valores y Mercancías (Decreto 34-96) | 1 | 116 | `leyes_raw/LEY_MERCADO_VALORES_34-96.pdf` |
| `leyes/ley-forestal/` | Ley Forestal (Decreto 101-96) | 1 | 117 | `leyes_raw/LEY_FORESTAL_101-96.pdf` |
| `leyes/ley-de-almacenes-generales-de-deposito/` | Ley de Almacenes Generales de Depósito (Decreto 1746) | 1 | 33 | `leyes_raw/LEY_ALMACENES_GENERALES_DEPOSITO_1746.pdf` |
| `leyes/ley-de-areas-protegidas/` | Ley de Áreas Protegidas (Decreto 4-89) | 1 | 89 | `leyes_raw/LEY_AREAS_PROTEGIDAS_4-89.pdf` |
| `leyes/ley-de-entidades-de-microfinanzas-y-de-microfinanzas-sin-fines-de-lucro/` | Ley de Entidades de Microfinanzas y de Entidades de Microfinanzas sin Fines de Lucro (Decreto 25-2016) | 1 | 87 | `leyes_raw/LEY_MICROFINANZAS_25-2016.pdf` |
| `leyes/ley-de-idiomas-nacionales/` | Ley de Idiomas Nacionales (Decreto 19-2003) | 1 | 28 | `leyes_raw/LEY_IDIOMAS_NACIONALES_19-2003.pdf` |
| `leyes/ley-de-sociedades-financieras-privadas/` | Ley de Sociedades Financieras Privadas (Decreto-Ley 208) | 1 | 20 | `leyes_raw/LEY_SOCIEDADES_FINANCIERAS_PRIVADAS_DL208.pdf` |
| `leyes/ley-de-supervision-financiera/` | Ley de Supervisión Financiera (Decreto 18-2002) | 1 | 23 | `leyes_raw/LEY_SUPERVISION_FINANCIERA_18-2002.pdf` |
| `leyes/ley-general-de-descentralizacion/` | Ley General de Descentralización (Decreto 14-2002) | 1 | 23 | `leyes_raw/LEY_DESCENTRALIZACION_14-2002.pdf` |
| `leyes/ley-monetaria/` | Ley Monetaria (Decreto 17-2002) | 1 | 29 | `leyes_raw/LEY_MONETARIA_17-2002.pdf` |
| `leyes/ley-organica-del-banco-de-guatemala/` | Ley Orgánica del Banco de Guatemala (Decreto 16-2002) | 1 | 88 | `leyes_raw/LEY_ORGANICA_BANGUAT_16-2002.pdf` |
| `leyes/ley-de-desarrollo-social/` | Ley de Desarrollo Social (Decreto 42-2001) | 1 | 51 | `leyes_raw/LEY_DESARROLLO_SOCIAL_42-2001.pdf` |
| `leyes/ley-de-dignificacion-y-promocion-integral-de-la-mujer/` | Ley de Dignificación y Promoción Integral de la Mujer (Decreto 7-99) | 1 | 30 | `leyes_raw/LEY_DIGNIFICACION_MUJER_7-99.pdf` |
| `leyes/ley-de-vivienda/` | Ley de Vivienda (Decreto 9-2012) | 1 | 80 | `leyes_raw/LEY_VIVIENDA_9-2012.pdf` |
| `leyes/ley-del-fondo-de-tierras/` | Ley del Fondo de Tierras (Decreto 24-99) | 1 | 58 | `leyes_raw/LEY_FONDO_DE_TIERRAS_24-99.pdf` |
| `leyes/ley-del-registro-de-informacion-catastral/` | Ley del Registro de Información Catastral (Decreto 41-2005) | 1 | 92 | `leyes_raw/LEY_REGISTRO_INFORMACION_CATASTRAL_41-2005.pdf` |
| `leyes/ley-del-servicio-municipal/` | Ley del Servicio Municipal (Decreto 1-87) | 1 | 76 | `leyes_raw/LEY_SERVICIO_MUNICIPAL_1-87.pdf` |
| `leyes/ley-del-sistema-nacional-de-seguridad-alimentaria-y-nutricional/` | Ley del Sistema Nacional de Seguridad Alimentaria y Nutricional (Decreto 32-2005) | 1 | 44 | `leyes_raw/LEY_SEGURIDAD_ALIMENTARIA_32-2005.pdf` |
| `leyes/ley-de-garantias-mobiliarias/` | Ley de Garantías Mobiliarias (Decreto 51-2007) | 1 | 82 | `leyes_raw/LEY_GARANTIAS_MOBILIARIAS_51-2007.pdf` |
| `leyes/ley-de-libre-negociacion-de-divisas/` | Ley de Libre Negociación de Divisas (Decreto 94-2000) | 1 | 10 | `leyes_raw/LEY_NEGOCIACION_DIVISAS_94-2000.pdf` |
| `leyes/ley-para-el-control-de-animales-peligrosos/` | Ley para el Control de Animales Peligrosos (Decreto 22-2003) | 1 | 50 | `leyes_raw/LEY_ANIMALES_PELIGROSOS_22-2003.pdf` |
| `leyes/ley-para-el-reconocimiento-de-las-comunicaciones-y-firmas-electronicas/` | Ley para el Reconocimiento de las Comunicaciones y Firmas Electrónicas (Decreto 47-2008) | 1 | 48 | `leyes_raw/LEY_FIRMAS_ELECTRONICAS_47-2008.pdf` |
| `leyes/ley-para-prevenir-y-reprimir-el-financiamiento-del-terrorismo/` | Ley para Prevenir y Reprimir el Financiamiento del Terrorismo (Decreto 58-2005) | 1 | 26 | `leyes_raw/LEY_FINANCIAMIENTO_TERRORISMO_58-2005.pdf` |
| `leyes/ley-de-transito-y-su-reglamento-compilado/` | Ley de Tránsito y su Reglamento (compilado con reformas: AG 273-98, 395-2013, 335-2014) | 7 | 197 | `leyes_raw/LEY_TRANSITO_Y_REGLAMENTO_COMPILADO.pdf` |
| `leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/` | Reglamento de la Ley de Contrataciones del Estado (Acuerdo Gubernativo 1056-92) | 1 | 78 | `leyes_raw/REGLAMENTO_CONTRATACIONES_1056-92.pdf` |
| `leyes/reglamento-de-la-ley-organica-del-presupuesto/` | Reglamento de la Ley Orgánica del Presupuesto (Acuerdo Gubernativo 540-2013) | 1 | 92 | `leyes_raw/REGLAMENTO_PRESUPUESTO_540-2013.pdf` |
| `leyes/reglamento-del-registro-nacional-forestal/` | Reglamento del Registro Nacional Forestal (certificación del acta JD.26.2015 del INAB) | 1 | 32 | `leyes_raw/REGLAMENTO_REGISTRO_NACIONAL_FORESTAL_INAB.pdf` |
| `leyes/ley-de-canteras/` | Ley de Canteras (Decreto 47-69) | 1 | 24 | `leyes_raw/LEXIFINA_ley-de-canteras.txt` |
| `leyes/ley-de-caza/` | Ley de Caza (Decreto 36-2004) | 1 | 36 | `leyes_raw/LEXIFINA_ley-de-caza.txt` |
| `leyes/ley-de-escuelas-e-institutos-normales-con-especialidades/` | Ley de Escuelas e Institutos Normales con Especialidades (Decreto 4-2026) | 1 | 49 | `leyes_raw/LEXIFINA_ley-de-escuelas-e-institutos-normales-con-especialidades.txt` |
| `leyes/ley-de-la-autoridad-designada-del-sistema-portuario-nacional/` | Ley de la Autoridad Designada del Sistema Portuario Nacional (Decreto 26-2024) | 1 | 51 | `leyes_raw/LEXIFINA_ley-de-la-autoridad-designada-del-sistema-portuario-nacional.txt` |
| `leyes/ley-de-parcelamientos-urbanos/` | Ley de Parcelamientos Urbanos (Decreto 1427) | 1 | 36 | `leyes_raw/LEXIFINA_ley-de-parcelamientos-urbanos.txt` |
| `leyes/ley-de-sanidad-vegetal-y-animal/` | Ley de Sanidad Vegetal y Animal (Decreto 36-98) | 1 | 52 | `leyes_raw/LEXIFINA_ley-de-sanidad-vegetal-y-animal.txt` |
| `leyes/ley-de-tarjetas-de-credito/` | Ley de Tarjetas de Crédito (Decreto 2-2024) | 1 | 63 | `leyes_raw/LEXIFINA_ley-de-tarjetas-de-credito.txt` |
| `leyes/ley-de-vacunacion/` | Ley de Vacunación (Decreto 25-2024) | 1 | 30 | `leyes_raw/LEXIFINA_ley-de-vacunacion.txt` |
| `leyes/ley-del-organismo-ejecutivo/` | Ley del Organismo Ejecutivo (Decreto 114-97) | 1 | 55 | `leyes_raw/LEXIFINA_ley-del-organismo-ejecutivo.txt` |
| `leyes/ley-general-de-pesca-y-acuicultura/` | Ley General de Pesca y Acuicultura (Decreto 80-2002) | 1 | 95 | `leyes_raw/LEXIFINA_ley-general-de-pesca-y-acuicultura.txt` |
| `leyes/ley-organica-de-la-procuraduria-general-de-la-nacion/` | Ley Orgánica de la Procuraduría General de la Nación (Decreto 7-2026) | 1 | 66 | `leyes_raw/LEXIFINA_ley-organica-de-la-procuraduria-general-de-la-nacion.txt` |
| `leyes/ley-organica-del-credito-hipotecario-nacional/` | Ley Orgánica del Crédito Hipotecario Nacional de Guatemala (Decreto 25-79) | 1 | 81 | `leyes_raw/LEXIFINA_ley-organica-del-credito-hipotecario-nacional.txt` |
| `leyes/ley-organica-del-instituto-guatemalteco-de-turismo/` | Ley Orgánica del Instituto Guatemalteco de Turismo (Decreto 1701) | 1 | 55 | `leyes_raw/LEXIFINA_ley-organica-del-instituto-guatemalteco-de-turismo.txt` |
| `leyes/ley-para-la-atencion-integral-del-cancer/` | Ley para la Atención Integral del Cáncer (Decreto 7-2024) | 1 | 44 | `leyes_raw/LEXIFINA_ley-para-la-atencion-integral-del-cancer.txt` |
| `leyes/ley-reguladora-de-las-areas-de-reserva-territoriales/` | Ley Reguladora de las Áreas de Reserva Territoriales del Estado (Decreto 126-97) | 1 | 36 | `leyes_raw/LEXIFINA_ley-reguladora-de-las-areas-de-reserva-territoriales.txt` |
| `leyes/ley-del-servicio-civico/` | Ley del Servicio Cívico (Decreto 20-2003) | 1 | 53 | `leyes_raw/LEY_SERVICIO_CIVICO_20-2003.pdf` |

## Cómo buscar

1. Leer `leyes/INDEX.md` para ubicar la ley/archivo por tema o palabras clave; luego `leyes/<ley>/index.md` para el artículo exacto.
2. Leer solo el archivo necesario; cada uno es un Libro/Título/Capítulo completo (≈3–60 KB).
3. Para buscar por texto usar Grep sobre `leyes/` (p. ej. `Artículo 135`, `amparo`, `estado de sitio`).

## Convenciones de los .md

- Jerarquía de encabezados: `##` Libro · `###` Título · `####` Capítulo · `#####` Sección · `######` Artículo (`###### Artículo N`).
- Cada archivo inicia con el nombre de la ley y la línea `Fuente:` que apunta al PDF.
- Archivos numerados en orden de lectura (`00-preambulo.md` = considerandos/decreto).
- La numeración de artículos **se reinicia** en las Disposiciones Transitorias y Finales (Constitución: Artículos 1–27 transitorios, tras el 281). Usar siempre el archivo/título para desambiguar.
- En la Ley Electoral existen artículos `Bis` (el número aparece repetido, p. ej. 15 y 15 Bis).
- Artículos derogados aparecen como `Derogado` o conservan su texto original; verificar vigencia fuera de este repo.

## Reglas para agentes

- **Citar** siempre ley + artículo (+ archivo) al responder; no parafrasear sin indicar la fuente.
- No inventar contenido ni completar artículos faltantes: ante discrepancia, consultar el PDF en `leyes_raw/`.
- Los textos son versiones de los PDFs proporcionados y pueden estar desactualizados o con reformas no incorporadas.
- Para añadir una ley: copiar el PDF a `leyes_raw/`, crear su carpeta en `leyes/` con `index.md` y actualizar la tabla de este archivo.

## Pendiente / limitaciones

- Conversión automática: puede haber saltos de párrafo imperfectos, títulos de artículos fusionados con el cuerpo y encabezados de portada fragmentados (p. ej. Ley de Orden Público).
- Tablas o imágenes, de existir, no se convirtieron.
- `codigo-penal-1889` proviene de un escaneo: el texto es OCR con errores de reconocimiento (letras/dígitos confundidos, párrafos mezclados) y es un código histórico, no el vigente. Verificar siempre contra `leyes_raw/27234.pdf`. Sus Títulos solo se listan en su `index.md` (no hay encabezados `###` en el cuerpo).
- **Códigos penales:** `codigo-penal/` (Decreto 17-73) es el vigente; `codigo-penal-1889/` es histórico y derogado. No confundirlos al citar (p. ej. la conmutación está en `codigo-penal` art. 50).
- **Calidad de las leyes nuevas:** `codigo-penal` y `ley-del-regimen-penitenciario` son texto digital limpio pero **sin reformas recientes** (p. ej. Decreto 3-2025 sobre el Régimen Penitenciario y el Código Penal no está incorporado). `ley-de-aceptacion-de-cargos` es OCR (un artículo 5 aparece leído como "6" en el PDF; el `.md` numera 1–15 en orden). `ley-en-materia-de-antejuicio` es transcripción manual del escaneo (sin capa de texto; el único punto ilegible, art. 3, se resolvió luego con OCR) y no incorpora fallos de la Corte de Constitucionalidad. En todos, el PDF de `leyes_raw/` es la fuente de verdad y la vigencia debe verificarse fuera del repo.
- **Referencias cruzadas útiles:** la aceptación de cargos remite al Código Procesal Penal art. 124 (reparación digna) y al Código Penal art. 76; la conmutación (Código Penal art. 50) y las lesiones culposas (art. 150) están en `codigo-penal`; las medidas sustitutivas y su revisión están en `codigo-procesal-penal` (arts. 264 y 277). El [Código Procesal Penal, art. 264 Bis](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L1949), se incorporó desde una copia secundaria.
- **Estado de Lean 4:** el corte de 90 entradas del índice está en `Guatemala/`. La cobertura de texto y la de reglas se detallan por instrumento en `datos/cobertura.tsv`. Véanse `README.md` y `CONTRIBUTING.md` para regenerar y verificar las fuentes, reglas y remisiones.
- **Leyes descargadas en lote (diciembre 2026):** provienen de copias de terceros (sitios de gobierno, ICNL, Banguat, universidades, Wikisource, etc.), **no de la publicación oficial consolidada**. Cada `index.md` y cada archivo indican en un aviso la procedencia, las reformas que se sabe que faltan y los números de artículo no reconocidos (derogados, omitidos o ilegibles). La numeración se reconstruye por secuencia; en `index.md` los huecos aparecen listados. **Verificar siempre vigencia y reformas fuera del repo.**
- Escaneos con OCR (`codigo-de-migracion`, `ley-de-aceptacion-de-cargos`, `codigo-penal-1889`) pueden tener errores de reconocimiento.
- Reproducibilidad: `scripts/registro_leyes.json` + `python -I scripts/convertir_lote.py scripts/registro_leyes.json [slug ...]` regenera las leyes del lote (borra y reescribe los `.md` de esa carpeta); `scripts/actualizar_indice_global.py` y `scripts/actualizar_agents.py` añaden las leyes nuevas a `INDEX.md` y a esta tabla.
- **`PENDIENTES.md` (raíz)** lista todo lo que falta descargar y qué necesita ayuda humana (sitios con anti-bot, leyes sin fuente, textos de baja calidad). Consultarlo y actualizarlo al añadir leyes. Nota de vigencia: el Decreto 15-2026 (Ley Integral contra el Lavado de Dinero) derogaría `ley-contra-el-lavado-de-dinero` y `ley-para-prevenir-y-reprimir-el-financiamiento-del-terrorismo`.
- La [Ley del Organismo Ejecutivo](leyes/ley-del-organismo-ejecutivo/index.md) se incorporó desde una copia secundaria. Ver [PENDIENTES.md](PENDIENTES.md) para las fuentes y ediciones aún por conseguir.
- **OCR:** `scripts/ocr_pdf.py` (RapidOCR, instalado con `pip install rapidocr-onnxruntime`) hace OCR de un PDF página por página: `python -I scripts/ocr_pdf.py entrada.pdf salida.txt [dpi]`. Sirve para escaneos de una sola columna; en PDFs de varias columnas (gacetas del Diario de Centro América) mezcla columnas y es **peor** que la capa de texto existente. Se probó contra `codigo-de-migracion`, `ley-de-aceptacion-de-cargos` y `codigo-penal-1889`: no mejoró el conteo de artículos, así que se conservaron las versiones previas. Los reglamentos cargados llevan el prefijo `reglamento-`.
- Scripts de conversión: `scripts/convertir_nuevas.py` (Código Procesal Penal, Código Penal 1889) y `scripts/convertir_adicionales.py` (Código Penal 17-73, Régimen Penitenciario, Aceptación de Cargos; Antejuicio se transcribió a mano).
- Los índices (`INDEX.md`, `index.md`) son generados automáticamente; las palabras clave son por frecuencia y los títulos de artículo son heurísticos. Si se añade una ley, regenerarlos.
- **Incorporación desde `lexifina/guatemala-law` (2026-12-12):** `scripts/incorporar_faltantes.py` insertó en `codigo-de-comercio` (45), `codigo-de-trabajo` (22), `codigo-penal` (33) y `codigo-procesal-penal` (21; p. ej. **art. 264 Bis**) los artículos que la conversión del PDF no había reconocido; cada uno lleva una nota `*[Artículo incorporado desde lexifina/guatemala-law…]*` y el `index.md` lo avisa. No se reemplazó ningún texto previo. `scripts/importar_lexifina.py` carga leyes completas desde ese repo (texto en `leyes_raw/LEXIFINA_<slug>.txt`): Organismo Ejecutivo 114-97, Tarjetas de Crédito 2-2024, PGN 7-2026, Crédito Hipotecario 25-79, Autoridad Portuaria 26-2024, Sanidad Vegetal y Animal, Pesca, Caza, Cáncer, Vacunación, Escuelas Normales 4-2026, Turismo (INGUAT), Reservas Territoriales, Parcelamientos Urbanos y Canteras (esta última incompleta: 24 de 34). **Estado Lean (actualizado):** `scripts/generar.py --check` pasa de nuevo (90 entradas, 13,013 encabezados, incluida la Ley del Servicio Cívico). El cuerpo base y los lotes 1–253 de `Guatemala/Reglas/Lote*.lean` suman 13,076 reglas sobre 10,289 artículos. La revisión añade 1,192 reglas en 525 artículos, para un total de 14,268 reglas sobre 10,814 artículos. Las otras 2,199 citas se modelan en `Guatemala/Formalizacion/` con 2,068 hipótesis parciales (2,079 ramas) y 131 bloqueos documentales. Véanse `REVISION.md` y `datos/revision.tsv` para las 2,593 decisiones iniciales. La revisión documental de 1,463 propuestas en `REVISION_INDIVIDUAL.md` aconseja mantener 305 en simulación, reformular 797 y cotejar fuentes o versiones en 361. Ver `scripts/revision_individual.tsv` para criterios y huellas. Cruzar `datos/articulos.tsv` y `datos/formalizaciones.tsv` por archivo y línea. Las hipótesis requieren aceptación explícita y revisión jurídica.
