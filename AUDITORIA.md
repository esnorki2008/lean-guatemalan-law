# Auditoría jurídica reproducible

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
