# Cómo interpretar los resultados

[Findings in English](FINDINGS.md)

## Remisiones entre artículos

[La tabla completa](datos/remisiones.tsv) registra 677 menciones singulares con un destino identificable por los patrones del [generador](scripts/generar.py). Lean verifica que el literal está en la línea del artículo de origen y clasifica sus posibles destinos.

| Resultado | Menciones | Interpretación |
|---|---:|---|
| Único sin marca | 654 | Un encabezado coincide. Queda por verificar su vigencia y sentido. |
| Sin encabezado | 13 | Revisar numeración, transcripción, edición y cuerpo legal citado. |
| Varias coincidencias | 10 | La sección o la aparición concreta requiere desambiguación. |
| Destino marcado | 0 | Ninguna coincidencia única tenía una marca reconocida de derogación o supresión. |

Las 23 alertas incluyen menciones repetidas. El resultado depende de los encabezados y de la copia utilizada. Quedan fuera, entre otras, las listas de artículos, remisiones implícitas y citas separadas por un salto de línea. Las alusiones a «esta ley» se asocian a la entrada donde aparecen y pueden pertenecer a otra norma reproducida en ella. Las notas editoriales también pueden contener citas.

En la ampliación se resolvió una alerta documental. La remisión del [Código de Trabajo, art. 148](leyes/codigo-de-trabajo/03-titulo-cuarto-trabajo-sujeto-a-regimenes-especiales.md#L57) ya encuentra el [art. 201 del mismo código](leyes/codigo-de-trabajo/04-titulo-quinto.md#L42). La copia incorporada conserva la advertencia sobre su procedencia secundaria.

### Casos para revisar

- El [Código de Trabajo, art. 151](leyes/codigo-de-trabajo/03-titulo-cuarto-trabajo-sujeto-a-regimenes-especiales.md#L69) contiene el número 7768 en una remisión. Podría haberse unido una llamada a nota al número del artículo. Se conserva el literal.
- La [Ley contra la Corrupción, art. 24](leyes/ley-contra-la-corrupcion/ley-completa.md#L181) modifica el 442 Bis del Código Penal. El [índice de la copia penal](leyes/codigo-penal/index.md) carece de ese encabezado. Hay que revisar la edición y la incorporación de la reforma.
- En el [Reglamento de Tránsito, bloque numerado 48](leyes/ley-de-transito-y-su-reglamento-compilado/04-titulo-iv.md#L61), el sufijo «ter» quedó en el cuerpo. La búsqueda literal permite localizarlo aunque falte el encabezado compuesto.
- El [Decreto 10-2019, art. 2](leyes/ley-de-aceptacion-de-cargos/ley-completa.md#L13), menciona el [Código Penal, art. 76](leyes/codigo-penal/01-libro-primero-parte-general.md#L687). Ese destino existe. El [Código Procesal Penal, art. 76](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L633), regula una cuestión diferente. Que una cita se resuelva estructuralmente deja abierta su pertinencia jurídica.

## Teoremas y supuestos

El [modelo de umbrales](Guatemala/Umbrales.lean) estudia tres comparaciones bajo lecturas concretas de los textos locales.

1. El [Código Penal, art. 55](leyes/codigo-penal/01-libro-primero-parte-general.md#L517), y el [Código Procesal Penal, art. 499](leyes/codigo-procesal-penal/05-libro-quinto-ejecucion.md#L67), usan escalas distintas. Para cantidades enteras de quetzales por día, coinciden en admitir de 5 a 25 inclusive. De 1 a 4 y de 26 a 100 solo una escala admite el valor. Las pruebas no determinan la procedencia de la conversión ni la norma aplicable.
2. En la [Ley en Materia de Antejuicio, art. 17 k y m](leyes/ley-en-materia-de-antejuicio/ley-completa.md#L211), la lectura modelada usa dos tercios de todos los integrantes en cada sentido. Con 160 integrantes, 106 votos contra 54 dejan el expediente a disposición del Pleno. Con 107 frente a 53 se alcanza la mayoría. Se prueba que ambos sentidos no pueden superar simultáneamente el umbral en una votación válida.

3. La [Constitución, art. 102 g)](leyes/constitucion-politica/02-titulo-ii-derechos-humanos.md#L579) indica 44 horas semanales de trabajo efectivo diurno. El primer párrafo del [Código de Trabajo, art. 116](leyes/codigo-de-trabajo/02-titulo-tercero-salario-jornadas-y-descansos.md#L145) indica 48. Para horas enteras, Lean demuestra que las dos comparaciones difieren entre 45 y 48 inclusive. El modelo aísla los dos topes. El mismo artículo 116 también menciona una jornada normal de 45 horas, una equivalencia salarial de 48 y excepciones. La prueba por sí sola no determina la jornada aplicable.

## Pruebas de las nuevas reglas

Las [reglas de la ampliación](Guatemala/Reglas/Ampliacion.lean) separan las cuatro exclusiones del [Código Procesal Penal, art. 264 Bis](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L1949) y el requisito de garantía para transporte comercial. Un dato ausente queda sin determinar. Se modela la posibilidad del beneficio, sin resolver el trámite ni la duración.

En la [Ley de Tarjetas de Crédito, arts. 5 y 6](leyes/ley-de-tarjetas-de-credito/ley-completa.md#L23), las pruebas distinguen la comunicación del cambio de límite, el plazo ordinario con sus excepciones y la comprobación de capacidad de pago. La regla del plazo ordinario exige descartar expresamente las dos excepciones modeladas.

[Audit.lean](Audit.lean) lista los axiomas usados. [Verificar.lean](Verificar.lean) ejecuta controles de reconstrucción, procedencia, citas, escalas y lecturas alternativas. La prueba de mutaciones usa ejemplos sintéticos con eliminación, marca y duplicación de destinos. Las pruebas matemáticas están condicionadas a las definiciones escritas en Lean. La traducción del lenguaje jurídico conserva decisiones humanas revisables.
