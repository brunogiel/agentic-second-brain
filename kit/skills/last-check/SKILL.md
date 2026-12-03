---
name: last-check
kind: orchestrator
description: >
  El último check antes de mandar una pieza terminada (un deck, un reporte, una página, un doc):
  un panel con tres revisores a la vez. anti-slop-grenade mira la forma (¿sirve al lector?),
  anti-slop mira las frases y verificar mira los datos. Si es una presentación, suma a Marie
  Kondo y a Jobs. Nadie escribe sobre tu original: la bajada llega como una tarjeta por cambio,
  y si la forma está equivocada, ofrece rearmar. Usalo cuando digas "último check", "last check",
  "revisá antes de mandar", "revisá esto antes de mandarlo", "pasalo por los tres". NO es para
  un mail o un WhatsApp corto (eso es `anti-slop` solo) ni para una pieza a medio hacer.
---

# last-check: tres revisores antes de mandar

Una pieza terminada tiene tres maneras de fallar: la forma (el lector no la entiende sin vos), las frases (suenan a máquina) y los datos (un número que no cierra). Cada falla la caza una skill distinta. Esta las corre juntas, en paralelo, como un preset de `panel`.

Es un preset de `panel`: usa su mecánica (subagentes en paralelo, mapa neutro, bajada, devolver la pelota) con revisores fijos en lugar de lentes que elegir.

## Rol

Orquestador (`kind: orchestrator`). El hilo principal anuncia, lanza, junta y baja; el trabajo de revisar lo hace cada subagente.
1. **Fino:** el hilo no revisa nada él mismo.
2. **Evalúa a los workers:** antes de presentar, chequea que cada retorno cite la pieza. El que volvió vago se re-tira una vez.
3. **Nadie pisa el original:** ningún revisor escribe sobre la pieza.

## Los tres revisores

| Revisor | Qué mira | Qué devuelve (≤250 palabras) | Modelo |
|---|---|---|---|
| `anti-slop-grenade` | La forma: ¿sirve para lo que el lector tiene que hacer? ¿La primera pantalla se sostiene sola? ¿La reenvía sin explicar? | Veredicto de forma + los 3 hallazgos más importantes, cada uno con su cita | Sonnet |
| `anti-slop` | Las frases | Los cambios con cita; solo marcá, sin reescribir la pieza | Sonnet |
| `verificar` (profundidad liviano) | Números, fechas, montos, citas | ✅ / ⚠ / ❌ por claim, con su fuente | Sonnet |

Si la pieza es una **presentación**, se suman dos personajes (lentes con cara; razonan con su criterio, no actúan la voz). Mismo formato de retorno de `panel` (FUNCIONA / FLOJO / EL CAMBIO):

- **Marie Kondo.** Mira el orden: cada cosa en un solo lugar. Caza duplicados, la misma idea dicha en dos slides, el dato que vive en dos lados. Pregunta por cada parte si cumple una función hoy; lo que no, se agradece y se saca. Modelo: Sonnet.
- **Steve Jobs.** Mira la narrativa y la simpleza: ¿cuál es la UNA idea? ¿Se cuenta como una historia con un antes y un después, o como una lista de features? Decir que no a mil cosas para que brille una. Cada palabra o slide que no empuja la idea central, afuera. Modelo: Sonnet.

Cuando entra `anti-slop-grenade`, la lente del Outsider queda afuera; cuando entra `anti-slop`, la del Editor. Hacen lo mismo con otra voz.

## Qué lee y qué escribe

- **Lee:** la pieza (path, texto pegado, o la última pieza terminada de la sesión) y, para el lector, lo que la conversación diga de quién la recibe.
- **Escribe:** nada sobre la pieza. El mapa y la bajada van al chat; las tarjetas, a `/brain-decide`.

## Flujo

### Paso 0 [LAT]: la pieza y el lector
Conseguí la pieza. Si no hay nada pegado, usá la última terminada de esta sesión; si no la podés ubicar con seguridad, pedí el path. Definí en una línea qué es, para quién y qué tiene que hacer el lector. Si es un mail o un WhatsApp corto, frená y mandala a `/brain-slop`.

### Paso 1 [DET]: modo directo
Este preset corre en modo directo: no hay lentes que proponer. Anunciá en una línea («Tiro el last-check: forma, frases y datos, más Kondo y Jobs porque es una presentación») y lanzá.

### Paso 2 [FANOUT]: los revisores en paralelo
Lanzá todos los subagentes en el MISMO mensaje (varias llamadas a `Agent` = paralelo). Cada uno recibe la pieza completa (o su path, para que la lea), el lector y el trabajo que tiene que hacer, y su instrucción. El subagente no ve la conversación: el prompt tiene que bastarse solo.

Cada revisor aplica su skill, solo marca y no escribe sobre la pieza:

- **anti-slop-grenade:** «Aplicá la skill `anti-slop-grenade` en modo marcar sobre {pieza}, para {lector}. Devolvé el veredicto de forma y los 3 hallazgos más importantes, cada uno con la cita de la pieza. Máximo 250 palabras.» Si corrés como el comando `/brain-lastcheck`, su cuerpo viaja al final, después de la línea `---`; si no, leelo en `~/.claude/skills/brain-coach/kit/skills/anti-slop-grenade/SKILL.md`. Pasáselo al subagente tal cual.
- **anti-slop:** «Aplicá las reglas de `anti-slop`; solo marcá: listá los cambios con la cita de la frase, sin reescribir la pieza. Máximo 250 palabras.» Las reglas están en `~/.claude/skills/brain-coach/kit/skills/anti-slop/SKILL.md` (instalación en Code); si ese archivo no está, aplicá `/brain-slop`.
- **verificar:** «Aplicá `verificar` en profundidad liviano sobre {pieza}: extraé los claims (números, fechas, montos, citas) y devolvé ✅ / ⚠ / ❌ por cada uno, con su fuente. Máximo 250 palabras.» Las reglas están en `~/.claude/skills/brain-coach/kit/skills/verificar/SKILL.md`; si ese archivo no está, aplicá `/brain-verify`. Un subagente no lanza otros: chequea los claims él solo. Si la pieza tiene más de 5 claims pesados, el hilo principal corre aparte el fan-out de `/brain-verify` y suma el resultado al mapa.
- **Kondo y Jobs** (solo presentación): «Sos un reviewer con UNA lente: {descripción del personaje}. Revisá {pieza} solo desde ese ángulo y citá la pieza entre comillas. Devolvé, en máximo 250 palabras: FUNCIONA (1-3 bullets con cita), FLOJO (2-4 bullets con cita y por qué) y EL CAMBIO (la única cosa que cambiarías).»

### Paso 3 [DET]: evaluar los retornos
Un retorno que no cita la pieza o que sirve para cualquier texto se re-tira UNA vez con un prompt más afilado. Si vuelve vago de nuevo, se descarta y se anota. Si quedan menos de 2 revisores válidos, frená y avisá.

### Paso 4: el mapa
Un bloque por revisor, con lo que trajo y sus citas. Al final, dos líneas: dónde coinciden (con la cuenta cruda, «lo marcaron N de M») y dónde se contradicen. El mapa es neutro: sin lenguaje de recomendación.

### Paso 5 [LAT]: la bajada, a `/brain-decide`
Separada del mapa con `---`. Es una lectura para arrancar, no un veredicto. Dos partes:

- **Propuesta** (1-3 líneas): qué harías con esto leyendo el mapa entero.
- **Una tarjeta por cambio**, publicada con `/brain-decide`: cada cambio con su cita, su antes y después, y la recomendación. El usuario marca Va / No va por tarjeta y se aplica solo lo marcado.

Si `anti-slop-grenade` dio **«forma equivocada»**, sumá la tarjeta «Rearmar como {forma}». Con Va, corré `anti-slop-grenade` en modo **rearmar**: una versión nueva al lado de la original, nunca encima. Un deck va a `/brain-deck` desde la etapa de estructura, con la forma elegida como dato.

### Paso 6 [DET]: devolver la pelota
Cerrá con la firma del panel:
> **Ahora vos:** la bajada es una lectura, no una orden. ¿Qué te resuena? ¿Qué cambiás y qué dejás igual aunque un revisor lo haya marcado?

## Reglas duras

1. **Nadie escribe sobre el original.** Ni un revisor, ni el hilo principal. Los cambios se aplican después, con el Va del usuario, y la versión rearmada va al lado.
2. **Mail o WhatsApp corto: no.** Va a `/brain-slop`.
3. **Marcar, no reescribir.** Cada revisor cita y propone; no entrega una pieza nueva.
4. **Lo que no se pudo validar se dice.** Un ⚠ de `verificar` no se redondea a ✅.

## Señales de que lo hiciste bien
- [ ] Se anunció el preset en una línea y los revisores salieron en paralelo, en un solo mensaje.
- [ ] Si era una presentación, entraron Kondo y Jobs; si no, no.
- [ ] Cada retorno citó la pieza y no pasó de ~250 palabras.
- [ ] El mapa quedó neutro y la bajada salió en tarjetas, una por cambio.
- [ ] Si la forma era equivocada, hubo una tarjeta «Rearmar como {forma}».
- [ ] La pieza original quedó intacta.
