---
name: auditar-spec
description: >
  Un agente independiente le busca fallas a un spec ANTES de construir. Recibe solo el
  `specs/<slug>.md` (o una story) y el código del repo, nunca la conversación en la que se
  escribió. Tres lentes: el que lo quiere romper, el dev que lo implementa sin contexto, el que
  lo va a usar o validar. Marca qué `Rn` es ambiguo, no verificable, o qué falta. Devuelve un
  resumen de UNA página y un veredicto `APROBABLE | CON_OBSERVACIONES | BLOQUEADO`. No reescribe el
  spec. Usalo con "auditá el spec", "buscale agujeros al spec antes de buildear", "revisá el spec
  con ojos frescos", "está bien este spec antes de implementar", "auditar-spec". NO es
  `/brain-verify` (entregable ya hecho), ni `/brain-panel` (artefacto cualquiera), ni
  `/brain-council` (decidir entre opciones).
---

# auditar-spec — ojos que no escribieron el spec

## Por qué existe

`/brain-spec` se autogatea con sus checks, pero los corre **el mismo agente que escribió el
spec**. Hereda los supuestos con los que lo escribió: lo que le parece claro lo es para él, no
necesariamente para quien lo implementa. El gate mide que cada `Rn` tenga una línea de
verificación; no mide que esa línea la pueda chequear otro, ni que el requisito se entienda sin
la charla.

Este skill cierra ese hueco con el mismo principio de `/brain-verify`: un crítico que **no vio
cómo se produjo** lo que revisa. La independencia es lo único que aporta. Si el subagente recibe
la conversación, el skill no sirve.

Es un worker: usa la mecánica de `/brain-panel` (un reviewer por lente, en paralelo, prompt
autocontenido) y agrega el formato de salida y el veredicto. Corre solo sobre cualquier
`specs/*.md`, y `construir` lo llama en su paso 3b.

## Parámetros

- `spec` (requerido): path al spec (`specs/<slug>.md`) o a la story.
- `repo` (default: el repo que contiene el spec, o el directorio actual): contra qué código se audita.
- `lentes` (default: las 3 de abajo): override manual.

## Qué toca

| Qué | Acción |
|---|---|
| El spec y el repo | **Solo lee.** Cero escrituras sobre el spec, cero commits. |
| `.construir/auditoria.md` | Escribe el resumen cuando lo llama `construir`. |
| `<dir del spec>/auditoria-<slug>.md` | Escribe el resumen en modo standalone. |

Un `salida:` explícito del que invoca manda sobre ambos paths. Los artefactos de proceso no se
commitean: `.construir/` va en `.git/info/exclude`.

## Las 3 lentes

Cada una nombra el `Rn` que marca, cita el spec literal y propone un fix.

1. **El que lo quiere romper.** Busca el input, el estado o el orden de eventos con el que cada
   `Rn` se cumple al pie de la letra y aun así falla. Marca requisitos con escapatoria y edge
   cases que el spec no nombra pero el código sí permite.
2. **El dev sin contexto.** Implementa el spec sin ningún conocimiento previo. Marca el `Rn`
   ambiguo (dos lecturas posibles), el que asume algo no escrito, el que depende de un archivo,
   tabla o convención que el spec no cita, y lo que falta para empezar.
3. **El que lo va a usar o validar.** Pone la sección Verificación contra la realidad: ¿cada `Rn`
   se puede chequear con lo escrito, con un valor concreto o un estado observable? Marca los
   "que funcione bien", los `Rn` sin valor esperado y los que no tienen edge case.

Además, cada afirmación del spec sobre el modelo de datos existente («se reabre la fila», «ya
existe el campo X») se contrasta contra las migraciones y el código reales. El resumen suma una
tabla afirmación / dónde se verificó / veredicto.

## Flujo

1. **Salto** [DET]: si el spec declara `profundidad: express`, o el cambio es un fix chico (toca
   1 archivo y no deja decisiones abiertas), no corras. Si el usuario pidió la auditoría
   explícitamente, corre igual. Declaralo en una línea ("auditoría salteada: express / fix
   chico") y devolvé el control. En `construir` queda como supuesto del log.
2. **Paquete** [DET]: juntá solo lo que cada subagente puede ver: el texto del spec y los
   **paths** del código que nombra (archivos que toca, vecinos, tests). **Nada de la
   conversación**: ni el pedido original, ni el razonamiento previo, ni el plan.
3. **Subagentes** [LATENT]: un reviewer por lente, en paralelo, prompt autocontenido, modelo
   intermedio (Sonnet). Formato por hallazgo: `Rn` | problema | cita literal | fix propuesto.
   Descartá lo genérico o sin cita del spec: re-tirá una vez, y si sigue así, descartalo y anotalo.
4. **Síntesis** [LATENT]: la hace quien invoca el skill, no un subagente. Deduplicá hallazgos que
   dos lentes marcaron sobre el mismo `Rn`, anotá cuántas lentes lo marcaron y descartá lo que el
   código desmiente. Verificalo leyendo: los modelos baratos meten falsos positivos.
5. **Veredicto** [DET]:
   - `BLOQUEADO`: hay un `Rn` imposible de implementar o verificar sin adivinar, o dos o más
     hallazgos de borde sin valor esperado sobre un mismo `Rn`.
   - `CON_OBSERVACIONES`: se puede construir, pero hay `Rn` ambiguos o sin valor esperado que
     conviene cerrar antes.
   - `APROBABLE`: ninguna lente trajo un hallazgo que sobreviva a la verificación del paso 4.
6. **Salida** [DET]: escribí el resumen en el path de la tabla y mostralo. **Gate humano:** el
   usuario aprueba el resumen. El skill no aprueba nada solo y no avanza el build por su cuenta.
   En una corrida sin nadie delante, dejá `Estado: pendiente de aprobación` en el encabezado y
   no asumas aprobado.

## Formato de salida (una página, no más)

```markdown
# Auditoría de spec: <slug>
**Veredicto:** APROBABLE | CON_OBSERVACIONES | BLOQUEADO
**Spec:** <path> · **Lentes:** <cuáles corrieron> · **Descartadas:** <ninguna | cuál y por qué>

| # | Rn | Problema | Cita | Fix propuesto |
|---|----|----------|------|---------------|
| 1 | R3 | ... | "..." | ... |

**Bloqueantes:** <los # que impiden construir, o "ninguno">
**Para decidir:** <una línea: qué decide el usuario antes del build>
**Descartes:** <opcional, 2-3 líneas: lo que la verificación contra el código descartó>
```

Máximo ~15 filas (si hay más, quedan las de mayor impacto y se cuenta cuántas se dejaron
afuera). Cada fila cita el spec literal. El fix es una línea, no una reescritura.

## Qué NO hace

- No reescribe el spec. Si el usuario quiere los fixes aplicados, eso lo hace `/brain-spec` en
  un turno aparte.
- No audita código ya construido (eso es `/brain-verify` o el review).
- No decide entre opciones de diseño (eso es `/brain-council`).
- No pregunta nada durante la corrida: los huecos que encuentra son hallazgos, no preguntas.

## Output esperado

- El resumen de una página, en su path, con veredicto y tabla de hallazgos.
- En el chat: veredicto, los bloqueantes si hay, y el path. Sin repetir la tabla.
- El spec intacto.

## Success metrics

- Los subagentes recibieron solo el spec y el código: cero fragmentos de la conversación en sus prompts.
- Cada hallazgo cita el spec literal y nombra un `Rn` (o declara "falta un `Rn`" para lo ausente).
- El resumen cabe en una página y el veredicto es uno de los tres valores.
- Cero cambios sobre el spec, cero aprobaciones automáticas.
- Un `Rn` marcado como no verificable que el spec declara con valor concreto se descarta en la
  síntesis: no se inflan hallazgos.

## Troubleshooting

- **El spec es `express` o un fix chico.** Se salta y se declara. No es una falla.
- **Las 3 lentes volvieron vagas.** Con menos de 2 reviewers válidos, frená y decíselo al
  usuario en vez de presentar un resumen pobre.
- **El spec nombra archivos que no existen en el repo.** Es un hallazgo (describe un código que
  no es el real). `BLOQUEADO` si afecta un `Rn`.
- **Tentación de pasarle contexto al subagente "para que entienda".** No. Si el spec no se
  entiende solo, ese es justamente el hallazgo.
