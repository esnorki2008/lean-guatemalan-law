# Cómo aportar una corrección o una regla

1. Identifica la ley, el decreto y su edición. Enlaza la fuente pública y el archivo y línea de la transcripción. Separa los errores de lectura de las reformas y de las interpretaciones alternativas.
2. Para incorporar una edición nueva, conserva la anterior si es útil como referencia histórica. Actualiza [el índice general](leyes/INDEX.md) y el índice individual. Asigna a la carpeta un nombre estable en `LEYES` dentro de [scripts/generar.py](scripts/generar.py).
3. Ejecuta `python scripts/generar.py`. Los módulos de texto, los identificadores de instrumentos, el catálogo y las remisiones se regeneran desde Markdown. Los archivos de [reglas](Guatemala/Reglas) se editan a mano.
4. Para una regla, documenta qué condición y consecuencia se extraen y qué excepciones quedan abiertas. Usa una hipótesis explícita para las lecturas controvertidas o históricas. Añade una prueba favorable, un límite y un caso con información insuficiente. Conserva las conclusiones opuestas junto a sus respectivas fuentes.
5. Actualiza los recuentos esperados de [Verificar.lean](Verificar.lean) solo cuando la diferencia esté explicada por los cambios de fuentes. Después de compilar, regenera las tablas con `lake env lean --run Audit.lean --exportar` y revisa las diferencias.

## Comprobación desde una copia limpia

```sh
python scripts/generar.py --check
lake build
lake env lean --run Verificar.lean
lake env lean --run Audit.lean
lake env lean --run Ejemplos.lean
```

Estas pruebas usan solo las transcripciones Markdown. Conserva las referencias al PDF o TXT de origen y las notas sobre artículos incorporados desde otras fuentes. Evita incluir archivos privados, credenciales o expedientes personales.
