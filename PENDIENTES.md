# PENDIENTES

Registro de lo que **falta cargar o mejorar** en el repositorio de legislación de Guatemala. Última actualización: 2026-12-12.
El [índice general](leyes/INDEX.md) contiene **90 entradas**. Los originales de trabajo en `leyes_raw/` se conservan por separado. La [cobertura por instrumento](datos/cobertura.tsv) refleja las incorporaciones posteriores a los recuentos iniciales de esta lista.

## Cómo usar este archivo

**Cómo entregar un archivo** (lo que necesita ayuda humana)

1. Descarga el PDF (o DOC/TXT) desde el navegador y déjalo en `leyes_raw/` con nombre `TIPO_NOMBRE_NUMERO.pdf` (p. ej. `LEY_EXTINCION_DOMINIO_55-2010.pdf`). Cualquier nombre sirve; yo lo renombro.
2. Avísame con el ID de la fila (p. ej. `A1`). Yo convierto con `scripts/convertir_lote.py`, genero `index.md`, actualizo `leyes/INDEX.md` y `AGENTS.md`, y tacho el ítem aquí.
3. Si reemplaza una ley ya cargada (sección C), dime el slug de `leyes/<slug>/`; se regenera encima.

**Convenciones**
- Prioridad: 🔴 alta (norma central o vigente muy usada) · 🟡 media · 🟢 baja.
- Los bloqueos son del lado del sitio fuente (JavaScript, Cloudflare/Incapsula, 403). **No se sortearon verificaciones anti-bot.**
- Preferir siempre la **fuente oficial** (Congreso, Diario de Centro América, ministerios) sobre copias de terceros.
- No hay reformas incorporadas en ninguna ley salvo que su `index.md` lo diga. La vigencia debe verificarse fuera del repo.

---

## A. Bloqueadas por el sitio (necesitan navegador humano)

La URL existe; la descarga automática falla. Con tu navegador suele funcionar.

| ID | Pri. | Norma | URL candidata | Problema |
|---|---|---|---|---|
| A1 | 🔴 | Ley de Extinción de Dominio (Decreto 55-2010) | https://oas.org/ext/Portals/33/Files/Member-States/Guate_intro_textfun_esp_8.pdf · https://gt.vlex.com/vid/decreto-no-55-2010-929482697 | OEA: verificación de bot (403); vLex pide cuenta |
| ~~A2~~ ✅ | 🔴 | Ley del Organismo Ejecutivo (Decreto 114-97) | https://www.maga.gob.gt/download/DecretoNo114-97.pdf · https://wipolex-resources-eu-central-1-358922420655.s3.amazonaws.com/edocs/lexdocs/laws/es/gt/gt009es.pdf | 403 por curl | **RESUELTO 2026-12-12: cargada desde lexifina/guatemala-law.**
| A3 | 🔴 | Ley Orgánica del Ministerio Público (Decreto 40-94, con reformas 18-2016, 52-94, etc.) | https://guatemala.justia.com/nacionales/leyes/decreto-no-40-1994-mar-5-1994/gdoc | El PDF de mingob (`Ley-organica-del-MP.pdf`, 46 MB) resultó ser otro documento |
| A4 | 🔴 | Ley del Registro Nacional de las Personas (Decreto 90-2005) | https://mingob.gob.gt/mingobsites/repeju/wp-content/uploads/sites/2/2024/04/Decreto-Numero-90-2005.pdf · https://guatemala.justia.com/nacionales/leyes/decreto-no-90-2005-nov-23-2005/gdoc | 404 / JavaScript |
| A5 | 🔴 | Ley de Competencia (Decreto 32-2024, reformada por Decreto 8-2025) | https://leap.unep.org/en/countries/gt/national-legislation/decreto-no-32-2024-ley-de-competencia (FAOLEX `gua235924.pdf`) | La copia de AmCham da 404; falta texto con reformas |
| A6 | 🟡 | Ley Orgánica del IGSS (Decreto 295) | https://www.igssgt.org/ley_acceso_info/pdfs/Ley/inciso_6/Ley%20Organica%20295.pdf · https://www.ilo.org/dyn/travail/docs/2058/GUA-Decreto295-46-InstitutoSeguridadSociall[1].pdf | 404 por curl |
| A7 | 🟡 | Ley de Derecho de Autor y Derechos Conexos (Decreto 33-98, con 56-2000, 11-2006, 21-2018) | https://www.wipo.int/wipolex/es/legislation/details/19165 | WIPO exige navegador; el PDF en español se abre desde la ficha |
| A8 | 🟡 | Ley de Bancos y Grupos Financieros, versión 2025 | https://pinfex.banguat.gob.gt/sites/default/files/banguat/leyes/2025/ley_bancos_y_grupos_financieros.pdf | Sin respuesta. Hoy está la versión Banguat 2021 |
| A9 | 🟢 | Ley General de Descentralización + Reglamento (AG 312-2002) | https://scp.gob.gt/wp-content/uploads/2024/03/Ley-General-de-Descentralizacion-y-su-Reglamento.pdf | No se intentó; la ley ya está cargada, falta el reglamento |
| A10 | 🟡 | Ley de Sindicalización y Regulación de la Huelga de los Trabajadores del Estado (Decreto 71-86) | https://www.congreso.gob.gt/detalle_pdf/decretos/1698 | Incapsula (ver A0) |

### A0. Sitio del Congreso (la mejora más grande posible)

`https://www.congreso.gob.gt/detalle_pdf/decretos/<id>` es la **fuente oficial de todos los decretos y sus reformas**, pero está protegida por Incapsula y no se puede automatizar. Si descargas desde un navegador los decretos que aparecen en este archivo (o, mejor, todos los de las leyes cargadas), mejora la calidad de todo el repo: texto oficial, reformas incorporadas y huecos resueltos. Ejemplo conocido: `decretos/1698` = Decreto 71-86.

---

## B. Normas sin fuente encontrada todavía

No hay copia fiel descargable. Cualquier PDF razonable (idealmente oficial) sirve.

### B1. Leyes
| ID | Pri. | Norma | Notas |
|---|---|---|---|
| B1 | 🔴 | **Decreto 15-2026**, Ley Integral para la Prevención y Represión del Lavado de Dinero u Otros Activos y del Financiamiento del Terrorismo (publicado 17-jun-2026) | Según Prensa Libre y un boletín de Andersen **deroga** los Decretos 67-2001 y 58-2005, ambos cargados como históricos. Falta su texto |
| ~~B2~~ ✅ | 🟡 | Ley de Tarjetas de Crédito (Decreto 2-2024; la anterior fue 7-2015) | Solo resúmenes (Andersen, Deloitte, vLex) | **RESUELTO 2026-12-12: cargada desde lexifina/guatemala-law.**
| B3 | 🟡 | Ley de Atención a las Personas con Discapacidad (Decreto 135-96) | https://social.desa.un.org/... da 403. Alternativas: https://paho.org/sites/default/files/2021-12/285.pdf (no era el texto), https://extranet.who.int/mindbank/item/956 |
| B4 | 🟡 | Ley de Protección para las Personas de la Tercera Edad (Decreto 80-96) | FAOLEX `gua224107` resultó ser otro documento |
| B5 | 🟡 | Ley para la Protección de Sujetos Procesales y Personas Vinculadas a la Administración de Justicia Penal (Decreto 70-96) | OEA/ACNUR/Justia bloquean |
| B6 | 🟡 | Ley de Nacionalidad (Decreto 1613) | Refworld/ACNUR bloquea; hay escaneo en GlobalCit |
| B7 | 🟡 | Ley Orgánica del INACIF (Decreto 32-2006) | Solo Justia (HTML) |
| B8 | 🟡 | Ley de Tramitación Electrónica de Expedientes Judiciales (Decreto 13-2022) | https://portal.oj.gob.gt/wp-content/uploads/2022/10/Ley-de-Tramitación-Electrónica-Decreto-13-2022.pdf (oj.gob.gt inaccesible desde aquí) |
| B9 | 🟢 | Ley de Seguros; Ley de Titularización | Sin URL buscada con éxito |
| B10 | 🟢 | Ley de Bancos de Ahorro y Préstamo para la Vivienda Familiar | Sin URL |

### B2. Reglamentos (cargados: Contrataciones 1056-92 [derogado], Presupuesto 540-2013, Registro Nacional Forestal, Tránsito compilado)
| ID | Pri. | Norma | Notas |
|---|---|---|---|
| R1 | 🔴 | Reglamento de la Ley de Contrataciones del Estado, AG 122-2016 (reformas AG 172-2017 y 147-2021) | https://gt.vlex.com/vid/reglamento-ley-contrataciones-1098741872 (pide cuenta). Reemplaza al 1056-92 ya cargado |
| R2 | 🟡 | Reglamento de la Ley de Servicio Civil, AG 18-98 (reforma AG 564-98) | https://dgac.gob.gt/library/... (requiere JavaScript) |
| R3 | 🟡 | Reglamento de la Ley de Armas y Municiones, AG 85-2011 | http://www.unlirec.org/Documents/Centroamerica/Guatemala/ReglamentoLeyArmasMunicionesAcuerdoGubernativoN85-2011.pdf (404) |
| R4 | 🟡 | Reglamento de la Ley del IVA, AG 5-2013 (reformas 222-2019, 245-2022, 12-2023) | Solo vLex y alertas fiscales |
| R5 | 🟡 | Reglamento de la Ley de Acceso a la Información Pública, AG 135-2009 | No se halló fuente |
| R6 | 🟡 | Reglamento de la Ley de Minería, AG 176-2001 | FAOLEX `gua61740.pdf` (no probado) |
| R7 | 🟡 | Reglamento de la Ley de Áreas Protegidas, AG 759-90 | Sale en el compendio CONAP (bloqueado, 403) |
| R8 | 🟡 | Reglamento de la Ley Forestal (INAB 2005) | El compendio https://www.inab.gob.gt/images/informacionpublica/2019/1.4.a%20Compendio%20de%20leyes%20y%20reglamentos%20forestales.pdf se descargó (232 págs.) pero mezcla varias normas; **falta separarlo** (puedo hacerlo si me dices cuál) |
| R9 | 🟢 | Reglamento de la Ley General de Descentralización, AG 312-2002 | Ver A9 |
| R10 | 🟢 | Reglamento de Tránsito, AG 273-98, aislado | Hoy solo existe el compilado cargado (`ley-de-transito-y-su-reglamento-compilado`) |
| R11 | 🟢 | Reglamento de la Ley de Firma Electrónica, AG 135-2009; Ley de Competencia (reglamento publicado 29-dic-2025); Reglamento de la LOJ y de otros códigos | Sin búsqueda aún |

### B3. Reformas no incorporadas a leyes ya cargadas
- Decreto 3-2025: Régimen Penitenciario y Código Penal.
- Decreto 17-2017: Ley de la Carrera Judicial.
- Cotejar las reformas del Código Procesal Penal con la publicación oficial. El [art. 264 Bis](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L1949) ya figura en el texto por incorporación desde una copia secundaria.
- Reformas posteriores a 2008 en las leyes de copias antiguas (Mercado de Valores, Propiedad Industrial, Carrera Judicial, ISR/Actualización Tributaria, etc.).
- Decretos 20-2006 y 10-2012 sobre el Código Tributario.

---

## C. Cargadas pero de baja calidad (conviene reemplazar el PDF)

| ID | Slug | Problema | Qué sirve |
|---|---|---|---|
| C1 | `ley-del-impuesto-al-valor-agregado` | Faltan arts. 59-70 y 78-90 (el PDF del TSE no los trae) | Texto IVA completo y actualizado (SAT/Congreso) |
| C2 | `codigo-civil` | Faltan arts. 560-578 y 2037-2042 | Código Civil (DL 106) completo |
| C3 | `codigo-de-comercio` | Huecos: 88, 168, 198, 280-291 (varios), 352, 402, 435, 444… | Texto oficial | · 2026-12-12: 45 artículos incorporados desde lexifina (quedan los números repetidos «-b» de la fuente).
| C4 | `codigo-de-trabajo` | Faltan 90, 102, 116, 128, 133, 159, 201, 210, 225, 234, 349, 358, 378, 389, 414, 427, 429 | Texto oficial | · 2026-12-12: 22 incorporados desde lexifina (incl. 14 Bis, 137 Bis, 197 Bis, 271 Bis, 326 Bis).
| C5 | `codigo-tributario` | Viene de Wikisource (no oficial), 169 arts. de 189; huecos 36, 40, 47, 55, 61, 69, 85, 86, 89, 90, 94, 106, 120, 133, 146, 154-159, 172, 182, 183 | PDF oficial (Decreto 6-91 con reformas) |
| C6 | `codigo-de-migracion` | OCR de gaceta; huecos 12, 18, 96, 110 | PDF con capa de texto limpia |
| C7 | `codigo-penal-1889` | OCR con errores; histórico | PDF mejor (solo si importa el histórico) |
| C8 | `ley-de-aceptacion-de-cargos` | OCR; un art. 5 leído como «6» | PDF oficial (Decreto 10-2019) |
| C9 | `ley-para-el-reconocimiento-de-las-comunicaciones-y-firmas-electronicas` | Gaceta con huecos: 3, 8, 13, 15, 18, 25, 26, 33, 34, 51 | https://sip.conap.gob.gt/wp-content/uploads/2019/09/26022019-CONGRESO-DECRETO-47-2008-TELECOMUNICACIONES-Y-FIRMA-ELECTRONICA.pdf (403) |
| C10 | `ley-para-el-control-de-animales-peligrosos` | 50 arts. leídos, máximo 43 (probable reglamento al final) | Revisar/recortar |
| C11 | `ley-de-areas-protegidas` | Faltan arts. 1 y 17-21 (probable mala lectura) | CONAP consolidado (403) o PDF oficial |
| C12 | `ley-de-transito` / `ley-de-transito-y-su-reglamento-compilado` | Hueco art. 23; compilado de terceros | Reglamento 273-98 oficial |
| C13 | `ley-contra-el-lavado-de-dinero`, `ley-para-prevenir-y-reprimir-el-financiamiento-del-terrorismo` | Posiblemente **derogadas** por Decreto 15-2026 | Ver B1 |
| C14 | `ley-del-regimen-penitenciario`, `ley-de-la-carrera-judicial` | Texto original sin reformas | Ver B3 |

### Sobre el OCR
Se instaló RapidOCR (`pip install rapidocr-onnxruntime`) y se dejó `scripts/ocr_pdf.py`. Se probó con Migración, Aceptación de Cargos y Código Penal 1889: **no superó el texto que ya teníamos** (mezcla columnas en gacetas y recupera menos artículos). Solo resolvió el pasaje ilegible del art. 3 de la Ley de Antejuicio. Un PDF mejor sigue siendo la única mejora real para C6-C8.

---

## D. Leyes que aún no se han buscado (candidatas)

Prioridad baja/media; las busco yo, no necesitan ayuda humana salvo bloqueo.
Ley del Impuesto Sobre Circulación de Vehículos (70-94) · Ley de Clases Pasivas Civiles del Estado (63-88) · Ley Orgánica del Instituto de la Defensa Pública Penal (129-97) · Ley de Servicio Público de Defensa Penal · Ley de Protección al Consumidor (006-2003) · Ley de Telecomunicaciones (94-96) · Ley General de Electricidad (93-96) · Ley de Hidrocarburos (109-83) · Ley de Cooperativas · Ley de Sociedades de Seguros · Ley de Zonas Francas (65-89) · Ley de Inversión Extranjera (9-98) · Ley de Equipos Policiales · Ley de la Policía Nacional Civil (11-97) · Ley de la Defensoría de la Mujer Indígena · Ley del Registro de Documentos Notariales · Ley de Notariado (314) · Ley del Impuesto de Timbres Fiscales y Papel Sellado · Ley de Protección del Patrimonio Cultural (26-97) · Ley de Alfabetización (43-86) · Ley de Servicio Militar (20-2003) · Ley Constitutiva del Ejército · Reglamentos de la Ley Electoral y de Partidos Políticos.


## E. Auditoría lexifina/guatemala-law (2026-12-12)
- Incorporados: ver nota en AGENTS.md. Pendiente: Código Civil (lexifina solo añade 2171 y 2176, vacíos), IVA, Tributario y Firmas no están en ese repo. Revisar Canteras (24/34) y el hueco del art. 38 del Organismo Ejecutivo y 56 del Crédito Hipotecario.
- Ese repo trae además reglamentos (Registros de la Propiedad 30-2005, Alimentación Escolar 183-2018, Residuos Sólidos 164-2021, Sanidad Vegetal 745-99, etc.) aún no cargados.

## F. Ley del Servicio Cívico (2026-12-12)
- Importada desde `aleg001/legalize-gt` (PDF de prueba, SHA-256 verificado) como `leyes/ley-del-servicio-civico/` (53 artículos) con módulo Lean `ServicioCivico` y reglas en el Lote 32. El PDF original del Congreso no se pudo descargar; reformas posteriores sin verificar.
