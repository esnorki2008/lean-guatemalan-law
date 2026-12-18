# Auditoría jurídica reproducible

[Audit results in English](FINDINGS.md#eight-audit-cases)

Una ficha documenta una pregunta, sus supuestos, una demostración y una propuesta para deliberación. El nombre de la categoría describe el riesgo que se investiga. Ninguna categoría atribuye delitos, dolo o responsabilidad a personas.

| Ficha y modelo | Qué comprueba Lean |
|---|---|
| [CON-01](Guatemala/Auditoria/Contradicciones.lean) | Diferencia de intervalos enteros para dos escalas de conversión. |
| [VAC-01](Guatemala/Auditoria/VaciosLegales.lean) | Sin nueva actuación, esperar conserva el resultado de la votación. |
| [IMP-01](Guatemala/Auditoria/Impunidad.lean) | Condiciones del choque sobre conmuta bajo una interpretación explícita. |
| [COR-01](Guatemala/Auditoria/Corrupcion.lean) | Dos importes inferiores a un umbral pueden alcanzarlo al sumarse. |
| [DIL-01](Guatemala/Auditoria/DilacionesProcesales.lean) | Tiempo de dos paralizaciones sin duplicar la intersección. |
| [CPT-01](Guatemala/Auditoria/ConflictosCompetencia.lean) | Protección y revisión simultáneas de una actuación concreta. |
| [CST-01 y CST-02](Guatemala/Auditoria/Constitucionalidad.lean) | Filtro conservador tras una baja parcial y fecha inicial de una reforma. |

[Las fichas completas](datos/hallazgos.tsv) contienen normativa con archivo y línea, teorema, supuestos, control temporal, antecedentes, entidades por función, impacto, propuesta y enlaces. Si falta jurisprudencia, se declara la ausencia. El [registro](Guatemala/Auditoria/Registro.lean) permite buscar por cita con `Auditoria.porNorma Mineria.art20.cita`. Al compilar, cada ficha requiere una prueba de su proposición. La pertinencia jurídica del enunciado requiere revisión humana.

## Cuatro facturas de Morales, Izabal

**¿Qué se pierde al revisar una factura a la vez?** El 15 de agosto de 2012 se emitieron cuatro facturas consecutivas del mismo proveedor para la Municipalidad de Morales en el programa de mejoramiento de la red vial. Las cuatro aparecen en el [informe de la Contraloría General de Cuentas, página impresa 29, programa 13, renglón 262](https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=38).

| Factura | Importe con IVA |
|---|---:|
| 2586 | Q53,270.31 |
| 2587 | Q61,385.00 |
| 2588 | Q31,005.00 |
| 2589 | Q45,260.00 |
| **Total de la selección** | **Q190,920.31** |

El [criterio de la auditoría, página 30](https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=39) cita el art. 38 de la Ley de Contrataciones del Estado reformado por el Decreto 27-2009. Para ese ejercicio el importe debía exceder Q90,000 para entrar en el intervalo de cotización. La [copia local del art. 38](leyes/ley-de-contrataciones-del-estado/ley-completa.md#L361) recoge una versión anterior con Q30,000. El ejemplo usa el criterio del informe y expresa el primer valor que lo supera en centavos, 9,000,001. Aplicarlo a otro ejercicio requiere verificar la versión correspondiente.

### Qué se puede reproducir

El [ejemplo de Morales](Guatemala/CasosDocumentados/Morales.lean) mantiene fijos los importes y cambia únicamente el supuesto sobre la necesidad que motivó las compras. Ejecuta `lake build` y después `lake env lean --run Ejemplos.lean`. Busca `COR-01 · Morales` en la salida.

| Supuesto que recibe el [filtro](Guatemala/Auditoria/Corrupcion.lean#L6) | Alerta | Interpretación |
|---|---|---|
| Una misma necesidad | `true` | La suma supera el límite y cada factura queda por debajo. Revisar la contratación en conjunto. |
| Necesidades independientes | `false` | El supuesto excluye agruparlas para este control. |
| Vínculo desconocido | `false` | Falta examinar solicitudes, planificación y expedientes. La ausencia de alerta deja la cuestión abierta. |

Lean comprueba la suma, las tres salidas y el cambio entre Q90,000.00 y Q90,000.01. La coincidencia de fecha, proveedor y partida orienta la revisión. Para establecer el propósito de eludir el procedimiento se requiere evidencia adicional, como se aprecia en la [Ley de Contrataciones del Estado, art. 81](leyes/ley-de-contrataciones-del-estado/ley-completa.md#L677), y su [Reglamento de 1992, art. 55](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L557), en las versiones históricas consultadas.

### Alcance del hallazgo administrativo

La municipalidad sostuvo que las compras correspondían a distintos eventos y proyectos. La Contraloría mantuvo el hallazgo y consignó sanciones por un total de **Q47,173.80** para el conjunto de operaciones examinado. Ese total abarca más operaciones que las cuatro seleccionadas aquí. El cálculo en Lean ilustra una alerta y deja abierta la responsabilidad individual. [Respuesta, conclusión y sanciones, páginas 31 y 32 del informe](https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=40).

## Dos preguntas distintas sobre el texto

`consultar` permite experimentar con lo transcrito. Para una pregunta fechada se usa `Vigencia.consultarEn`. La fecha de corte es un límite de consulta de la edición. Ninguna fuente se considera al día por el mero hecho de estar en el catálogo.

```lean
import Guatemala
open Guatemala Std.Time
#eval Vigencia.estadoEn (date("2008-06-20")) Mineria.art20
#eval (Vigencia.consultarEn (date("2024-12-07")) reglas
  { hechos := ["organizacionPolitica"] } .afirma .niega "aplicacionArt82").evidencia.estado
#eval (Auditoria.porNorma Mineria.art20.cita).map (·.id)
#eval Proteccion.evaluar Proteccion.contacto
```

El resultado incluye `evidencia`, `detalle` con el dictamen de cada candidato y `fundamentos` con los cambios. La ausencia de respaldo deja una pregunta indeterminada. Las marcas editoriales, los cambios que se solapan, los fragmentos sin cotejar y las fechas posteriores al corte se excluyen de la evidencia estricta. Una consulta anterior al primer cambio registrado tampoco ratifica la edición histórica.

La primera versión estricta habilita dos lecturas acotadas. Conserva el requisito del estudio ambiental y añade la exclusión de organizaciones políticas del art. 82 reformado. Las demás reglas requieren cotejo antes de usarlas por esta vía. El [inventario](datos/vigencia.tsv) documenta los eventos y sus anclas. Las fuentes originales permanecen íntegras.

### Efectos del fallo y de la reforma

- Los [arts. 140 y 141 de la Ley de Amparo](leyes/ley-de-amparo-exhibicion-personal-y-de-constitucionalidad/04-titulo-cuatro-constitucionalidad-de-las-leyes.md#L155) distinguen el día siguiente a la publicación y la retroacción a la publicación de una suspensión provisional. El modelo requiere que se aporte esa fecha si procede.
- El [fallo CC 1491-2007, resolutivos I a III](https://www.infoiarna.org.gt/rediarna/2008/Red%20IARNA_31%2810%29/adjuntos/sentencia_ley_mineria.pdf#page=25) se publicó el [19 de junio de 2008](https://sustainabledevelopment.un.org/dsd_aofw_ni/ni_pdfs/NationalReports/guatemala/mining.pdf#page=15). Desde el día 20 se controlan las frases de los arts. 19, 20, 21, 24, 27 y 81 y el inciso d del art. 75 de la [Ley de Minería](leyes/ley-de-mineria/index.md). En el art. 86 se registra la constatación de una baja anterior, cuya fecha original sigue pendiente. El [registro en Lean](Guatemala/Jurisprudencia/CC1491.lean) distingue ambos efectos.
- La [copia del art. 82 del Decreto 21-2006](leyes/ley-contra-la-delincuencia-organizada/ley-completa.md#L369) es anterior al [Decreto 34-2024](https://www.congreso.gob.gt/noticias_congreso/12474/2024/). Se modela la excepción desde el [7 de diciembre de 2024](https://agn.gt/reforma-a-la-ley-contra-la-delincuencia-organizada-entrara-en-vigor-este-sabado/). La síntesis deja abiertas las demás condiciones de la reforma y el régimen electoral propio.

## Propuesta para discusión legislativa

**Coordinación de las medidas de protección y las actuaciones oficiales.** Este borrador deriva del [caso sintético](Guatemala/CasosDocumentados/Proteccion.lean). Las bases de contraste son la [Ley contra el Femicidio, arts. 7 y 9](leyes/ley-contra-el-femicidio/ley-completa.md#L71), la [Ley contra la Violencia Intrafamiliar, art. 7](leyes/ley-contra-la-violencia-intrafamiliar/ley-completa.md#L33), la [Constitución, art. 251](leyes/constitucion-politica/05-titulo-v-estructura-y-organizacion-del-estado.md#L213), el [Código Procesal Penal, art. 289](leyes/codigo-procesal-penal/02-libro-segundo-el-procedimiento-comun.md#L41) y, cuando corresponda, la [Ley Electoral, art. 217](leyes/ley-electoral-y-de-partidos-politicos/09-libro-cuatro-titulo-unico-desarrollo-del-proceso-electoral.md#L273).

1. **Protección inmediata.** La autoridad atenderá el riesgo con prioridad y preservará las medidas vigentes. La función oficial del denunciado no excluirá la evaluación de posibles actos de violencia.
2. **Motivación por actuación.** La resolución identificará los actos y canales restringidos, su duración y la autoridad a cargo. Cuando exista duda de alcance se solicitará aclaración urgente, sin desobedecer la orden.
3. **Revisión independiente.** Si la denuncia afecta a quien interviene en otra actuación, se revisarán separadamente la seguridad de las personas y la competencia y requisitos de cada diligencia. La coincidencia de roles por sí sola no suspenderá todo el expediente ni presumirá falsedad.
4. **Evaluación pública.** Se publicarán tiempos agregados de respuesta y revisión, con supresión de grupos que pudieran identificar personas. La publicidad excluirá hechos íntimos, nombres y datos de contacto.

### Prueba del borrador

Se comparan dos actuaciones de un control de fondos hipotético. En una revisión documental expresamente fuera de la orden, la revisión independiente sigue activa. Ante un contacto directo cubierto por la orden con riesgo afirmativo se activa también la atención urgente. Con datos contradictorios sobre el alcance se pide aclaración. Ninguna salida autoriza actuaciones ni adjudica responsabilidad. Los plazos, recursos y competencias para implementar el borrador siguen abiertos al debate.
