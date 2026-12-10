---
name: retro
description: >
  Cierre del loop de `construir`: analiza el log de una corrida (`.construir/last_run.json` y
  `.construir/feedback.md`), identifica qué falló y qué regla faltó, y propone mejoras
  estructurales al skill. Solo propone, nunca edita. Las propuestas se acumulan en el `mejoras.md`
  del skill, y cuando un mismo criterio falla tres veces se marca reincidente. Tiene además un
  **modo prueba** para cualquier skill nuevo que está en período de prueba. Usalo con "hacé la
  retro de esta corrida", "qué salió mal en el último construir", "analizá el run", "qué le
  falta al ciclo", "retro". NO es `/brain-evalskill` (evalúa un skill contra su propio SKILL.md),
  ni `/brain-verify` (juzga un entregable).
---

# retro — qué le enseñó esta corrida al ciclo

Worker. Retrospectiva de una corrida de `construir`: transforma fallo más contexto en propuestas
concretas para mejorar el skill.

No genera contenido nuevo y no modifica ningún `SKILL.md`. Solo escribe propuestas. **Única
excepción:** el modo prueba (más abajo), que aplica lo obvio en un skill nuevo.

## Por qué existe

Cada corrida deja evidencia: pasos, tiempos, errores, notas del usuario. Sin una retrospectiva esa
evidencia se pierde, los patrones de fallo no se vuelven mejoras y el skill repite los mismos
huecos. Este skill convierte cada corrida en una observación que se acumula, y que gatilla la
iteración cuando un patrón se repite tres veces.

## Parámetros

| Parámetro | Required | Descripción |
|---|---|---|
| `corrida` | No | Qué corrida analizar. Default `latest` (`.construir/last_run.json`). Un número N = la línea N de `.construir/runs.jsonl` (desde 1). |
| `target` | No | Qué skill recibe las propuestas. Default `construir`. |
| `modo` | No | `normal` (default) o `prueba`: el cierre de una corrida de un skill nuevo, ver «Modo prueba». |

## Qué toca

| Qué | Acción |
|---|---|
| `.construir/last_run.json`, `.construir/runs.jsonl` | Lee |
| `.construir/feedback.md` | Lee si existe (notas del usuario) |
| `SKILL.md` del target | Lee (flujo, success metrics, límites) |
| `<carpeta del skill target>/mejoras.md` | Escribe, solo agrega (el mismo archivo que usa `/brain-evalskill`) |

No toca el `SKILL.md` del target ni el log de la corrida.

## Flujo

### 1. Resolver la corrida [DET]
`latest` o sin parámetro: leé `.construir/last_run.json`. Un número: leé esa línea de
`runs.jsonl`. Si no existe, error: no hay nada que analizar.

### 2. Extraer hallazgos [LATENT]
Para cada paso de la corrida (`pasos[]`; si el log trae `frentes[]`, evaluá cada frente con `ok`,
`intentos` y `estrategias_probadas`):
- `ok: false` → paso fallido.
- `ok: true` pero el detalle menciona parcialidad, warning o pendiente → parcialmente ok.
- Pasos que se repiten en el log (un review dos veces) → reintento implícito.

Contrastá con los success metrics del `SKILL.md` del target: ¿la corrida los cumple? Si no,
registrá cuál y por qué, con cita del log. Si existe `feedback.md`, leelo y extraé lo que el
usuario marcó como falla o sorpresa: es input obligatorio.

### 3. Causa y regla faltante [LATENT]
Para cada fallo:
- **¿Había un paso previo que debía protegerlo?** Si un build falló sin un gate de typecheck
  antes, y el gate existe pero se saltó, la regla faltante es que el gate no es obligatorio.
- **¿Un parámetro de la corrida lo evitaba?** Una ruta `prod` sin verify previo, por ejemplo.
- **¿Es un patrón repetido?** Buscá en corridas anteriores si el mismo paso ya falló. Si se
  arregló en una y acá reapareció, falta capturar el aprendizaje.

### 4. Redactar propuestas [LATENT]
Antes de redactar, leé el `SKILL.md` y los módulos actuales del target y **no propongas lo que ya
está escrito**. Si la regla existe y no se cumplió, la propuesta es de cumplimiento o
verificación, no de redacción. Todo path, nombre de carpeta o campo citado se copia literal del
log o del archivo real: nunca se inventa. Una propuesta sobre cómo mejorar la prueba o el plan
(no el skill) va marcada `capa: test` y no se rutea a un `SKILL.md`.

Cada propuesta lleva:
- **Criterio fallido:** qué no pasó, claro.
- **Capa dueña:** el skill (default), las reglas del repo, o las preferencias del usuario. La
  dueña es la capa que *originó* el fallo: si una regla de una capa superior debió seguirse y no
  se siguió, esa capa es la dueña, y atribuir a otra exige cita textual.
- **Sección target** y **tipo de cambio** (editar, agregar, reemplazar).
- **Propuesta concreta:** qué línea o paso cambiar.
- **Evidencia:** cita textual del log. Nunca parafrasear; si no entra, recortar con `[…]`.

```
Criterio: "El build falló sin haber pasado el gate de typecheck"
Capa: skill
Sección: ## Flujo
Tipo: editar
Propuesta: En el paso del gate, agregar: "exit != 0 aborta y avisa antes de continuar; sin reintentos automáticos".
Evidencia: "paso build ok: true, pero detalle: 'solo 2 patches' […]"
```

### 5. Acumular en `mejoras.md` [DET]
Una fila por propuesta: `| fecha | criterio fallido | sección | propuesta | muestras |`.
- Si ya existe una fila con el mismo criterio y sin marcar como aplicada: sumá una muestra y
  actualizá la fecha. **La reincidencia se cuenta entre corridas distintas, nunca dentro de la
  misma.** A las tres muestras, anteponé `⚠ reincidente` y evaluá escalarlo a gate si el fallo
  toca producción, plata o terceros.
- Si no existe, agregá la fila.
- Si `mejoras.md` no existe, crealo con el encabezado de la tabla.

### 6. Devolver el resumen [DET]
En modo manual, un resumen corto:

```markdown
## Retro de construir — {objetivo}

- Pasos evaluados: N · fallidos: M
- Success metrics: K cumplidas, L incumplidas
- Propuestas: P ({nuevas} nuevas, {repetidas} repetidas)
- Reincidentes ⚠: {lista o "ninguno"}
- Feedback del usuario considerado: sí | no

Archivo actualizado: <path de mejoras.md>
```

En modo subagente, solo un JSON con esos mismos campos, sin narrativa.

## Modo prueba (para un skill en período de prueba)

Todo skill nuevo nace **a prueba** (lo fija `/brain-newskill` al crearlo: `estado: prueba`,
`prueba: 0/N`, y una sección `## Período de prueba`). Al cerrar cada corrida real, el propio skill
invoca `retro` en este modo.

**Parámetros:** `modo: prueba` y `target: <nombre del skill>`. La corrida es la conversación
actual, o el log si la corrida fue de un proceso programado.

1. **Contrastar** [LATENT]. Leé el `SKILL.md` del target y lo que pasó: qué pasos se siguieron,
   cuáles fallaron o se saltearon, qué corrigió el usuario, qué contradice el documento. Mismos
   pasos 3 y 4 de arriba (causa y capa dueña).
2. **Clasificar cada hallazgo** [LATENT]:
   - **Obvio:** no cambia nada que el usuario ve o eligió y tiene una sola respuesta correcta
     (una ruta o un nombre rotos, un paso que la corrida probó que falla, un documento que
     contradice al código). **Se aplica** en el `SKILL.md` o en el script del target, y se lista.
   - **No obvio y simple:** cambia una salida, el alcance, el tono, un umbral o un paso, pero se
     decide con un sí o un no. **Se le pregunta** al usuario al cierre de la sesión.
   - **No obvio y complejo:** pide pensarlo, cruzarlo con otros skills o con datos que no están.
     Va al `mejoras.md` del target, con el formato del paso 5.
   - **En un proceso programado** no hay a quién preguntar: todo lo no obvio va a `mejoras.md`.
3. **Sumar la corrida** [DET]. `prueba: N/M` del frontmatter del target sube en uno, y la sección
   `## Período de prueba` suma una línea: fecha, qué se aplicó, qué se preguntó. Una prueba de
   construcción del mismo día en que se creó el skill no cuenta como corrida.
4. **¿Sale de prueba?** [DET]. Al llegar a `M/M`, si las dos últimas corridas no trajeron nada no
   obvio, preguntale al usuario si lo aprueba (`estado: aprobado`). Si siguen apareciendo cosas,
   sigue en prueba y se lo avisás.
5. **Prueba fallida por falta de uso.** Si a los 30 días de nacer el skill no llegó a 3 corridas
   reales, la prueba falla: no hay corrida que analizar, así que no la dispara este modo, la
   levanta quien repase el estado de los skills. Cuando pasa, el skill sale de la tabla «Mis
   skills» del `CLAUDE.md` raíz (deja de dispararse), su carpeta **queda** y el usuario decide si
   se reintenta o se borra. Nada sale sin su visto bueno.

**Excepción a «solo propone»:** en este modo, y solo para lo obvio, `retro` edita el skill target.
Nunca toca otra capa (el `CLAUDE.md`, las preferencias del usuario, otros skills): eso siempre va
como pregunta o a `mejoras.md`.

## Reglas

- **Solo propone, nunca aplica**, salvo lo obvio en modo prueba. Aplicar es del usuario, o de
  `/brain-newskill` en otro turno.
- Una pasada por corrida: no analizar la misma dos veces.
- Si el usuario dejó `feedback.md`, al menos una propuesta lo cita o lo explica; si no, el
  resumen dice `feedback considerado: no` y por qué.
- En modo prueba, ninguna corrida de un skill a prueba termina sin sumar su línea y su `N/M`.
- Ninguna corrida cierra con `retro: pendiente` en silencio: o corrió, o el cierre dice «retro:
  pendiente, porque <motivo>».

## Success metrics

- Cada paso fallido o incompleto tiene causa, capa dueña y propuesta concreta.
- Cada propuesta apunta a UNA sección del target y declara el tipo de cambio.
- Cada criterio fallido trae evidencia textual del log.
- `mejoras.md` refleja la corrida: filas nuevas o muestras sumadas.
- Ninguna propuesta repite lo ya escrito en el target, y todo path o campo citado existe literal
  en el log o el archivo.

## Cuándo NO usar

- `construir` nunca corrió: no hay log.
- El usuario no quiere retrospectiva, solo ejecutar.

## Troubleshooting

| Problema | Qué hacer |
|---|---|
| El log tiene `escaladas: []` pero hay muchos `ok: false` | Probable aborto antes de registrar la escalada. Revisá si `pasos` está incompleto. |
| El mismo criterio falla en varias corridas | Distinguí regresión de patrón conocido. La propuesta lo dice: "N corridas fallidas en el mismo paso". |
| No hay `feedback.md` y haría falta contexto | Pedile al usuario que lo escriba, o dejá `feedback considerado: no`. |
