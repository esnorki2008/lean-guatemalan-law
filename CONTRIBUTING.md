# Cómo aportar una corrección o una regla

1. Identifica la ley, el decreto y su edición. Enlaza la fuente pública y el archivo y línea de la transcripción. Separa los errores de lectura de las reformas y de las interpretaciones alternativas.
2. Para incorporar una edición nueva, conserva la anterior si es útil como referencia histórica. Actualiza [el índice general](leyes/INDEX.md) y el índice individual. Asigna a la carpeta un nombre estable en `LEYES` dentro de [scripts/generar.py](scripts/generar.py).
3. Ejecuta `python scripts/generar.py`. Los módulos de texto, los identificadores de instrumentos, el catálogo, las remisiones y los [controles candidatos](COBERTURA.md) se regeneran desde Markdown. Los archivos de [reglas](Guatemala/Reglas) se editan a mano, salvo `Revision.lean`, generado desde las tablas de revisión.
4. Para una regla, documenta qué condición y consecuencia se extraen y qué excepciones quedan abiertas. Usa una hipótesis explícita para las lecturas controvertidas o históricas. Añade una prueba favorable, un límite y un caso con información insuficiente. Conserva las conclusiones opuestas junto a sus respectivas fuentes.
5. Actualiza los recuentos esperados de [Verificar.lean](Verificar.lean) solo cuando la diferencia esté explicada por los cambios de fuentes. Después de compilar, comprueba el vocabulario antes de regenerar las tablas con `lake env lean --run Audit.lean --exportar` y revisa las diferencias.

## Mantener las formalizaciones complementarias

1. Localiza la fila en [formalizaciones.tsv](datos/formalizaciones.tsv). El generador toma las ubicaciones con `reglas = 0` de [articulos.tsv](datos/articulos.tsv), y reconstruye las 2,593 propuestas del [corte inicial](scripts/corte_revision.tsv), incluidas las que ya tienen regla. El generador actualiza también el [índice de pendientes](COBERTURA_PENDIENTE.md) y las [alertas de derogación fuera del corte](datos/alertas-derogacion.tsv). El corte conserva la huella SHA-256 del cuerpo con espacios normalizados. Si cambia el cuerpo, repite el cotejo antes de cambiar la huella. El orden y los sufijos de cada cita provienen de la transcripción.
2. Para corregir una lectura, usa la cita exacta en [lecturas.tsv](scripts/lecturas.tsv). Separa las siete columnas con tabuladores, sin comillas de escape. Explicita condición y excepción cuando proceda. Registra la página si recuperas un fragmento del PDF. Los límites con unidad, las marcas y los bloqueos se definen en [formalizar.py](scripts/formalizar.py).
3. Ejecuta `python scripts/generar.py`, `lake build` y `lake env lean --run Audit.lean --exportar`. Revisa las diferencias, ejecuta los controles de Python y las pruebas de Lean. Los módulos de datos generados y las tablas exportadas se actualizan mediante esas herramientas.
4. Conserva la propuesta inicial. Documenta cada nueva decisión en [reglas_revisadas.tsv](scripts/reglas_revisadas.tsv) o, para una enumeración íntegra ya cotejada, en [listas_revisadas.tsv](scripts/listas_revisadas.tsv). Separa premisas con `;`, usa `!hecho` para una ausencia expresa y cotas inclusivas como `horas<=48`, `horas>=49` o `dias=1..20`. La conclusión de una lista solo afirma pertenencia.
5. Regenera y compila, revisa el vocabulario como se indica abajo y vuelve a generar y compilar antes de exportar. Comprueba el retiro de la ficha, las cantidades esperadas y los módulos de datos que dejen de importarse. Ejecuta `python scripts/generar.py --check`, `python scripts/probar_cobertura.py`, `lake env lean --run Verificar.lean` y `lake env lean --run Audit.lean`. Revisa [las decisiones y sus límites](REVISION.md) y los cambios de [revision.tsv](datos/revision.tsv).

## Revisar una hipótesis ya evaluada

Consulta la cita en [revision_individual.tsv](scripts/revision_individual.tsv). La columna `criterio` determina la recomendación y `alcance` identifica el motivo. El generador comprueba la huella de los campos de la lectura en el orden definido en `campos_lectura` de [revision.py](scripts/revision.py), con tabuladores y UTF-8. Si cambia un campo, vuelve a cotejar la propuesta y registra la nueva nota y huella. Si se incorpora al motor, retira esa nota del listado de simulación y documenta su sustitución en las reglas revisadas. Regenera el informe, las tablas y los recuentos de prueba. No edites a mano [REVISION_INDIVIDUAL.md](REVISION_INDIVIDUAL.md).

## Revisar el vocabulario y la propagación

El diccionario queda fuera de la exportación automática para que una errata nueva aparezca en la revisión. Con el proyecto compilado, genera una propuesta independiente.

```sh
lake env lean --run scripts/ProponerVocabulario.lean
git diff --no-index -- datos/vocabulario.tsv .lake/vocabulario.propuesto.tsv
```

Un código 1 de ese comando de Git indica diferencias. Revisa primero si la noción existe, si se escribió mal o si basta con un alias de entrada. Incorpora a `datos/vocabulario.tsv` únicamente cambios deliberados. Ejecuta `python scripts/generar.py` y `lake build` para actualizar la huella de [Diccionario.lean](Guatemala/Motor/Diccionario.lean) y recompilar sus dependencias. La auditoría compara la tabla en disco, la incorporada al ejecutable y la extraída de las reglas.

Si una conclusión puede usarse como premisa, documenta por qué conserva el mismo sujeto, hecho y tiempo. Añade su nombre a `Motor.enlaces` y prueba también una premisa ausente y otra contradictoria. Consulta [las convenciones del motor](MOTOR.md).

## Incorporar vigencia y hallazgos

1. Registra la fuente pública, el órgano, el fragmento literal local, la fecha de publicación y el efecto temporal en [Reformas](Guatemala/Reformas) o [Jurisprudencia](Guatemala/Jurisprudencia). Distingue la fecha del fallo de la fecha efectiva. Conserva el Markdown de origen.
2. Añade el evento a `Vigencia.registro`. Los intervalos admiten la fecha inicial y excluyen la final. Un evento que solapa otro exige resolver el alcance antes de habilitar reglas. Coteja la lectura individual en `revisarRegla` y prueba ambos lados del límite temporal.
3. Vincula una ficha y su prueba en [Auditoría](Guatemala/Auditoria). Identifica las hipótesis, los antecedentes ausentes, el impacto y una propuesta debatible. Usa casos sintéticos cuando se analicen actuaciones personales. No incluyas expedientes privados ni detalles identificativos.

## Comprobación desde una copia limpia

```sh
python scripts/generar.py --check
python scripts/probar_controles.py
python scripts/probar_cobertura.py
lake build
lake env lean --run Verificar.lean
lake env lean --run Audit.lean
lake env lean --run Ejemplos.lean
```

Estas pruebas usan solo las transcripciones Markdown. Conserva las referencias al PDF o TXT de origen y las notas sobre artículos incorporados desde otras fuentes. Evita incluir archivos privados, credenciales o expedientes personales.
