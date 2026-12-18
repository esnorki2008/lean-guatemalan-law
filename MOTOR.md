# Consultas con vocabulario validado y encadenamiento

## Probar una cadena

```lean
import Guatemala
open Guatemala

#eval show IO Unit from do
  let caso : Caso := { hechos := ["sociedad anónima"] }
  match Motor.preguntar reglas .documental caso .afirma .niega "comerciante" with
  | .error mensaje => IO.println mensaje
  | .ok r =>
    for ronda in r.rondas do
      for regla in ronda do
        IO.println s!"{regla.objeto} ← {regla.origen.fuente.archivo}#L{regla.origen.linea}"
    IO.println (reprStr r.evidencia)

#eval Motor.clave .hecho "sociedadAnomima"
```

En la copia del [Código de Comercio, art. 10](leyes/codigo-de-comercio/01-libro-i.md#L31), la forma anónima permite derivar `sociedadFormaMercantil`. El [art. 3](leyes/codigo-de-comercio/00-preambulo.md#L17) utiliza esa premisa para afirmar `comerciante`. La consulta devuelve los artículos que apoyan cada sentido en `evidencia` y las reglas completas de las rondas intermedias en `rondas`. La última línea del ejemplo devuelve un error de escritura.

En la [Ley de Emisión del Pensamiento, arts. 2 a 4](leyes/ley-de-emision-del-pensamiento/01-capitulo-i-disposiciones-generales.md#L11), `reproduccionMecanicaDeIdeas`, `paraFijarEnLugarPublico` y `fijadoEnSitioPublico` permiten recorrer dos rondas, primero `impreso` y luego `cartel`, antes de consultar `publicado`.

## Alcance

- En `.documental` se trabaja con las reglas de las copias. Para el [control temporal](AUDITORIA.md) se elige, por ejemplo, `(.fechado Vigencia.corte)`. El filtro actúa **antes** de construir la cadena. Si un hecho intermedio carece de respaldo temporal, no puede alimentar una conclusión fechada. La respuesta incluye en `control` las reglas candidatas al resultado final y sus fundamentos temporales.
- Cada caso representa un único sujeto, acto, instante y contexto. Para relaciones entre personas, actos sucesivos o legislación de fechas distintas, hay que separar los casos.
- [Motor.clave](Guatemala/Motor/Vocabulario.lean) comprueba los términos por rol. `Motor.validar` transforma la entrada en `EntradaCaso`. `Motor.resolver` exige una `Clave .objeto`. Cada clave almacena la prueba de pertenencia de su nombre al vocabulario de su rol. `Motor.preguntar` combina estas operaciones. La compatibilidad con las reglas existentes se conserva mediante la validación de sus nombres al entrar en el motor.
- El [diccionario](datos/vocabulario.tsv) contiene 27,088 pares de rol y nombre, incluida la lectura del art. 82 reformado. Los tres alias externos están en `aliasEntrada`. Una entrada desconocida devuelve un error. Un objeto reconocido sin prueba a favor ni en contra queda indeterminado. El validador no descubre que alguien eligió por error un término diferente que también existe.
- Solo se propagan `.afirma` y `.niega` para los 38 términos revisados en [enlaces](Guatemala/Motor/Cierre.lean). Una obligación o permiso nunca satisface por sí mismo una condición de hecho. El sistema conserva negaciones y afirmaciones incompatibles y las informa en `conflictos`. Las dos ramas pueden seguir aportando evidencia. La contradicción no demuestra cualquier otro objeto.
- Cada paso nuevo requiere una regla aplicable. Lean prueba que avanzar conserva ambos tipos de evidencia y que disminuye el número de reglas cuya conclusión factual aún falta. Por eso `cerrar` termina incluso con ciclos. El resultado lleva una prueba de que una ronda adicional no genera hechos. No se usa un límite arbitrario de iteraciones.
- La interfaz de bajo nivel `consultar` se mantiene para reproducir análisis anteriores. Acepta cadenas literales y evalúa una sola vez. Para entradas externas se recomienda el motor validado.

## Cobertura de los cinco códigos ampliados

| Código | Encabezados | Artículos con alguna regla | Reglas |
|---|---:|---:|---:|
| Civil | 2096 | 2039 | 2360 |
| Comercio | 1059 | 1031 | 1219 |
| Trabajo | 436 | 422 | 717 |
| Penal | 552 | 515 | 751 |
| Procesal Penal | 576 | 535 | 697 |

Los [recuentos por ley](datos/cobertura.tsv) incluyen las [74 reglas de los códigos](Guatemala/Reglas/Codigos.lean) y [403 reglas adicionales](Guatemala/Reglas/Desarrollo.lean) repartidas entre 11 instrumentos. Los [controles automáticos](COBERTURA.md) se cuentan aparte. Las pruebas cubren cadenas positivas, información insuficiente, límites y errores introducidos a propósito. La [revisión](REVISION.md) añade 1,192 reglas documentales. La presencia de reglas por artículo no garantiza que todas sus disposiciones estén cubiertas.

## Revisión de transcripciones

[Alertas de texto](datos/alertas-texto.tsv) registra 304 artículos con indicios, 259 con alguna regla asociada. Se examinan ligaduras, caracteres dañados, posibles sufijos en el cuerpo, llamadas a notas y signos insertados en palabras. Una ligadura puede afectar solo la búsqueda. Las referencias y las notas pueden originar falsos positivos. Se conservan los originales. Estas señales son independientes de las 23 alertas de remisiones y no certifican la calidad de los artículos restantes.
