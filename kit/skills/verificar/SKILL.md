---
name: verificar
description: >
  Verifica un output contra lo que pediste y fact-checkea sus datos (números, fechas,
  citas, referencias, claims de "ya está deployado/mandado"). Sirve para el output de
  cualquier skill o de cualquier laburo. Usalo cuando digas "verificá esto", "chequeá
  que hiciste lo que pedí", "validá los datos / los números / las citas", "fact-check
  esto", "¿esto es real?", "revisá antes de mandar". Es el gate del ENTREGABLE (mandar
  o no mandar), distinto de evaluar-skill (que mejora el SKILL en el tiempo).
---

# verificar — el gate del entregable

## Qué es
La IA es brillante en lo medible y mentirosa confiada en lo contextual: te tira un número, una cita o un "ya lo deployé" con total seguridad aunque esté mal. La única palanca real no es pedirle "hacelo mejor", es **verificar**. Esto agarra un output y, antes de darlo por bueno, chequea dos cosas: que cumpla lo que pediste, y que sus datos sean reales (contra la fuente, no contra la memoria del modelo). Un feedback loop así sube fuerte la calidad del resultado.

Verifica, no reescribe. El arreglo lo hacés después, con el veredicto en mano.

## Cuándo SÍ / Cuándo NO
- **SÍ:** un entregable multi-paso o con datos duros (números, montos, fechas, citas, referencias, claims de estado) que no querés mandar mal.
- **NO:** un texto interno corto sin datos duros que obviamente cumple el pedido (no hace falta); querés mejorar el SKILL, no el entregable → `evaluar-skill`; querés decidir entre opciones → `council`; querés varias lentes sobre algo → `panel`; sacar olor a IA de un texto → `anti-slop`.

## Las 3 movidas (de qué se trata verificar bien)
1. **Criterios arriba de todo.** Antes de juzgar, decí qué es "bueno" acá. Si el pedido no lo dejaba claro y eso cambia el veredicto, preguntá una sola cosa puntual.
2. **Segunda mirada con otra IA como crítico.** Si tu runtime deja lanzar subagentes, abrí uno con un **modelo distinto** al que produjo el output (otra "biblioteca", otros sesgos) para que lo critique en paralelo. Si no, hacé vos esa pasada crítica, leyendo el output como si lo hubiera hecho otro.
3. **Señal externa.** No le creas al output sobre el estado del mundo: chequealo. "Se deployó" → pegale al sistema. Reporte periódico → comparalo contra un histórico. Dato de un sistema propio → consultá la fuente.

## Qué lee y escribe
- **Lee:** el output a verificar (path a archivo, texto pegado, o "lo último de esta sesión") + las fuentes contra las que valida (la web, el doc fuente, el sistema, un histórico).
- **Parámetro opcional `spec`:** el path al spec del entregable (lo escribe el skill `spec`). Si viene, manda: sus `Rn` son los criterios y su sección Verificación son los pasos. No reconstruís nada.
- **Escribe:** nada a archivos. Devuelve el veredicto en el chat. (No acumula estado: correrlo de nuevo sobre lo mismo da el mismo veredicto.)

## Flujo
1. **[LAT]** Calibrá profundidad. **Full** (con fact-check) si hay datos que no pueden estar mal o va a un tercero. **Liviano** (solo cumple-pedido + claims obvios) si es texto interno sin datos duros.
2. **[LAT]** ¿Hay spec? Buscá un `specs/<slug>.md` del skill `spec` (o pedilo si el entregable suena a que debería tener uno). Si hay, no reconstruyas nada: recorré los `Rn` uno por uno y citalos por número en el veredicto. Un `SUPUESTO:` abierto en el spec se reporta como ⚠, nunca como ✅.
   Si no hay spec, reconstruí en 1-2 líneas qué se pidió y qué es "bueno" acá. Si era vago en criterio o gusto y eso mueve el veredicto, preguntá una sola cosa. Y avisalo en el veredicto: "criterios derivados por mí, no fijados antes". Quien produjo el output no puede fijar en silencio la vara que lo juzga. Si el entregable va a un tercero y se va a repetir, sugerí correr `spec` la próxima.
3. **[LAT]** Chequeá que el output cumpla: cobertura (¿hizo todo?), formato (¿el shape pedido?), scope (¿se fue o se quedó corto?). Citá el output al marcar gaps.
4. **[LAT]** (full) Extraé todos los claims verificables: números, montos, %, fechas, nombres propios, citas textuales, referencias a docs o fuentes, afirmaciones de estado. Validá cada uno contra su fuente (subagentes en paralelo si el runtime los tiene; uno con modelo distinto como crítico). Cada claim vuelve ✅ validado / ⚠ no pude validar / ❌ falso, con la fuente.
   Regla del crítico: un hallazgo sin escenario de falla concreto ("si pasa X, entonces Y se rompe") es una opinión. Va rotulado como opinión en la línea de segunda mirada y no mueve el veredicto global. "Crítico: sin hallazgos" es un resultado válido; no lo vuelvas a tirar hasta conseguir uno.
5. **[LAT]** (full) Donde el output afirme un estado del mundo, chequealo de verdad (sistema, histórico, fuente), no le creas.
6. **[DET]** Si el output vino de un skill y querés además afinarlo a futuro, pasáselo a `evaluar-skill` (eso va a las propuestas del skill, no al veredicto de acá).
7. **[DET]** Veredicto global = el PEOR de los individuales. Un ❌ en un dato duro tira el global a ❌.

## Output esperado
```
## 🎯 Verificación

Veredicto: ✅ listo / ⚠ revisá esto / ❌ no mandes
Criterios: del spec (Rn) / derivados por mí, no fijados antes

Cumple el pedido: sí / parcial / no — <qué falta o se fue de scope>

Datos chequeados (full):
| Dato | Veredicto | Fuente |
|---|---|---|
| ... | ✅/⚠/❌ | ... |

Segunda mirada: <1-2 líneas de lo que marcó el crítico>
No pude validar: <lista honesta, o "nada">
Si querés, lo arreglo: <acciones concretas, solo si hay ❌/⚠>
```

## Reglas duras
1. Verifica, NO reescribe. El fix es otro turno.
2. Honestidad sobre el ⚠: lo que no se pudo validar es ⚠, nunca ✅ "por las dudas". El valor del skill es no mentir.
3. Citas textuales del output y de la fuente. Nada de "parece correcto".
4. El veredicto global es el peor individual: no promedia ni redondea para arriba.
5. No acumula: cada corrida es independiente.

## Señales de que lo hiciste bien
- Cada dato verificable tiene veredicto ✅/⚠/❌ con su fuente citada.
- Lo que no se pudo validar quedó como ⚠ explícito, no inflado a ✅.
- Hubo una segunda mirada crítica (otro modelo si se pudo, si no una pasada propia), y sus opiniones sin escenario de falla no movieron el veredicto.
- Si no había spec, el veredicto dice que los criterios los derivaste vos.
- El veredicto global es el peor de los individuales.
- Cero em-dashes en el texto en español.
