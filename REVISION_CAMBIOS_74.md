# Cambios en los Markdown de legislación guatemalteca

> **Informe de una etapa anterior.** Las observaciones corresponden al corte indicado. Los enlaces locales remiten a la colección ampliada. Consulta el [resumen de la edición de 90 entradas](PUBLICACION.md) para conocer la cobertura actual.

**12 de diciembre de 2026 · Del corte de 70 al de 74 entradas.** La novedad que más afecta a una decisión cotidiana es el plazo para impugnar una multa de tránsito. El reglamento transcrito y la reforma legal de 2024 emplean plazos y puntos de partida distintos. También se corrigió una transcripción de Antejuicio y se incorporaron tres reglamentos que requieren controles de versión y de lectura.

## Alcance de la comparación

Leí por programa los 273 Markdown existentes antes de crear este informe. Son 193 archivos de texto normativo, 74 índices individuales, el [índice global](leyes/INDEX.md) y cinco documentos de la raíz. Revisé en detalle las novedades, los pasajes afectados y su relación con el [análisis de las 70 entradas anteriores](ANALISIS_NUEVAS_LEYES.md). Los 193 textos aparecen en los dos niveles de índices. Los 12,066 encabezados de artículo incluyen numeraciones repetidas, versiones históricas y artículos con sufijos. Es un recuento documental.

| Incorporación | Archivos de texto | Encabezados de artículo | Qué cambia |
|---|---:|---:|---|
| [Tránsito y su reglamento](leyes/ley-de-transito-y-su-reglamento-compilado/index.md) | 7 | 197 | Aparece otra copia de la ley, además del reglamento. Hay dos artículos 31 distintos. |
| [Reglamento de Contrataciones de 1992](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/index.md) | 1 | 78 | Aporta una versión histórica. La derogación está documentada. |
| [Reglamento de Presupuesto](leyes/reglamento-de-la-ley-organica-del-presupuesto/index.md) | 1 | 92 | Precisa los informes de cooperación. Hay artículos fuera de orden. |
| [Reglamento del Registro Nacional Forestal](leyes/reglamento-del-registro-nacional-forestal/index.md) | 1 | 32 | Añade reglas registrales de 2015. El INAB publicó textos posteriores. |
| **Total incorporado** | **10** | **399** | **Se suman cuatro índices individuales.** |

El [inventario de los 268 Markdown de leyes](INVENTARIO_LEYES_2026-12-12.csv) registra las rutas, el tamaño y una huella SHA-256 por archivo. El repositorio carece de historial Git y el corte anterior no tenía estas huellas. La comparación se apoya en las referencias anteriores, las fechas de modificación y las notas editoriales. No permite garantizar que cada palabra de las otras 70 entradas se haya conservado. No se usaron los PDF locales, ni se modificaron las transcripciones, los índices o Lean 4.

## 1. Tránsito | Dos plazos que conviene separar

| Fuente | Actuación | Desde cuándo |
|---|---|---|
| [Reglamento de Tránsito, art. 186, copia local](leyes/ley-de-transito-y-su-reglamento-compilado/06-titulo-vi.md#L67) y [edición del Departamento de Tránsito](https://transito.gob.gt/wp-content/uploads/2015/06/Ley-y-Reglamento-Transito.pdf#page=92) | Manifestar por escrito el desacuerdo y ofrecer prueba en hasta cinco días. | Desde la infracción. |
| [Ley de Tránsito, art. 31, copia anterior](leyes/ley-de-transito/ley-completa.md#L193), reformada por el [Decreto 33-2024, art. 3, publicación oficial](https://provial.gob.gt/public/static/pdf/decreto33-2024.pdf#page=2) | El recurso previsto en la reforma tiene un plazo máximo de quince días. La autoridad debe notificar directamente al conductor o propietario antes del cobro. | Desde la notificación. |
| [Reglamento de Tránsito, art. 189](leyes/ley-de-transito-y-su-reglamento-compilado/06-titulo-vi.md#L79) | La copia contempla cinco días hábiles para un descuento de pago. | Desde la imposición de la multa. |

**Caso que muestra el riesgo.** Si la primera notificación válida llega diez días después de la infracción, un sistema que solo cuente cinco días desde el hecho marcaría vencida la oportunidad de reclamar antes de comunicar la multa. Esa conclusión no se sostiene para el recurso del art. 31 reformado. Debe distinguirse la gestión inicial del art. 186 del recurso legal y comprobar qué actuación se pretende. El descuento es una tercera cuestión. La comparación no establece la derogación íntegra del art. 186.

**Qué corregir en una consulta o cálculo.** Identificar la actuación, registrar por separado la infracción, la imposición y la notificación, y conservar constancia del medio utilizado. Si falta la fecha de notificación válida, dejar pendiente el cómputo del recurso del art. 31.

**Problema de lectura.** En el compilado, [la Ley de Tránsito, arts. 1 a 50](leyes/ley-de-transito-y-su-reglamento-compilado/00-preambulo.md#L15), está dentro de un archivo catalogado como preámbulo. Su [art. 31 sobre sanciones](leyes/ley-de-transito-y-su-reglamento-compilado/00-preambulo.md#L25) y el [art. 31 del Reglamento sobre permisos de aprendizaje](leyes/ley-de-transito-y-su-reglamento-compilado/03-titulo-iii.md#L63) requieren identificadores diferentes. La copia separada conserva el [pasaje de vía pública sin número](leyes/ley-de-transito/ley-completa.md#L151) y el [compilado lo identifica como art. 23](leyes/ley-de-transito-y-su-reglamento-compilado/00-preambulo.md#L25). Es una referencia para revisar la transcripción.

## 2. Contrataciones | El reglamento incorporado es histórico

La [Ley de Contrataciones del Estado, art. 81, copia local](leyes/ley-de-contrataciones-del-estado/ley-completa.md#L677), y el [Reglamento de 1992, art. 55](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L557), relacionan el fraccionamiento con eludir la cotización o licitación. El [Acuerdo Gubernativo 122-2016, art. 83](https://www.rgae.gob.gt/wp-content/uploads/2024/06/LEY-DE-CONTRATACIONES-DEL-ESTADO-Y-SU-REGLAMENTO.pdf#page=56), derogó expresamente el Acuerdo 1056-92. Esto confirma la advertencia de su índice con una fuente institucional.

Para evaluar compras repetidas, el [art. 81 reformado de la Ley](https://www.rgae.gob.gt/wp-content/uploads/2024/06/LEY-DE-CONTRATACIONES-DEL-ESTADO-Y-SU-REGLAMENTO.pdf#page=24) y el [art. 61 del reglamento posterior](https://www.rgae.gob.gt/wp-content/uploads/2024/02/Acuerdo-Gubernativo-Numero-122-2016-Reglamento-de-la-Ley-de-Contrataciones-del-Estado.pdf#page=22) hacen relevantes la unidad ejecutora, el objeto, la modalidad, el período y el monto acumulado. Un grupo de facturas repetidas justifica revisión. Para concluir que hubo fraccionamiento hay que contrastar esos datos con los supuestos y excepciones aplicables.

## 3. Presupuesto | Informes y artículos desordenados

La [Ley Orgánica del Presupuesto, art. 53 Bis](leyes/ley-organica-del-presupuesto/ley-completa.md#L315), distingue entre préstamos y donaciones en los casos de cooperación externa que regula. El [Reglamento, art. 55](leyes/reglamento-de-la-ley-organica-del-presupuesto/ley-completa.md#L255), desarrolla el formato para fondos no reembolsables. La regla bimestral de este artículo no debe aplicarse a todos los proyectos.

| Recurso | Periodicidad prevista en el art. 53 Bis |
|---|---|
| Préstamos | Mensual, durante los primeros diez días hábiles de cada mes. |
| Donaciones | Bimestral, durante los primeros diez días hábiles posteriores al bimestre. Se envía también copia a Relaciones Exteriores. |

El Ministerio de Finanzas reproduce [el art. 53 Bis](https://prestamosexternos.minfin.gob.gt/wp-content/uploads/2025/02/Ley-Organica-del-Presupuesto-y-su-Reglamento.pdf#page=22) y [el art. 55 reglamentario](https://prestamosexternos.minfin.gob.gt/wp-content/uploads/2025/02/Ley-Organica-del-Presupuesto-y-su-Reglamento.pdf#page=50).

**Hay que reconstruir el orden antes de hacer inferencias.** El [art. 93](leyes/reglamento-de-la-ley-organica-del-presupuesto/ley-completa.md#L417) termina a media frase. Su continuación y los arts. 94 y 95 aparecen [dentro del bloque del art. 89](leyes/reglamento-de-la-ley-organica-del-presupuesto/ley-completa.md#L401). El art. 96 aparece [bajo el art. 88](leyes/reglamento-de-la-ley-organica-del-presupuesto/ley-completa.md#L397). La [edición de Finanzas, arts. 93 a 96](https://www.minfin.gob.gt/images/downloads/leyes_presupuesto/leyes_reglamentos/decreto101-97.pdf#page=58), muestra el orden y permite distinguir la constancia de un trámite de posesión del resultado final del trámite. Leer solo el bloque 93 omitiría esa salvedad.

## 4. Registro Nacional Forestal | La fecha del expediente importa

La [Ley Forestal, art. 88](leyes/ley-forestal/ley-completa.md#L425), crea el registro. En el texto local de 2015, el [art. 20 del reglamento registral](leyes/reglamento-del-registro-nacional-forestal/ley-completa.md#L109) establece un máximo general de cinco años para mantener la condición activa y recoge una excepción. El [art. 22](leyes/reglamento-del-registro-nacional-forestal/ley-completa.md#L119) incluye el vencimiento entre los motivos de inactividad.

El [INAB identifica las resoluciones de 2023 y 2026](https://sgc.inab.gob.gt/consultas/index.php/component/content/article/96-nivel-m/100-registro-nacional-forestal). La [Resolución JD.03.16.2026, arts. 19 y 31 a 33](https://sgc.inab.gob.gt/consultas/images/misionales/m3-rnf/normativa/Reglamento_RNF_JD.03.16.2026.pdf), prevé cinco años prorrogables como regla general y excepciones como un año para árboles semilleros temporales. Remite los expedientes ya en trámite al régimen de 2023 y condiciona su entrada en vigor al transcurso de tres meses calendario desde la publicación. No fijé una fecha de entrada en vigor sin comprobar la publicación en el diario oficial. Para decidir sobre una inscripción concreta hay que identificar categoría, fecha de inicio y norma aplicable.

## 5. Antejuicio | Corrección de lectura

La [nota de la transcripción](leyes/ley-en-materia-de-antejuicio/ley-completa.md#L5) explica que se verificó el pasaje antes ilegible del [Decreto 85-2002, art. 3](leyes/ley-en-materia-de-antejuicio/ley-completa.md#L41). Ahora la frase continúa sin la marca de omisión y coincide en ese punto con la [publicación del Congreso](https://www.congreso.gob.gt/assets/uploads/info_legislativo/decretos/85-02.PDF#page=1). La corrección aclara la definición. Se mantiene la pregunta del informe anterior sobre cuándo se vuelve a votar si ninguna postura reúne dos tercios, porque el [art. 17, literales k) y m)](leyes/ley-en-materia-de-antejuicio/ley-completa.md#L211) no establece ahí un plazo para repetir la votación.

## 6. Artículos recuperables en las cuatro incorporaciones

Los cuatro índices nuevos señalan en conjunto siete números no reconocidos. Para los siete encontré texto o una marca probable dentro del Markdown. Identificar el pasaje no garantiza que esté completo ni vigente.

| Documento | Ubicación que conviene revisar |
|---|---|
| Reglamento de Tránsito | [Art. 83 dentro del 82](leyes/ley-de-transito-y-su-reglamento-compilado/04-titulo-iv.md#L231). |
| Reglamento de Contrataciones de 1992 | [Art. 25](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L317), [59](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L601), [60](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L609) y [62](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L619) sin encabezado propio. También aparece el [54 Bis](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L545), fuera de la lista de siete. |
| Reglamento de Presupuesto | [Art. 84 dentro del 83](leyes/reglamento-de-la-ley-organica-del-presupuesto/ley-completa.md#L377), con el rótulo «ARTICULÓ». |
| Reglamento del Registro Nacional Forestal | [Posible art. 10 dentro del 9](leyes/reglamento-del-registro-nacional-forestal/ley-completa.md#L53). El rótulo se lee «1 O» y trata del sistema electrónico. |

**Prioridad para el repositorio.** Separar ley y reglamento en Tránsito, reconstruir el orden de Presupuesto y marcar la versión aplicable antes de incorporar estas reglas a Lean 4. Mientras tanto, una búsqueda por número debe incluir el instrumento, su edición y la ubicación del pasaje.
