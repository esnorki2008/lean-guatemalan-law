# Legislación de Guatemala en Lean 4

El proyecto convierte las [90 entradas de legislación guatemalteca](leyes/INDEX.md) en datos de Lean 4. Permite rastrear citas, contrastar interpretaciones y probar propiedades de las reglas seleccionadas. Incluye leyes, reglamentos, compilaciones y textos históricos.

**Cobertura documental completa para estas copias. Formalización jurídica parcial.** Se reconstruyen los 209 archivos Markdown de texto normativo. Cada uno de los 13,013 encabezados tiene una cita distinta. Hay 9,832 reglas explícitas ejecutables vinculadas a 7,995 artículos (61.44 %), con al menos una regla por entrada. Una regla puede representar solo una condición, un inciso o una lectura posible. Además, hay 5,487 controles candidatos en 3,922 artículos. Su extracción automática requiere revisión. Se simulan por separado y quedan fuera del motor de reglas.

[Cobertura lógica y ejemplos](COBERTURA.md) · [Controles candidatos](datos/controles.tsv) · [Auditoría y propuesta de reforma](AUDITORIA.md) · [Fichas](datos/hallazgos.tsv) · [Vigencia](datos/vigencia.tsv) · [Motor de consultas](MOTOR.md) · [Transcripción](datos/alertas-texto.tsv) · [Cobertura por instrumento](datos/cobertura.tsv) · [Remisiones extraídas](datos/remisiones.tsv) · [Resultados y límites](HALLAZGOS.md) · [Cómo contribuir](CONTRIBUTING.md)

| Texto | Artículos | Con reglas | Reglas |
|---|---:|---:|---:|
| [Constitución Política](Guatemala/Reglas/Constitucion.lean) | 308 | 307 | 370 |
| [Ley Electoral y de Partidos Políticos](Guatemala/Reglas/Electoral.lean) | 277 | 270 | 319 |
| [Ley de Amparo, Exhibición Personal y de Constitucionalidad](Guatemala/Reglas/Amparo.lean) | 195 | 195 | 230 |
| [Ley de Emisión del Pensamiento](Guatemala/Reglas/Pensamiento.lean) | 82 | 82 | 96 |
| [Ley de Orden Público](Guatemala/Reglas/Orden.lean) | 45 | 33 | 51 |
| [69 textos del segundo lote](Guatemala/Reglas/Adicionales.lean) | 11280 | 435 | 600 |
| [15 leyes de la última ampliación](Guatemala/Reglas/Ampliacion.lean) | 773 | 17 | 24 |
| [Lotes 1–153](Guatemala/Reglas/Lotes.lean) (Tránsito, Penal, Procesal Civil, Comercio, Trabajo, Narcoactividad, Servicio Cívico, Código Civil y otros; cifras aproximadas) | — | ≈6,657 | 8,142 |
| **Total** | **13013** | **7995** | **9832** |

El desglose agrupa las reglas por su instrumento de origen. [Ampliacion.lean](Guatemala/Reglas/Ampliacion.lean) también incorpora reglas sobre la Constitución y cuatro códigos. La columna de artículos cuenta encabezados presentes en las copias. [Codigos.lean](Guatemala/Reglas/Codigos.lean) añade 74 reglas al segundo lote. [Desarrollo.lean](Guatemala/Reglas/Desarrollo.lean) añade otras 403 en 11 instrumentos. La fila del lote 1 repite los 49 artículos de Tránsito, que también figuran en el segundo lote; el total cuenta cada artículo una vez. La regla del art. 82 reformado se carga por separado en el modo fechado y queda fuera del recuento documental.

## Ejecución

Con Lean 4.36.0, Lake y Python 3.10 o posterior, desde la raíz del proyecto. No hay dependencias de Mathlib ni paquetes externos de Python.

```powershell
python scripts/generar.py --check
python scripts/probar_controles.py
lake build
lake env lean --run Ejemplos.lean
lake env lean --run Verificar.lean
lake env lean --run Audit.lean
```

Si Elan indica que no encuentra su directorio en Windows y está instalado en el perfil de usuario, configura `$env:ELAN_HOME = "$HOME\.elan"` para esa sesión.

[Verificar.lean](Verificar.lean) reconstruye los documentos desde Lean y los compara con los Markdown normalizando los finales de línea. Comprueba unicidad de citas, cobertura, marcas, límites numéricos, excepciones y conflictos. [Ejemplos.lean](Ejemplos.lean) imprime las citas con archivo y línea.

## Consultar en Lean

Para consultas nuevas se recomienda [Motor.preguntar](MOTOR.md). Verifica las entradas, conserva la derivación de hechos y exige elegir el modo documental o el control fechado. Los ejemplos que siguen también muestran la interfaz básica para inspeccionar directamente el texto y las reglas de las copias.

```lean
import Guatemala
open Guatemala

#eval Electoral.art15Bis.texto
#eval Constitucion.trans1.fuente.archivo
#eval Penal.art55.texto
#eval Penal.art274A.cita
#eval ProcesalPenal.art264Bis.procedencia
#eval (entrada .canteras).map Entrada.avisos
#eval (entrada .penal1889).map Entrada.avisos
#eval (buscarNumero .comercio 1).map Articulo.cita
#eval buscarEnFuentes .transitoCompilado "Artículo 23.- Vía pública"
#eval Antejuicio.votar 160 106 54
#eval buscarTexto "exhibición personal"
#eval (reglasDe Electoral.art201.cita).map (fun r => (r.condiciones, r.modo, r.objeto))

def escenario := casoPartido .soloOtrasEntidades true (some false)
#eval (suspensionPartido escenario).estado
#eval tensiones reglas escenario
```

La [Ley Electoral, artículo 15 bis](leyes/ley-electoral-y-de-partidos-politicos/01-libro-uno-titulo-unico.md#L113), se identifica por separado del artículo 15. También se distinguen [Constitución, artículo 1](leyes/constitucion-politica/01-titulo-i-la-persona-humana-fines-y-deberes-del-estado.md#L9) y [Constitución, artículo 1 del título VIII](leyes/constitucion-politica/08-titulo-viii-disposiciones-transitorias-y-finales.md#L9). Cada artículo identifica su archivo Markdown, la línea, la jerarquía y la fuente de la transcripción.

## Cómo interpretar un resultado

[Modelo.lean](Guatemala/Modelo.lean) representa cada regla con un artículo, una lista de condiciones simultáneas, una modalidad y un objeto. Varias filas pueden apoyar la misma conclusión. Las modalidades distinguen afirmaciones, negaciones, obligaciones, prohibiciones, permisos, derechos, requisitos y exenciones.

Un `Caso` se refiere a un solo sujeto, acto, momento y contexto. Los nombres de hechos y objetos son cadenas exactas que se pueden consultar con `reglasDe`. Un hecho omitido queda desconocido. Para afirmar su ausencia se usa `negativos`. Las cantidades son naturales en la unidad indicada por la clave. Los intervalos incluyen ambos extremos. Las hipótesis de interpretación se indican en `lecturas`.

`consultar reglas caso modoA modoB objeto` devuelve las dos listas de fuentes. El estado depende de cuáles aportan evidencia.

| Estado | Evidencia |
|---|---|
| `indeterminado` | Ninguna de las dos |
| `favorable` | Solo el primer modo |
| `adverso` | Solo el segundo modo |
| `conflicto` | Ambos modos |

`tensiones` busca pares de modalidades enfrentadas sobre el mismo objeto. Por ejemplo, el derecho general a realizar una acción puede coexistir con una prohibición especial. El resultado señala qué revisar. Las pruebas `evidencia_local` y `sin_apoyo` exigen una regla aplicable para cada conclusión, incluso si otra consulta produce un conflicto.

## Lecturas que se pueden comparar

- **Funcionamiento de partidos.** [Ley de Orden Público, artículo 40](leyes/ley-de-orden-publico/ley-completa.md#L273) y [Constitución, artículo 139](leyes/constitucion-politica/02-titulo-ii-derechos-humanos.md#L929). En `casoPartido` se elige si la condición de cooperación también alcanza a los partidos y si suspender su funcionamiento cuenta como afectarlo. Al variar esos supuestos puede cambiar el resultado.
- **Mayoría electoral.** [Ley Electoral, artículo 201](leyes/ley-electoral-y-de-partidos-politicos/09-libro-cuatro-titulo-unico-desarrollo-del-proceso-electoral.md#L83). [Mayoria.lean](Guatemala/Mayoria.lean) compara el primer entero superior a la mitad y la mitad exacta más uno. Demuestra que coinciden para totales pares y que divergen con 51 votos de 101 y, en general, con (k+1) votos de (2k+1). Son dos hipótesis matemáticas.
- **Censura previa.** [Constitución, artículo 35](leyes/constitucion-politica/02-titulo-ii-derechos-humanos.md#L205), [Ley de Emisión del Pensamiento, artículo 1](leyes/ley-de-emision-del-pensamiento/01-capitulo-i-disposiciones-generales.md#L7) y [Ley de Orden Público, artículo 35](leyes/ley-de-orden-publico/ley-completa.md#L253). La prueba compara las fuentes bajo una hipótesis de emergencia y reincidencia tras amonestación. Queda abierta la aplicabilidad de cada disposición.
- **Plazo de amparo.** [Ley de Amparo, artículo 20](leyes/ley-de-amparo-exhibicion-personal-y-de-constitucionalidad/02-titulo-dos-amparo.md#L135). Las reglas suponen que las dos excepciones alcanzan tanto al plazo general como al electoral. Exigen información expresa sobre ellas y dejan pendiente determinar desde cuándo se cuenta el plazo.

## Procedencia de la ampliación

La fuente secundaria [lexifina/guatemala-law](https://github.com/lexifina/guatemala-law) aportó 15 copias con 773 encabezados y 121 incorporaciones puntuales en Comercio (45), Trabajo (22), Penal (33) y Procesal Penal (21). El campo calculado `Articulo.procedencia` distingue ambas situaciones de los textos del documento base. En los archivos mixtos, la nota de incorporación identifica el origen del artículo. En las copias completas o parciales el campo heredado `fuente.pdf` guarda el nombre del archivo de origen, que también puede ser `.txt`.

El [índice de Canteras](leyes/ley-de-canteras/index.md) identifica 24 encabezados del 11 al 34. Los pasajes que los preceden se conservan y pueden buscarse con `buscarEnFuentes`. En Comercio y Trabajo se mantiene el orden del cuerpo cuando difiere del índice. El generador verifica por archivo cada número y su multiplicidad y anota la diferencia de orden en `Entrada.avisos`.

## Límites y mantenimiento

[Audit.lean](Audit.lean) muestra los axiomas de 33 teoremas y de la función recursiva de cierre y comprueba que las tablas del repositorio coinciden con el cálculo de Lean. [Auditoria.lean](Guatemala/Auditoria.lean) clasifica menciones literales extraídas con patrones conservadores. Una referencia a un número repetido puede tener varios destinos. Los encabezados ausentes, las remisiones dentro de notas y los rótulos mezclados por el OCR requieren revisión. La herramienta no prueba que la extracción sea exhaustiva.

Las lecturas históricas usan hipótesis explícitas como `historico1889`, `historico67_2001`, `historico58_2005` e `historico1056_92`. El catálogo conserva por separado la [Ley de Tránsito](leyes/ley-de-transito/index.md) y el [compilado con su reglamento](leyes/ley-de-transito-y-su-reglamento-compilado/index.md). La búsqueda por líneas permite consultar texto sin encabezados, incluidos preámbulos. El índice de citas solo identifica los encabezados existentes.

La interfaz básica `consultar` evalúa los hechos suministrados en una pasada. `Motor.preguntar` encadena hechos revisados y admite alias explícitos. La jerarquía y la especialidad requieren análisis separado. Para el control temporal parcial se usa `Vigencia.consultarEn`, que exige respaldo explícito por versión y fragmento. Los plazos y los conceptos que aparecen dentro de nombres de objetos requieren desarrollo adicional para poder calcularlos. Lean comprueba el modelo y sus demostraciones. La fidelidad jurídica de cada lectura requiere revisión.

La marca `sinVerificar` solo indica que la transcripción carece de una marca reconocida de derogación o supresión. Los nombres en `fuente.pdf` identifican archivos de origen que no se distribuyen en este repositorio. Para tomar decisiones jurídicas hay que contrastar la publicación oficial, las reformas y la jurisprudencia aplicable.

- `python scripts/generar.py --check` compara [Textos](Guatemala/Textos) con las fuentes y verifica los números de artículo y sus repeticiones en los índices individuales.
- `python scripts/generar.py` regenera los textos, las remisiones, los [controles candidatos](Guatemala/Logica/Datos) y la huella del vocabulario. Los originales de `leyes/` y `leyes_raw/` quedan intactos.
- Las lecturas se editan en [Reglas](Guatemala/Reglas). Después de cambiar una fuente, revisa las reglas correspondientes, compila y repite las pruebas.

## Referencia del proyecto

La organización de la auditoría, las pruebas por mutación y la distinción entre datos y teoremas se inspiran en [MxLaw de CoyStan](https://github.com/CoyStan/lean-mexican-law/tree/e4c380a9d1d797a19d1e1a36b320fc23e55c80bd/MxLaw). El modelo guatemalteco usa su propia estructura de citas y conserva lecturas incompatibles con su procedencia.
