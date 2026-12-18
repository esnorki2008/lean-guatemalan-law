# Revisión de las 2.593 hipótesis iniciales

El [registro por artículo](datos/revision.tsv) conserva la propuesta inicial, su ubicación exacta, la decisión, su fundamento y el número de reglas que entraron al motor. Las columnas de indicios y contraste se refieren a la propuesta original, incluso cuando se sustituyó. La [revisión individual de las 1.463 fichas](REVISION_INDIVIDUAL.md) clasifica su alcance y las modificaciones necesarias.

| Decisión | Citas | Efecto en el motor documental |
|---|---:|---|
| Incorporación parcial | 525 | 1.192 reglas con premisas explícitas |
| Solo histórica | 598 | Simulación con dos claves, una por edición y otra por artículo |
| Reserva documental | 7 | Se mantiene la hipótesis separada por problemas de fuente |
| Conservar en simulación | 305 | Solo el alcance parcial indicado |
| Reformular | 797 | Corregir la propuesta antes de considerar su incorporación |
| Verificar remisión o edición | 241 | Resolver dependencia de otras disposiciones o versiones |
| Cotejar texto o cita | 120 | Aclarar el pasaje o la ubicación de la disposición |

Los 131 bloqueos previos quedan fuera de estas 2.593 hipótesis. El [inventario de simulaciones y bloqueos](datos/formalizaciones.tsv) conserva las 2.068 hipótesis que siguen fuera del motor junto a esos bloqueos.

### Resultado por tipo de propuesta inicial

El tipo inicial proviene del extractor o de la lectura manual. La nueva regla puede referirse a otro aspecto sustentado por el mismo artículo. Por ejemplo, para una disposición sancionadora puede haberse formalizado solo una garantía del procedimiento.

| Tipo inicial | Incorporación parcial | Histórica | Reserva de texto | Revisión individual fuera del motor |
|---|---:|---:|---:|---:|
| Consecuencia | 4 | 73 | 0 | 133 |
| Enumeración | 58 | 17 | 1 | 453 |
| Límite | 86 | 7 | 3 | 0 |
| Mandato | 34 | 24 | 0 | 239 |
| Lectura manual | 55 | 101 | 0 | 145 |
| Negación | 0 | 1 | 0 | 0 |
| Predicación | 277 | 134 | 3 | 493 |
| Sanción | 11 | 241 | 0 | 0 |

## Alcance de lo incorporado

La revisión toma en cuenta el texto y su contexto, conforme al [art. 10 de la Ley del Organismo Judicial](leyes/ley-del-organismo-judicial/ley-completa.md#L57), también citado por el [Organismo Judicial](https://jurisprudencia.oj.gob.gt/Expediente/frmContenido.aspx?BUSCAR1=&MARCADOR=&NOTAID=&OPCION=2&PARAMETRO=34834). Se trabaja sobre las ediciones del repositorio. Los cotejos externos que se detallan aquí son selectivos. No se ha establecido la vigencia ni la constitucionalidad de cada disposición.

- [725 reglas expresas](scripts/reglas_revisadas.tsv) para 469 citas separan supuesto, condición, modalidad y consecuencia. Los hechos negativos se declaran expresamente. Cuando se compara un plazo, el caso aporta el tiempo ya computado en la unidad indicada. Las dos ramas solo deciden si se cumple ese límite. Se excluyen consecuencias como la imposición automática de sanciones.
- [56 enumeraciones](scripts/listas_revisadas.tsv) dan lugar a 467 reglas sobre pertenencia a listas. Se verifica el orden de los incisos y se conserva el contenido de cada uno. Que una medida esté incluida en un catálogo no implica que proceda en un caso, que sea obligatoria ni que se acumulen todas.
- [Revision.lean](Guatemala/Reglas/Revision.lean) forma parte de la consulta documental. [Verificar.lean](Verificar.lean) comprueba que estas conclusiones no pasen automáticamente al encadenamiento ni a consultas por fecha. El número de citas con regla mide presencia de lógica. No mide cuántos supuestos de cada artículo están formalizados.

## Cotejos y límites de interpretación

| Artículo de la copia | Criterio aplicado |
|---|---|
| [Código de Trabajo, art. 381](leyes/codigo-de-trabajo/11-titulo-duodecimo-procedimiento-en-la-resolucion-de-los-.md#L47) y [art. 387](leyes/codigo-de-trabajo/11-titulo-duodecimo-procedimiento-en-la-resolucion-de-los-.md#L95) | La negación sobre requisitos del pliego difiere entre copias. Se excluyó esa rama del art. 381. Para el 387 se cotejó la continuación y se separaron la única repetición en 48 horas y el cierre tras el fracaso. Véase la [edición de Mintrab](https://www.mintrabajo.gob.gt/wp-content/uploads/2026/06/Codigo-de-Trabajo.pdf#page=160). |
| [Reglamento de Tránsito, arts. 111 y 112](leyes/ley-de-transito-y-su-reglamento-compilado/05-titulo-v.md#L111) | Se requiere descartar el límite específico. Hay seis clases urbanas y una sola reducción por vehículo pesado o remolque. Véase el [reglamento, p. 66](https://scp.gob.gt/wp-content/uploads/2024/03/Ley-Y-Reglamento-de-Transito.pdf#page=66). |
| [Ley de Probidad, art. 31](leyes/ley-de-probidad/ley-completa.md#L339) | Los 45 días corresponden a la emisión del reglamento. La declaración tiene su propio plazo reglamentario. Véase el [Decreto 89-2002, p. 12](https://mcd.gob.gt/wp-content/uploads/2013/07/Ley_de_probidad_y_resp_empleado_publicos.pdf#page=12). |
| [Ley de la Carrera Judicial, arts. 43 y 45](leyes/ley-de-la-carrera-judicial/ley-completa.md#L225) | El art. 45 se usa solo para máximos de 20 y 90 días. Para falta gravísima el art. 43 añade el mínimo de 21 días, modelado en el [lote 86](Guatemala/Reglas/Lote86.lean#L41). Un resultado favorable sobre el máximo no significa que se satisfaga el intervalo. Véase el [Decreto 32-2016, p. 8](https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/2016/32-2016.pdf#page=8). |
| [Ley del Régimen Penitenciario, art. 97](leyes/ley-del-regimen-penitenciario/ley-completa.md#L699) | Se modelan los cuatro plazos y su reducción a la mitad con facilidades y diagnóstico. En los dos primeros se exige descartar una ampliación aprobada. |
| [Ley General de Pesca y Acuicultura, art. 46](leyes/ley-general-de-pesca-y-acuicultura/ley-completa.md#L363) | El sujeto se cotejó en el [Decreto 80-2002, p. 11](https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/80-02.PDF#page=11) por la discrepancia entre «Estudio» y «Estado». |
| [Código de Migración, art. 190](leyes/codigo-de-migracion/ley-completa.md#L765), [196](leyes/codigo-de-migracion/ley-completa.md#L791) y [244](leyes/codigo-de-migracion/ley-completa.md#L987) | Cotejo de pasajes afectados por OCR con el [texto del Instituto Guatemalteco de Migración](https://igm.gob.gt/wp-content/uploads/2025/01/01.-CODIGO-DE-MIGRACION-44-2016.pdf). |
| [Ley Monetaria, art. 13](leyes/ley-monetaria/ley-completa.md#L79) | Se contrastó la copia con la [edición del Banco de Guatemala](https://banguat.gob.gt/sites/default/files/banguat/leyes/2025/ley_monetaria.pdf#page=6). |

## Sanciones y garantías

De las 252 propuestas iniciales clasificadas como `sancion`, 241 quedaron como históricas y 11 se sustituyeron por reglas parciales. Por ejemplo, la [Ley de Acceso a la Información Pública, art. 62](leyes/ley-de-acceso-a-la-informacion-publica/ley-completa.md#L337) exige considerar la gravedad, como recoge el [Decreto 57-2008, p. 18](https://mem.gob.gt/wp-content/uploads/2020/09/ley-de-acceso-a-la-informacion-publica-decreto-57-2008.pdf#page=18). El resultado no cuantifica sanciones ni decide responsabilidades civiles o penales. En la [Ley Orgánica del Banco de Guatemala, art. 42](leyes/ley-organica-del-banco-de-guatemala/ley-completa.md#L197), se distingue el voto en contra del miembro y la objeción del resto de asistentes, con constancia en acta según la [edición del Banco de Guatemala, p. 17](https://banguat.gob.gt/sites/default/files/banguat/leyes/2025/ley_organica_banco_de_guatemala.pdf#page=17). No se extiende la exención a la divulgación de información.

El [Código de Migración, art. 213](leyes/codigo-de-migracion/ley-completa.md#L861) ilustra una limitación concreta. La nueva regla contempla las obligaciones pecuniarias por rechazo para empresas y agencias en las calidades indicadas en la copia. La [edición del Instituto Guatemalteco de Migración, p. 74](https://igm.gob.gt/wp-content/uploads/2017/09/CODIGO-MIGRACION-DTO-44-2016.pdf#page=74) también menciona expresamente a las compañías. La regla no modela esa mención por separado ni determina multas.

## Reservas por edición

Se conserva la restricción de simulación por instrumento o por intervalo de artículos. El criterio temporal es común a cada grupo. No se ha calculado la situación de cada trámite ni se ha emitido un dictamen individual sobre cada precepto.

- Para las 472 propuestas del [Código Penal de 1889](leyes/codigo-penal-1889/index.md), se cotejaron la [identificación del Decreto 419](https://biblioteca.oj.gob.gt/digitales/41168.pdf#page=49) y el [art. 488 del Código de 1936](https://biblioteca.oj.gob.gt/digitales/44214.pdf#page=97).
- Las 37 propuestas del [Reglamento de Contrataciones de 1992](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/index.md) se reservan por la derogación del Acuerdo 1056-92 en el [art. 83 del Acuerdo 122-2016](https://conadi.gob.gt/web/wp-content/uploads/2023/12/7-REGLAMENTO-LEY-DE-CONTRATACIONES-DEL-ESTADO-122-2016.pdf#page=24).
- Las 30 propuestas de la [Ley contra el Lavado de Dinero](leyes/ley-contra-el-lavado-de-dinero/index.md) y las 23 de la [Ley contra el Financiamiento del Terrorismo](leyes/ley-para-prevenir-y-reprimir-el-financiamiento-del-terrorismo/index.md) se mantienen separadas atendiendo a los [arts. 119 y 126 del Decreto 15-2026](https://goasociados.com/normativa/decreto-15-2026.pdf#page=52) y la [información del Congreso](https://www.congreso.gob.gt/noticias_congreso/17000/2025/). Los trámites anteriores requieren estudio específico.

Otros 36 casos del corte tienen restricciones por número de artículo.

- **12 del Código Civil**, entre ellos el [art. 407](leyes/codigo-civil/01-libro-primero-de-las-personas-y-de-la-familia.md#L2749). El [art. 103 de la Ley del RENAP](https://www.renap.gob.gt/sites/default/files/contenido-pdf/decreto_90-2005_ley_del_registro_nacional_de_las_personas.pdf#page=36) incluye los arts. 369 a 437 y 441 del Decreto Ley 106.
- **16 de la Ley de Actualización Tributaria**, entre ellos el [art. 133](leyes/ley-de-actualizacion-tributaria/03-libro-iii-ley-aduanera-nacional.md#L93). El [art. 73 del Decreto 14-2013](https://comercioeinversionguate.gob.gt/media/uploads/2021/02/01/decreto-numero-14-2013-ley-nacional-de-aduanas.pdf#page=9) deroga el libro III y los arts. 119 a 149 del Decreto 10-2012.
- **8 del Código Procesal Penal**, entre ellos el [art. 530](leyes/codigo-procesal-penal/06-libro-sexto-costas-e-indemnizaciones.md#L147). El [art. 63 del Decreto 129-97](https://www.idpp.gob.gt/images/Biblioteca-virtual/Leyes_y_Reglamentos/LEY_DE_SERVICIO_PBLICO_DE_DEFENSA.pdf#page=35) identifica los arts. 527 a 537 y 540 a 544 del Decreto 51-92.

Esta revisión alcanza únicamente el conjunto inicial de 2.593 propuestas. Las [alertas de derogación sobre artículos anteriores](datos/alertas-derogacion.tsv) identifican otras 94 reglas en 81 artículos de esos intervalos, con 58 citas del Código Civil, 15 de Actualización Tributaria y 8 del Código Procesal Penal. Estaban fuera del conjunto inicial y siguen disponibles en el motor documental. La clave sugerida en ese archivo aún no se exige para esas reglas. No deben interpretarse como vigentes.

## Reservas por texto

- [Código de Comercio, art. 798](leyes/codigo-de-comercio/04-libro-iv.md#L624) — El PDF p. 86 deja incompleto el ámbito territorial y confunde leyes con leves. Hace falta otra copia de la cláusula de responsabilidad.
- [Código de Comercio, art. 854](leyes/codigo-de-comercio/04-libro-iv.md#L879) — El cuerpo incorpora el art. 855. El plazo supletorio de seis meses no pertenece al art. 854 sobre el conjunto artístico.
- [Código de Comercio, segunda aparición del art. 1](leyes/codigo-de-comercio/04-libro-iv.md#L1829) — La referencia a tasas reaparece tras disposiciones finales. Identificar el decreto de origen antes de atribuir la regla al Código de Comercio.
- [Código Procesal Civil y Mercantil, art. 499](leyes/codigo-procesal-civil-y-mercantil/04-libro-cuarto-procesos-especiales.md#L471) — El PDF p. 128 y el de Zaragoza dicen previsto. La edición de WIPO dice no previsto. La negación invierte el supuesto de supletoriedad.
- [Ley de Protección Integral de la Niñez y Adolescencia, art. 13 transitorio](leyes/ley-de-proteccion-integral-de-la-ninez-y-adolescencia/03-libro-iii-disposiciones-adjetivas.md#L895) — La frase de cómputo termina en «de esta Asimismo». Cotejar la unión de las cláusulas antes de fijar el inicio de los tres meses.
- [Compilación de Tránsito, art. 48](leyes/ley-de-transito-y-su-reglamento-compilado/04-titulo-iv.md#L61) — El encabezado reúne 48 ter y 48 quárter. Separar la excepción al chaleco de la regla sobre casco antes de evaluar el equipo.
- [Ley de la Autoridad Designada del Sistema Portuario Nacional, art. 46](leyes/ley-de-la-autoridad-designada-del-sistema-portuario-nacional/ley-completa.md#L191) — El objeto de las actuaciones de transferencia aparece como «——.» en la copia. No atribuir los sesenta días a una actuación indeterminada.

Las versiones del Código Procesal Civil y Mercantil difieren en el supuesto del art. 499. Compárense la [edición difundida por Zaragoza, p. 128](https://zaragoza.gob.gt/wp-content/uploads/2023/09/CODIGO-PROCESAL-CIVIL-Y-MERCANTIL-DECRETO-LEY-107.pdf#page=128) y la [edición de WIPO Lex](https://www.wipo.int/wipolex/es/legislation/details/2015). El motor documental no resuelve esa discrepancia.

## Revisión de las 1.463 propuestas

El [informe por instrumento y artículo](REVISION_INDIVIDUAL.md) permite abrir cada fuente local. En [revision.tsv](datos/revision.tsv) se pueden filtrar `criterio_individual` y `decision`. La columna `fundamento` contiene la observación de cada caso. Las demás columnas conservan los campos de la propuesta e indicios automáticos separados del juicio de revisión.

La revisión documental se hizo sobre las propuestas, mediante extractos abreviados de sus campos, comparación automatizada con el cuerpo completo y lectura ampliada de pasajes seleccionados. El cotejo con ediciones externas fue selectivo. No supone una lectura exhaustiva de todos los incisos, un dictamen profesional ni una certificación de vigencia. Ninguna de estas 1.463 hipótesis se activó en el motor habitual. En la API de simulación conservan su versión previa y su clave individual. Las que necesitan cambios aún pueden producir resultados incorrectos si se aceptan.

| Recomendación | Criterio aplicado |
|---|---|
| Conservar en simulación | 127 lecturas acotadas y 178 elementos de catálogo. La inclusión de un elemento no establece exclusividad, cumplimiento de requisitos ni responsabilidad. |
| Reformular | 311 necesitan precisar condiciones, 152 la modalidad, 132 el vínculo entre sujeto y efecto, 125 la separación de proposiciones y 77 el cómputo de cantidades o plazos. |
| Verificar remisión o edición | 241 requieren identificar la norma remitida, el órgano competente, el instrumento reformador o el período que rige la lectura. |
| Cotejar texto o cita | 120 requieren aclarar la transcripción, la segmentación o la numeración. En 25 se identificó un sufijo al inicio del cuerpo. |

Se registra un criterio principal por propuesta. Una condición incluida dentro del texto de un hecho u objeto sigue siendo texto para el motor. Conviene representarla como premisa independiente y ensayar su ausencia. Cuando dos incisos son paralelos, cumplir el primero no permite inferir el segundo.

### Cotejos que cambiaron la evaluación

- En la [Ley de Actualización Tributaria, art. 16](leyes/ley-de-actualizacion-tributaria/01-libro-i-impuesto-sobre-la-renta.md#L103), el extractor puso al IVA como sujeto. El supuesto exige identificar al emisor comprendido que factura por cuenta ajena. La retención de ISR es la obligación a representar. Véase la [publicación del Decreto 10-2012, p. 4](https://www.minfin.gob.gt/images/archivos/despacho/decreto10_ag134_ag133.pdf#page=4).
- En la Ley Orgánica del Banco de Guatemala, el [art. 46](leyes/ley-organica-del-banco-de-guatemala/ley-completa.md#L217) distingue emisión de títulos y otras operaciones. El [art. 51](leyes/ley-organica-del-banco-de-guatemala/ley-completa.md#L243) añade un requisito para las operaciones que implican deuda. Si solo consta autorización de Junta Monetaria, la hipótesis no debería bastar para resolver ese último caso. Véase la [edición del Banco de Guatemala, pp. 19 a 21](https://banguat.gob.gt/sites/default/files/banguat/leyes/2025/ley_organica_banco_de_guatemala.pdf#page=19).
- En la [Ley Orgánica del Organismo Legislativo, encabezado 68](leyes/ley-organica-del-organismo-legislativo/04-titulo-iv-de-la-actividad-parlamentaria.md#L13), el sufijo se desplazó al cuerpo. El [texto del Congreso, art. 68 Bis](https://www.congreso.gob.gt/assets/uploads/congreso/marco_legal/3b304-ley-organica-del-organismo-legislativo.pdf#page=27) confirma la prohibición de remitir el trámite a comisión o a consulta. La propuesta separó la negación del verbo. Se conserva el identificador del archivo para evitar confundir la fuente con otra cita.
- En la [Ley del Organismo Ejecutivo, art. 13](leyes/ley-del-organismo-ejecutivo/ley-completa.md#L97) la copia reúne contenidos de distintas secretarías. La [compilación alojada por SEGEPLAN](https://portal.segeplan.gob.gt/segeplan/wp-content/uploads/2024/01/02.Decreto-No.-114-97-Ley-del-Organismo-Ejecutivo.pdf#page=8) identifica una reforma por Decreto 18-2008. Hace falta determinar la edición antes de atribuir esa función a un órgano para una fecha concreta.

### Trazabilidad

[Las notas por cita](scripts/revision_individual.tsv) incluyen la huella de los campos evaluados. La huella independiente del [corte original](scripts/corte_revision.tsv) controla el texto normalizado del artículo. Si cambia una lectura o su copia, el generador exige volver a cotejarla. Las pruebas verifican el enlace con la hipótesis exportada por Lean y la ausencia de solapamiento con el motor documental. El procedimiento de actualización se documenta en [CONTRIBUTING.md](CONTRIBUTING.md).
