# Legislación de Guatemala en Lean 4

[English overview](README.md)

## Qué se puede consultar

El proyecto permite partir de un artículo, localizar la transcripción utilizada y comprobar qué sucede al cambiar un hecho o una interpretación. La colección reúne **90 instrumentos** en **209 archivos de texto normativo**. Incluye leyes, reglamentos, compilaciones y versiones históricas. El [índice general](leyes/INDEX.md) identifica cada copia.

**Un ejemplo con fondos públicos.** Cuatro facturas del mismo día en Morales, Izabal, sumaron Q190,920.31. Cada una quedó por debajo del límite de Q90,000 que cita la Contraloría para ese ejercicio. En el [caso de Morales de 2012](AUDITORIA.md#cuatro-facturas-de-morales-izabal) se puede comprobar por qué el filtro genera una alerta al suponer una necesidad común y por qué se pierde cuando el vínculo se desconoce. El ejemplo incluye la fuente, los importes y las [pruebas en Lean](Guatemala/CasosDocumentados/Morales.lean). Una alerta orienta la revisión del expediente.

## Alcance de la formalización

Cada encabezado tiene una cita propia, incluso cuando se repite un número. Las tres categorías siguientes son excluyentes.

| Situación de la cita | Cantidad | Qué permite hacer |
|---|---:|---|
| Con al menos una regla en el motor documental | 10,814 | Consultar 14,268 reglas de alcance parcial |
| Con una hipótesis separada | 2,068 | Simular 2,079 ramas bajo supuestos explícitos |
| Con un bloqueo documentado | 131 | Localizar el obstáculo antes de formalizar |
| **Total de encabezados** | **13,013** | [Consultar su ubicación y estado](datos/articulos.tsv) |

El **83.10 %** mide los encabezados con alguna regla. Un artículo puede contener otros supuestos, excepciones o incisos pendientes. Los [5,487 controles candidatos](datos/controles.tsv) se cuentan por separado y pueden coincidir con artículos que ya tienen regla.

### Qué pasó con los 2,724 artículos del corte inicial

De las 2,593 propuestas y los 131 bloqueos iniciales, **525 artículos recibieron 1,192 reglas** que ya se incluyen en las cifras del motor. Quedan [2,199 citas fuera del motor](COBERTURA_PENDIENTE.md). Las 2,068 hipótesis se distribuyen entre 598 lecturas históricas, siete reservas documentales y [1,463 propuestas revisadas individualmente](REVISION_INDIVIDUAL.md).

| Recomendación de la revisión individual | Propuestas |
|---|---:|
| Mantener en simulación | 305 |
| Reformular | 797 |
| Verificar una remisión o edición | 241 |
| Cotejar el texto o la cita | 120 |

El [informe de revisión](REVISION.md) explica los criterios y el [registro de decisiones](datos/revision.tsv) conserva la lectura inicial y el fundamento por cita. Estas decisiones documentan el análisis del proyecto. Lean verifica las propiedades expresadas en el modelo. Para aplicar una disposición a un caso real se necesita contrastar el texto oficial, sus reformas, la jurisprudencia y los hechos del caso.

## Guía de materiales

| Para | Consultar |
|---|---|
| Comparar instrumentos | [Cobertura](COBERTURA.md) y [tabla por instrumento](datos/cobertura.tsv) |
| Rastrear un artículo sin regla | [Fichas de formalización](datos/formalizaciones.tsv) y [alertas de transcripción](datos/alertas-texto.tsv) |
| Examinar remisiones entre artículos | [Resultados y límites](HALLAZGOS.md) y [677 menciones](datos/remisiones.tsv) |
| Explorar ocho preguntas de auditoría | [Fichas con supuestos, fuentes y propuestas](datos/hallazgos.tsv) |
| Distinguir edición y vigencia | [Nueve controles temporales](datos/vigencia.tsv) y [alertas de derogación](datos/alertas-derogacion.tsv) |
| Formular consultas | [Guía del motor](MOTOR.md) y [vocabulario](datos/vocabulario.tsv) |
| Reproducir las verificaciones | [Instrucciones de ejecución](README.es.md#ejecución) y [guía de contribución](CONTRIBUTING.md) |

Las tablas TSV usan UTF-8 y tabuladores. Para cruzar las tablas de artículos, formalizaciones y revisión, usa la columna `origen`, que combina archivo y línea. El número del artículo por sí solo puede repetirse.

## Antecedentes documentales

La [revisión penal](REVISION_PENAL.md), el [análisis de la colección de 70 entradas](ANALISIS_NUEVAS_LEYES.md) y la [comparación al pasar a 74](REVISION_CAMBIOS_74.md) conservan las observaciones de cada etapa. El [inventario del 12 de diciembre de 2026](INVENTARIO_LEYES_2026-12-12.csv) registra las huellas de la etapa de 74 entradas. Las cifras y huellas de esos informes corresponden a sus respectivas copias. Para el conjunto de 90 entradas usa la [tabla de cobertura](datos/cobertura.tsv).
