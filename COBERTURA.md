# Cobertura lógica de las copias

Las 90 entradas tienen al menos una regla. De los 13,013 encabezados, **10,814 tienen alguna regla explícita**. Cada cita cuenta una sola vez, aunque aporte varias reglas. Una regla puede modelar una fracción del artículo. Las cifras miden presencia de lógica, sin certificar integridad, interpretación ni vigencia.

## Formalización complementaria

El [inventario de fichas](datos/formalizaciones.tsv) cubre las 2,199 citas sin regla del motor tras la [revisión parcial](REVISION.md). Cruza la columna `origen` con [articulos.tsv](datos/articulos.tsv) para conservar el archivo y la línea exactos, incluso en transitorios, sufijos y números repetidos.

| Tratamiento en Lean | Encabezados |
|---|---:|
| Reglas del motor habitual | 10,814 |
| Hipótesis simulable, con aceptación individual | 2,068 |
| Bloqueo documental | 131 |
| Sin regla ni ficha | 0 |
| Total | 13,013 |

### Qué se puede probar

Las 2,068 hipótesis generan 2,079 ramas de tipo `Regla`. Hay 10 límites numéricos. En ellos se afirma o niega exclusivamente el cumplimiento de la cota, con la unidad indicada. Las demás fichas representan una relación, miembro de una lista, consecuencia, sanción o modalidad concreta. Una hipótesis puede cubrir solo un inciso. En una lista, por ejemplo, reconocer un miembro no implica que sea el único posible.

De las hipótesis, **1,820 se extrajeron automáticamente y 248 tienen una lectura manual**. El campo `cotejo` indica el método y, cuando procede, la página consultada. Los errores de OCR y la segmentación de frases pueden cambiar el sentido. Las comprobaciones literales solo establecen procedencia. Al aceptar una ficha se presupone que se han comprobado el sujeto, el contexto, la edición y las condiciones que siguen dentro de los fragmentos de texto.

[El modelo](Guatemala/Formalizacion/Modelo.lean) exige la clave individual `hipotesis:<cita>`. En 598 hipótesis exige además la clave histórica de la tabla, incluidas 472 del Código Penal de 1889. El campo `sujeto` identifica el supuesto de hecho o el contexto evaluado. Una condición separada debe figurar en `hechos` y una excepción debe descartarse en `negativos`. Si falta alguna premisa la hipótesis no produce una conclusión. Las contradicciones en datos pertinentes se informan como conflicto.

El [ejemplo ejecutable](Ejemplos.lean) consulta el [Reglamento de Tránsito, art. 112](leyes/ley-de-transito-y-su-reglamento-compilado/05-titulo-v.md#L111) en el motor documental tras el cotejo de la página 66 del PDF. Cambiar de 90 a 91 km/h cambia el resultado. Sin descartar la señalización específica o sin establecer la clase de vehículo, el resultado queda indeterminado.

```lean
import Guatemala
open Guatemala

#eval do
  let caso : Caso := { hechos := ["autopistaUrbana"]
                       negativos := ["limiteEspecificoSenalizado", "vehiculoPesadoOConRemolque"]
                       cantidades := [("velocidadKmH", 90)] }
  match Motor.preguntar reglas .documental caso .afirma .niega "cumpleMaximoGenericoUrbano" with
  | .error motivo => throw (IO.userError motivo)
  | .ok r => IO.println (repr r.evidencia.estado)
```

La API de simulación se mantiene separada de `Guatemala.reglas`, del vocabulario del motor y de sus consultas fechadas. Usa `Ficha.simular` para aplicar los controles de conflicto. `Formalizacion.reglasHipoteticas` permite inspeccionar y probar las ramas individuales.

### Bloqueos

Los 131 bloqueos reflejan indicios en las copias o el cotejo indicado en cada fila. Se clasifican en 105 derogaciones, 11 supresiones, 11 indicios de inconstitucionalidad, una suspensión y tres textos incompletos. El bloqueo es una decisión conservadora de modelado. Para levantarlo hace falta revisar el texto y su alcance.

Los tres textos incompletos son la [Ley del Organismo Judicial, art. 165](leyes/ley-del-organismo-judicial/ley-completa.md#L723), la [Ley Reguladora de las Áreas de Reserva Territoriales del Estado, art. 19](leyes/ley-reguladora-de-las-areas-de-reserva-territoriales/ley-completa.md#L145) y el [Reglamento de la Ley Orgánica del Presupuesto, art. 93](leyes/reglamento-de-la-ley-organica-del-presupuesto/ley-completa.md#L417).

Lean demuestra que un bloqueo impide toda regla, que la aceptación es necesaria, que se exige la clave histórica cuando corresponde y que toda conclusión tiene una regla aplicable. [Verificar.lean](Verificar.lean) prueba además que cada cita se encuentra exactamente en uno de los grupos y ensaya todas las ramas quitando cada premisa por turno.

## Cómo leer los recuentos previos

La tabla siguiente compara las reglas del motor habitual con los controles candidatos de `Logica`. Ambos recuentos se mantienen independientes de las fichas complementarias.

| Qué puede consultarse | Artículos | Porcentaje |
|---|---:|---:|
| Solo reglas explícitas | 7,287 | 56.00 % |
| Reglas y controles automáticos | 3,527 | 27.10 % |
| Solo controles automáticos candidatos | 395 | 3.04 % |
| Sin regla del motor ni control | 1,804 | 13.86 % |

La [tabla por instrumento](datos/cobertura.tsv) detalla la cobertura del motor (83.10 %) y la unión con candidatos (11,209 artículos, 86.14 %). La columna `sin_regla_ni_control` cuenta los artículos que carecen de ambos.

## Cómo localizar las fichas por su estado previo

Filtra el [inventario](datos/articulos.tsv) por archivo y línea. Cruza la columna `origen` con las [decisiones de revisión](datos/revision.tsv) para distinguir las propuestas incorporadas, las reservas y las pendientes. Los 131 bloqueos se detallan en [formalizaciones.tsv](datos/formalizaciones.tsv).

## Lotes 238 a 253

Estos [16 lotes](Guatemala/Reglas/Lotes.lean) incorporan 778 reglas en 616 artículos antes sin regla. Los umbrales iniciales del [lote 238](Guatemala/Reglas/Lote238.lean) reciben del caso la fecha civil válida en formato AAAAMMDD o el tiempo ya transcurrido en la unidad indicada. No calculan calendarios ni desplazamientos por reformas. Las operaciones legislativas de los [lotes 242](Guatemala/Reglas/Lote242.lean) y [243](Guatemala/Reglas/Lote243.lean) permiten localizar la disposición que ordena un cambio sin aplicarlo al texto de destino.

Por ejemplo, la prueba del [art. 72 de la Ley de Acceso a la Información Pública](leyes/ley-de-acceso-a-la-informacion-publica/ley-completa.md#L381) distingue el supuesto general del especial. Si se omite la clasificación del artículo consultado, el resultado queda indeterminado.

```lean
import Guatemala
open Guatemala

#eval (consultar reglas {
  hechos := ["inicioAccesoInformacion"]
  negativos := ["articulo6o68o72"]
  cantidades := [("diasDesdePublicacionOficialIntegra", 180)] }
  .afirma .niega "umbralInicialAccesoInformacion").estado
```

[Verificar.lean](Verificar.lean) también ensaya los extremos de la escala de la copia del [Código Penal, art. 407 D](leyes/codigo-penal/02-libro-segundo-parte-especial.md#L2823), los días hábiles del [Reglamento de Tránsito, art. 189](leyes/ley-de-transito-y-su-reglamento-compilado/06-titulo-vi.md#L79) y las dos dimensiones de la [Ley Reguladora de las Áreas de Reservas Territoriales, art. 6](leyes/ley-reguladora-de-las-areas-de-reserva-territoriales/ley-completa.md#L35). Los escenarios usan las transcripciones disponibles. La [Ley de Canteras, arts. 11 a 34](leyes/ley-de-canteras/ley-completa.md) tiene reglas para los 24 encabezados de la copia parcial. El [índice local](leyes/ley-de-canteras/index.md) identifica los números ausentes.

## Ejemplos del cuerpo base

[Desarrollo.lean](Guatemala/Reglas/Desarrollo.lean) aporta 403 reglas sobre 290 artículos. Cuatro ya tenían otras reglas. La tabla siguiente cuenta solo el aporte de ese archivo.

| Instrumento | Artículos tratados | Reglas añadidas |
|---|---:|---:|
| Código Civil | 46 | 59 |
| Código de Trabajo | 42 | 56 |
| Código de Comercio | 37 | 42 |
| Código Procesal Civil y Mercantil | 35 | 45 |
| Código Procesal Penal | 35 | 59 |
| Ley de Acceso a la Información Pública | 27 | 45 |
| Código Tributario | 18 | 29 |
| Código Penal | 17 | 22 |
| Ley contra el Femicidio y otras Formas de Violencia contra la Mujer | 13 | 17 |
| Ley de Contrataciones del Estado | 12 | 17 |
| Ley para Prevenir, Sancionar y Erradicar la Violencia Intrafamiliar | 8 | 12 |

### Seguir la derivación de un contrato

En este escenario sintético, dos partes acuerdan crear una obligación. El motor usa el [Código Civil, art. 1517](leyes/codigo-civil/05-libro-quinto-del-derecho-de-obligaciones.md#L1341) para inferir el contrato y el [art. 1518](leyes/codigo-civil/05-libro-quinto-del-derecho-de-obligaciones.md#L1345) para inferir su perfeccionamiento. La consulta final recibe apoyo del [art. 1519](leyes/codigo-civil/05-libro-quinto-del-derecho-de-obligaciones.md#L1349). Si se omite el dato negativo sobre formalidad esencial, el resultado queda indeterminado.

```lean
import Guatemala
open Guatemala

#eval show IO Unit from do
  let caso : Caso := {
    hechos := ["convenioCrearObligacion", "consentimientoPartes", "pactadoConformeLey"]
    negativos := ["formalidadEsencialPorLey"]
    cantidades := [("partesContrato", 2)] }
  match Motor.preguntar reglas .documental caso .obliga .exime "cumplirLoConvenido" with
  | .error mensaje => IO.println mensaje
  | .ok r => IO.println (reprStr (r.rondas.flatten.map (·.origen.cita), r.evidencia))
```

### Probar excepciones y hechos incompatibles

Para el [Código Procesal Penal, art. 17](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L103), las pruebas recorren por separado las tres excepciones. La clave `noProsecucionPorDefectoPromocionOEjercicio` exige que el defecto explique la falta de prosecución. Una excepción desconocida impide inferir la prohibición general. Si la misma excepción consta a la vez como presente y ausente y las otras dos están descartadas, la consulta devuelve un conflicto.

En el [art. 29](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L292) se distingue la suspensión de la persecución de la suspensión de la ejecución de la pena. Los escenarios de los [arts. 30 y 32](leyes/codigo-procesal-penal/01-libro-primero-disposiciones-generales.md#L298) distinguen la marcha del plazo de prueba, la suspensión de la declaración de extinción y la posibilidad de continuar una acción ya iniciada. Para esta última se exige descartar expresamente la excepción remitida al Código Penal.

## Qué se puede simular por separado

[El extractor](scripts/controles.py) produjo [5,487 candidatos](datos/controles.tsv) en 3,922 artículos de 80 instrumentos. Cada fila conserva la ubicación, la frase de origen y la lectura propuesta. Se excluyen diez instrumentos completos, artículos con determinadas marcas de derogación o invalidez y pasajes identificados en el [registro temporal](datos/vigencia.tsv). El filtro es parcial. Persisten riesgos de transcripción, frases truncadas, negaciones, referencias a otras disposiciones y condiciones implícitas.

- **4,607 cláusulas** proponen obligaciones, prohibiciones, facultades, derechos o consecuencias. Quien simula debe revisar el supuesto completo antes de dar por cierto `alcance`. Esto incluye el sujeto y las condiciones que permanezcan dentro del texto libre. Una condición o salvedad detectada pero pendiente puede impedir la conclusión.
- **880 rangos** comparan cantidades enteras en la unidad indicada. Los intervalos de penas en años y meses se expresan en meses. Los días hábiles, calendario y sin calificación se distinguen. No se calcula cuándo comienza un plazo ni qué días se excluyen.

En el [Código Civil, art. 891](leyes/codigo-civil/02-libro-segundo-de-los-bienes-de-la-propiedad-y.md#L2923), la salvedad queda sin resolver y se obtiene `.insuficiente`. En el [Código Penal, art. 285](leyes/codigo-penal/02-libro-segundo-parte-especial.md#L1681), 37 meses supera el primer intervalo y cae dentro del segundo. El cálculo mantiene separados los párrafos y deja abierta la elección del supuesto aplicable.

```lean
import Guatemala
open Guatemala

#eval (Logica.controlesDe Civil.art891.cita).map fun c =>
  c.simular { alcance := .si, conductaRealizada := .si }

#eval ((Logica.controlesDe Penal.art285.cita).filter (·.esRango)).map fun c =>
  (c.ubicacion, c.simular { alcance := .si, cantidad := some (.meses, 37) })
```

Los candidatos quedan fuera de `Motor.preguntar` y de las consultas fechadas. Para incorporar uno al motor, coteja el artículo completo, identifica excepciones y remisiones, escribe la regla con premisas específicas y agrega pruebas según la [guía de contribución](CONTRIBUTING.md). El [control de vigencia](AUDITORIA.md) exige una revisión independiente.

## Qué comprueba Lean

[Verificar.lean](Verificar.lean) activa cada regla del inventario, incluida la versión fechada, comprueba la cita obtenida, retira cada premisa por turno y ensaya límites numéricos. También simula una marca de derogación y otra de supresión para comprobar que ambas bloquean la regla. Para cada candidato contrasta el fragmento con la línea fuente y ensaya la falta de alcance, las condiciones y excepciones extraídas o los límites y unidades. Estas pruebas comprueban cómo se ejecuta la lectura propuesta. La corrección de su interpretación sigue abierta a revisión.

[Modelo.lean](Guatemala/Logica/Modelo.lean) demuestra cinco propiedades generales sobre intervalos cerrados y abiertos por arriba, alcance desconocido, salvedades pendientes y facultades. [Audit.lean](Audit.lean) contrasta las tablas publicadas con el cálculo en Lean. Los [comandos de verificación](README.es.md#ejecución) se ejecutan desde la raíz del repositorio.
