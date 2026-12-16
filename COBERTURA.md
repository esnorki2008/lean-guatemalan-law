# Cobertura lógica de las copias

De los 13,013 encabezados, **7,995 tienen alguna regla explícita**. Cada cita cuenta una sola vez, aunque aporte varias reglas. Una regla puede modelar una fracción del artículo. Las cifras miden presencia de lógica, sin certificar integridad, interpretación ni vigencia.

| Qué puede consultarse | Artículos | Porcentaje |
|---|---:|---:|
| Solo reglas explícitas | 5,279 | 40.57 % |
| Reglas y controles automáticos | 2,716 | 20.87 % |
| Solo controles automáticos candidatos | 1,206 | 9.27 % |
| Solo documentación | 3,812 | 29.29 % |

La [tabla por instrumento](datos/cobertura.tsv) detalla `con_reglas`, `con_controles` y su intersección `con_ambos`. La columna `unión` suma las dos primeras y resta la tercera. Son 9,201 artículos (70.71 %) si se incluyen candidatos. Para el [motor de consultas](MOTOR.md) la cobertura es del 61.44 %.

## Qué se añadió al motor

[Desarrollo.lean](Guatemala/Reglas/Desarrollo.lean) aporta 403 reglas sobre 290 artículos. Cuatro ya tenían otras reglas. El total pasa de 1,287 a 1,690 reglas y de 1,053 a 1,339 artículos distintos. La tabla siguiente cuenta solo el aporte de ese archivo.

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

[El extractor](scripts/controles.py) produjo [5,471 candidatos](datos/controles.tsv) en 3,908 artículos de 79 instrumentos. Cada fila conserva la ubicación, la frase de origen y la lectura propuesta. Se excluyen diez instrumentos completos, artículos con determinadas marcas de derogación o invalidez y pasajes identificados en el [registro temporal](datos/vigencia.tsv). El filtro es parcial. Persisten riesgos de transcripción, frases truncadas, negaciones, referencias a otras disposiciones y condiciones implícitas.

- **4,596 cláusulas** proponen obligaciones, prohibiciones, facultades, derechos o consecuencias. Quien simula debe revisar el supuesto completo antes de dar por cierto `alcance`. Esto incluye el sujeto y las condiciones que permanezcan dentro del texto libre. Una condición o salvedad detectada pero pendiente puede impedir la conclusión.
- **875 rangos** comparan cantidades enteras en la unidad indicada. Los intervalos de penas en años y meses se expresan en meses. Los días hábiles, calendario y sin calificación se distinguen. No se calcula cuándo comienza un plazo ni qué días se excluyen.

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

[Verificar.lean](Verificar.lean) activa cada regla nueva, retira cada premisa por turno y ensaya límites numéricos. Para cada candidato contrasta el fragmento con la línea fuente y ensaya la falta de alcance, las condiciones y excepciones extraídas o los límites y unidades. Estas pruebas comprueban cómo se ejecuta la lectura propuesta. La corrección de su interpretación sigue abierta a revisión.

[Modelo.lean](Guatemala/Logica/Modelo.lean) demuestra cinco propiedades generales sobre intervalos cerrados y abiertos por arriba, alcance desconocido, salvedades pendientes y facultades. [Audit.lean](Audit.lean) contrasta las tablas publicadas con el cálculo en Lean. Los [comandos de verificación](README.md#ejecución) se ejecutan desde la raíz del repositorio.
