---
name: aceptar
description: >
  Fase de aceptación sobre un preview o test deploy, con el usuario como gate. El usuario usa el
  producto y anota todo en `.construir/feedback.md`; un subagente barato triagea cada nota en bug /
  cambio de spec / ambiguo / ok; los bugs entran al loop con tope, los cambios de spec enmiendan
  el `Rn` afectado vía `/brain-spec`, y se vuelve a probar. Cierra SOLO cuando el usuario dice
  "conforme". Sirve con o sin `construir`; `construir` lo llama en su paso 6b. Usalo con "aceptar
  el preview", "probé el preview, anoto cosas", "ronda de aceptación", "acá va mi feedback del
  deploy", "ya lo probé, tengo notas". NO es `/brain-verify` (gate del entregable antes de mandar
  a un tercero), ni `/brain-evalskill` (mejora un skill), ni `/brain-panel` (lentes sobre un
  artefacto). No mergea ni publica.
---

# aceptar — la aceptación humana, hasta "conforme"

## Rol

Worker. Hace una sola cosa: llevar la aceptación humana de un preview hasta "conforme". Orquesta
tres piezas que ya existen (el loop de `construir`, `/brain-spec` y un triage barato) y no suma
lógica de negocio propia.

## Por qué existe

El build y el review los hacen agentes. Nadie le pregunta al usuario si el producto sirve hasta
que está en producción. Este skill pone ese chequeo antes del envío: el usuario prueba el
preview, anota lo que ve y el agente lo convierte en fixes o en enmiendas del spec. **El usuario
es el gate:** el skill no decide cuándo está aceptado.

**Frontera con `construir`:** lo llama en el paso 6b, en las rutas `pr`, `staged` y `batch`. En
una ruta `prod` chica lo salta y lo declara en el log. Standalone sirve igual, sobre cualquier
preview, con o sin spec.

## Parámetros

- `preview` (requerido): URL del preview o test deploy.
- `spec` (opcional): path a `specs/<slug>.md`. Sin spec, la checklist sale solo del diff y los
  `cambio de spec` se anotan como cambios de alcance, sin `Rn` que enmendar.
- `ruta`: `pr` | `staged` | `batch` | `prod`. Si es `prod` chico, el skill se salta y lo declara.
- `modo`: `presente` (default). En `desatendido` el skill no corre: la aceptación necesita al usuario.

## Qué toca

| Qué | Acción |
|---|---|
| `.construir/feedback.md` | Crea con plantilla si no existe. **Lee** las notas del usuario. Agrega encabezados de ronda y la tabla de triage. **Nunca reescribe ni borra una nota suya.** |
| El repo y el spec | **Indirecto.** Los toca el loop de `construir` (bugs) y `/brain-spec` (enmiendas), no este skill. |

## Flujo

1. **Preparar la prueba** [DET]: si `feedback.md` no existe, crealo con esta plantilla:

   ```
   # Feedback de aceptación
   Preview: {preview}
   Una nota por línea. Campo opcional: `[pantalla/flujo]` al principio.
   Ejemplo: `[Checkout] el total no se actualiza al sacar un ítem`

   ## Ronda 1
   -
   ```

   Si ya existe, agregá `## Ronda N` al final: el historial se conserva. Armá la checklist **Qué
   revisar** derivada del diff real y de los `Rn`: por pantalla o flujo, nunca genérica. Dale al
   usuario el link del preview, la checklist y el path de `feedback.md`.

2. **Prueba humana** [GATE HUMANO]: pedile que pruebe el preview y anote todo en `feedback.md`.
   **Frená.** No sigas hasta que diga que terminó o diga "conforme". Si dice "conforme" sin notas
   nuevas en la ronda, andá directo al paso 6.

3. **Triage** [LATENT, barato]: despachá **un subagente chico (Haiku)** con las notas de la ronda,
   la lista de `Rn` del spec y el diff. Contrato de salida JSON, una fila por nota:
   `{nota, clase, rn, razon}`. Clases:
   - `bug`: el producto hace algo distinto a lo que el spec o el sentido común piden.
   - `cambio de spec`: lo construido cumple el spec, pero el usuario quiere otra cosa.
   - `ambiguo`: la nota admite las dos lecturas anteriores, o no se entiende qué pide.
   - `ok`: observación sin acción (confirma algo, o ya estaba bien).

   `rn` es el requisito afectado cuando aplica, `null` si no hay. **Regla dura:** ante la duda
   entre dos clases, `ambiguo`. Un subagente que adivina es el modo de falla que este skill
   existe para evitar.

4. **Verificar el triage** [DET]: los baratos meten falsos positivos, así que antes de actuar:
   - Mostrá la tabla clasificada (nota, clase, `Rn`) si hay **al menos un `cambio de spec`**. Un
     cambio de spec enmienda el contrato: no se aplica sin el OK del usuario.
   - Si solo hay `bug` y `ok`, mostrala igual en una línea por fila y seguí.
   - **Lo `ambiguo` vuelve como UNA sola tanda de preguntas**, una por duda, con opciones `bug` /
     `cambio de spec` / `ok` y la lectura más probable primera. Nunca de a una, nunca resuelto
     en silencio.
   - La respuesta del usuario **reclasifica** la fila. Registrala en `feedback.md`.

5. **Fix loop** [DELEGA]: por cada frente afectado, en paralelo si son disjuntos:
   - `bug` → entra al **loop con tope de `construir`** (3 intentos por frente; el segundo cambia
     de estrategia; el tercero fallido es blocker duro y escala). La entrada del builder es la
     nota del usuario más el `Rn` afectado.
   - `cambio de spec` → enmendá el `Rn` afectado **vía `/brain-spec`** (interactivo, con la nota
     como objetivo) y re-corré **solo ese frente** por el loop. Los demás no se tocan.
   - `ok` → no hace nada.

   Terminados los fixes, redeployá el preview (lo hace `construir` o el flujo de envío en uso) y
   avisá con el link nuevo y qué cambió por nota.

6. **Nueva ronda o cierre** [GATE HUMANO]: contá la ronda y volvé al paso 1 con `## Ronda N+1`.
   **Cerrás solo cuando el usuario dice "conforme"** (o algo igual de claro: "aprobado", "está
   bien, dale"). Silencio, "parece bien" o "ok, seguí" sobre un fix puntual no es "conforme" de
   la aceptación: preguntá en una línea si cierra la ronda. Recién con "conforme" devolvés el
   control al envío.

## Output esperado

1. **Tabla de triage** por ronda: `nota | clase | Rn | qué se hizo`.
2. **Estado por ronda**: ronda N, notas, cuántas por clase, qué quedó pendiente.
3. **JSON final** (`construir` lo copia a su log):

```json
{"rondas":2,"bugs":3,"cambios_spec":1,"ambiguos":2,"conforme":true}
```

`conforme: false` si el skill terminó sin que el usuario cerrara (se fue, escaló un blocker
duro). En ese caso `construir` **no** sigue al envío.

## Qué NO hace

- No mergea ni publica. El envío es de `construir` o del usuario.
- No reescribe, resume ni "corrige" las notas del usuario en `feedback.md`.
- No adivina una nota ambigua ni cierra una ronda por inferencia.
- No aplica un `cambio de spec` sin que el usuario haya visto la tabla.
- No corre en `desatendido` ni en `prod` chico: ahí no hay gate humano que esperar.

## Success metrics

- Cero notas adivinadas: toda nota ambigua se resolvió con la respuesta del usuario, y quedó registrada.
- Cero cierres sin "conforme": `conforme: true` solo con una frase explícita en esa ronda.
- Cero notas del usuario modificadas o borradas en `feedback.md`.
- Cero `cambio de spec` aplicados sin tabla mostrada.
- Toda ronda deja su tabla de triage en `feedback.md`: el historial es auditable por `retro`.
