---
name: evaluar-skill
description: >
  Evalúa un skill contra su propio SKILL.md y propone mejoras concretas (no las aplica). Lee el
  SKILL.md como rúbrica, mira el output de la última corrida real, juzga criterio por criterio
  con cita textual, y deja las propuestas en un archivo de mejoras. Usalo cuando el usuario diga
  "evaluá el skill X", "este skill salió flojo", "revisá la última corrida de Y", "¿este skill
  cumple lo que promete?", "auditá mi skill".
---

# evaluar-skill — chequear que un skill cumpla lo que promete

## Qué es
Cada `SKILL.md` es una promesa ("este procedimiento cumple X, Y, Z"). Las corridas reales son la prueba. Sin un chequeo, los skills se pudren callados: lo que prometen deja de pasar y nadie se entera. Esto agarra una corrida y la mide contra la rúbrica del propio skill. Propone, no toca. Sirve sobre todo cuando ya tenés varios skills y querés mantenerlos afilados.

## Cuándo SÍ / Cuándo NO
- **SÍ:** un skill que ya corrió y querés saber si cumplió su rúbrica; uno que "viene saliendo flojo".
- **NO:** un skill que nunca corrió (no hay output que medir); querés una opinión abierta sin rúbrica (eso es otra cosa); querés APLICAR las mejoras (esto solo propone — vos aplicás, o se las pasás a `crear-skill`).

## Parámetros
| Param | Req | Qué es |
|---|---|---|
| `skill` | Sí | Nombre del skill a evaluar. Resuelve el path en `skills/<skill>/`. |
| `output` | Sí | Cómo encontrar la corrida: path a un archivo, o texto pegado (`text:...`). |
| `criterios_extra` | No | Chequeos puntuales de esta corrida que no salen del SKILL.md. |

## Qué lee y escribe
- **Lee:** `skills/<skill>/SKILL.md` (la rúbrica) + el output de la corrida.
- **Escribe:** SOLO `skills/<skill>/mejoras.md` (las propuestas, acumulativas). NUNCA toca el `SKILL.md` evaluado ni el output.

## Flujo
1. **[DET]** Encontrá el `SKILL.md` del skill. Si hay varios o ninguno, preguntá.
2. **[LAT]** Sacá la rúbrica: listá los criterios del SKILL.md por tipo — regla dura ("NUNCA/SIEMPRE"), formato de output, señales de éxito, cuándo NO usar. Si no hay NINGUNO → rúbrica vacía: una sola propuesta ("agregá Señales de éxito") y avisá. No inventes criterios.
3. **[DET]** Conseguí el output de la corrida (path o texto pegado).
4. **[LAT]** Juzgá criterio por criterio: cumple **sí / no / no aplica**, con **cita textual** del output como prueba (nunca parafrasees la evidencia).
5. **[LAT]** Por cada "no", atribuí la capa que originó el fallo (ver abajo, "Atribuir la capa") y redactá una propuesta concreta que apunte a UNA sección del archivo de esa capa. Buena: *"Agregá a Reglas: 'no repetir el deadline si ya está en la línea 1'"*. Mala: *"ser más prolijo"*. **Editar antes que agregar:** buscá primero en el archivo una línea que ya toque el tema. Si existe, la propuesta la edita o la reemplaza; `agregar` solo si no hay ninguna. Una propuesta `agregar` sobre un tema ya cubierto suele ser una capa mal atribuida: el fallo no era que faltaba la regla, era que otra regla decía otra cosa.
6. **[DET]** Guardá en `skills/<skill>/mejoras.md`: una fila por criterio fallido. Si ya existe esa fila, sumale una muestra; a las 3 muestras marcala `⚠ reincidente` y, si pasa alguno de los tres tests de abajo, reescribila como gate.

## Atribuir la capa
Un fallo se ve en el output del skill, pero casi nunca nace ahí. Lo que gobierna una corrida, de arriba hacia abajo: (1) las instrucciones globales del usuario, (2) el `CLAUDE.md` de la carpeta o proyecto, (3) las preferencias y doctrina que el skill cita, (4) el skill orquestador que lo invocó, si hubo, (5) el `SKILL.md` evaluado, (6) sus archivos de detalle. **Test, en este orden; el primero que da verdadero manda:**
1. ¿Hay una línea de las capas 1-4 que el output **siguió** y que produjo el fallo? Esa capa es la dueña: el skill obedeció, el problema es lo que le dijeron.
2. ¿El skill **citó como fuente** una línea de esas capas que estaba incompleta o mal? Esa capa es la dueña. La fuente incompleta es la culpable, no quien la citó.
3. Si ninguna, la dueña es el skill evaluado. También cuando el skill **contradijo** una capa de arriba: la de arriba está bien y el worker la pisó.

**Guarda anti-zafe:** subir de capa exige la **línea textual** de la capa culpable (`cita_capa`). Sin cita, la propuesta se queda en el skill evaluado. Un run donde todas las propuestas salen hacia arriba es sospechoso, no un hallazgo. La fila igual se guarda en el `mejoras.md` del skill evaluado, con el archivo de la capa dueña y la cita en la propuesta: vos decidís si la aplicás ahí.

## Escalada a gate (a las 3 muestras)
Tres veces el mismo fallo prueba que una línea más de prosa no lo va a arreglar: una invariante que ningún script chequea no es una regla, es una intención. Reescribí la propuesta como gate (un chequeo que corta antes de la acción irreversible, con exit ≠ 0) **solo si el criterio cumple al menos uno de estos tests**: (a) el fallo **llega a un tercero** (mail, reporte, post, cliente), (b) toca **plata o producción**, (c) ya falló antes con consecuencia registrada. Si no cumple ninguno, queda como prosa con su `⚠`: no todo merece un gate. Molde: `⚠ reincidente · gate: <qué invariante chequea>, script <path sugerido>, corre en el paso N, exit ≠ 0 corta antes de <la acción>`. Proponés el gate; no escribís el script.

## Output esperado
```
## Eval de <skill>
- Criterios evaluados: N · Fallidos: M
- Propuestas: K (nuevas / repetidas) · Reincidentes ⚠: <lista o "ninguno">
Archivo actualizado: skills/<skill>/mejoras.md
```

## Reglas duras
1. Solo propone, NUNCA aplica. Prohibido tocar el SKILL.md evaluado o el output.
2. Una sola pasada por corrida (sin loops).
3. Evidencia siempre con cita textual del output.
4. Rúbrica vacía → no inventes criterios: proponé agregarlos.
5. La propuesta va a la capa que ORIGINÓ el fallo, no a la que lo mostró; sin cita textual de la línea culpable, se queda en el skill evaluado.
6. Editar antes que agregar.

## Señales de que lo hiciste bien
- Cada criterio del SKILL.md tiene un veredicto (sí/no/n.a.) con una cita que lo prueba.
- Cada propuesta apunta a UNA sección concreta, no a un "mejoralo", y dice qué capa originó el fallo (con cita si no es el skill evaluado).
- Si una reincidente (3 muestras) cumple alguno de los tres tests, quedó reescrita como gate.
- `mejoras.md` quedó con las filas nuevas o las muestras sumadas.
- No tocaste el skill ni su output.
