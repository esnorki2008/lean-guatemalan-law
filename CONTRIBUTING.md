# Cómo aportar una corrección o una regla

1. Identifica la ley, el decreto y su edición. Enlaza la fuente pública y el archivo y línea de la transcripción. Separa los errores de lectura de las reformas y de las interpretaciones alternativas.
2. Para incorporar una edición nueva, conserva la anterior si es útil como referencia histórica. Actualiza [el índice general](leyes/INDEX.md) y el índice individual. Asigna a la carpeta un nombre estable en `LEYES` dentro de [scripts/generar.py](scripts/generar.py).
3. Ejecuta `python scripts/generar.py`. Los módulos de texto, los identificadores de instrumentos, el catálogo, las remisiones y los [controles candidatos](COBERTURA.md) se regeneran desde Markdown. Los archivos de [reglas](Guatemala/Reglas) se editan a mano.
4. Para una regla, documenta qué condición y consecuencia se extraen y qué excepciones quedan abiertas. Usa una hipótesis explícita para las lecturas controvertidas o históricas. Añade una prueba favorable, un límite y un caso con información insuficiente. Conserva las conclusiones opuestas junto a sus respectivas fuentes.
5. Actualiza los recuentos esperados de [Verificar.lean](Verificar.lean) solo cuando la diferencia esté explicada por los cambios de fuentes. Después de compilar, comprueba el vocabulario antes de regenerar las tablas con `lake env lean --run Audit.lean --exportar` y revisa las diferencias.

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
lake build
lake env lean --run Verificar.lean
lake env lean --run Audit.lean
lake env lean --run Ejemplos.lean
```

Estas pruebas usan solo las transcripciones Markdown. Conserva las referencias al PDF o TXT de origen y las notas sobre artículos incorporados desde otras fuentes. Evita incluir archivos privados, credenciales o expedientes personales.
