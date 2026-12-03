---
description: El último check antes de mandar una pieza terminada (deck, reporte, página, doc). Tres revisores a la vez, forma, frases y datos, y una tarjeta por cambio. Usalo cuando digas "último check", "last check", "revisá antes de mandar". No es para un mail o WhatsApp corto.
---

Pasá por el last-check la pieza que te den ($ARGUMENTS, o la última pieza terminada de esta conversación). Seguí esto:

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

---

# anti-slop-grenade

Una pieza que entiende quien la armó no es una pieza que entiende quien la recibe. El que la armó
estuvo en la charla: sabe qué se decidió, qué número importa y qué se espera. El que la recibe solo
tiene la página. Esta skill lee la pieza **como ese lector**, con cero contexto, y dice qué le falta.

Toma de la idea de Ruben Hassid (repo grenade) el criterio: la forma según el trabajo del lector, la
prueba en frío y las señales de página. Deja afuera su estética.

## Qué lee y qué escribe

- **Lee:** la pieza (PPT, PDF, HTML, página, reporte, doc largo) y quién la recibe.
- **Escribe:** nada en modo `marcar`. En modo `rearmar`, una versión nueva **al lado** de la original
  (`-v2`), nunca encima, y solo después de mostrarla.

## Parámetros

| Parámetro | Default | Qué es |
|---|---|---|
| `PIEZA` | lo último que se armó en la sesión | path, texto pegado o link |
| `LECTOR` | se infiere de la conversación | quién la recibe y qué sabe de antes |
| `MODO` | `marcar` | `marcar` devuelve hallazgos. `rearmar` además propone la pieza en la forma correcta |

Si el lector no se puede inferir, preguntá con selector las tres preguntas del Paso 1, y nada más.

## Flujo

### Paso 1 [LAT]: las tres preguntas del lector

1. ¿Quién lo lee y qué sabe de antes? Asumí que nada.
2. ¿Qué tiene que hacer después? Decidir, ponerse al día, seguir algo, aprender, decir que sí, usarlo
   o consultarlo.
3. ¿Lo lee una vez o vuelve a él?

**Una pieza puede tener dos trabajos.** Un deck que se presenta en vivo y después queda como link sirve
para «decir que sí» en la sala y para «consultarlo» solo. Nombrá los dos, juzgá la forma contra el que
queda cuando quien la presentó ya no está, y decí qué capa le falta para ese.

**Se juzga lo que recibe el lector.** Si hay dos versiones (HTML y PDF), la que se manda o se reenvía. Un
video, un link o un desplegable que solo anda en una versión se marca en la otra, no se da por roto.

**Si la pieza entra en un mensaje de 5 líneas, decilo:** el hallazgo es que no hacía falta una pieza.

### Paso 2 [LAT]: la forma según el trabajo

El trabajo del lector elige la forma, y la forma elige el layout. Un reporte, una página de decisión y
una guía no comparten el mismo esqueleto.

| El lector tiene que… | Forma | Cómo se ve |
|---|---|---|
| **Decidir** (propuesta, brief, memo) | Página de decisión | Arriba el pedido y la fecha tope. Cada opción como card, lado a lado, la recomendada marcada. Costos como barras. Riesgos en lista corta |
| **Ponerse al día** (update semanal o mensual) | Reporte | Los 3 o 4 números que importan, cada uno con su cambio contra el período anterior. Un gráfico. Las decisiones que pedís como cards. Después, qué pasó |
| **Seguir algo** (tracker, dashboard) | Dashboard | Números arriba. Cada sección en su card. Estados como píldoras de color. Un gráfico por pregunta |
| **Aprender o seguir pasos** (guía, proceso, onboarding) | Guía paso a paso | Todos los pasos como camino arriba. Un paso por pantalla. Cada paso muestra lo que el lector va a ver y trae cada regla, monto y plazo que aplica |
| **Decir que sí** (pitch, plan para un grupo) | Slides | Una idea por slide: un visual grande y una oración. La última slide es el pedido |
| **Usarlo** (calculadora, planificador, checklist) | Herramienta | Entra en una pantalla. Datos a la izquierda, la respuesta grande a la derecha. Anda con datos de ejemplo desde el primer segundo |
| **Consultarlo** (machete, referencia) | Hoja de una página | Cards por tema, cada ítem una palabra clave en negrita y una línea. Advertencias en rojo |

Si el trabajo mezcla dos, manda el principal. **Si la pieza usa otra forma que la que pide el trabajo,
ese es el hallazgo principal**, por encima de todo lo demás.

Un mail o un WhatsApp no son formas de esta tabla: ahí alcanza `anti-slop` y la concisión de `verificar`.

### Paso 3 [LAT]: la prueba en frío

Leé como la persona del Paso 1, con cero contexto. Cada pregunta con «no» es un hallazgo:

1. **Tapá los párrafos.** ¿Los visuales solos cuentan la historia?
2. **Solo la primera pantalla.** En un deck: las primeras 2 a 4 slides. En un doc: los primeros 3 renglones.
   ¿Se sabe qué es, el punto, las 2 o 3 razones y qué hacer?
3. **Arriba dice qué es, de quién, para quién y la fecha.** ¿El pedido se ve: qué, para cuándo y cómo
   contesta? ¿Aparece una sola vez?
4. **Cada título es una oración normal que dice el punto.** «4 candidatos sin fecha de entrevista»,
   no «En espera».
5. **Cada número dice contra qué se compara** («+12 % contra septiembre»), aparece una sola vez y los
   totales suman.
6. **Está cada detalle para actuar sin preguntar:** montos, fechas, nombres, quién aprueba, excepciones.
7. **Se cortó, no se escondió.** Pasar texto a una pestaña o a un desplegable no es cortarlo. En piezas
   de escaneo: 4 secciones como máximo bajo la primera pantalla, 5 ítems por card, 1 tabla.
8. **Nada se sale de su caja** a 1440 y a 400 px (solo HTML). En PDF o deck no aplica: se saltea y se dice.
9. **¿La puede reenviar a su jefe sin explicar nada?**

### Paso 4 [LAT]: señales de página

Además de lo que delata una pieza hecha por IA a primera vista (cards idénticas apiladas, íconos
decorativos en lugar de contenido, gradientes sin función), estas. **Si el diseño lo impone la marca de
un cliente o una agencia** (su plantilla, su tipografía), las señales que vienen de esa plantilla no se marcan.

- Párrafos o viñetas donde un número, un gráfico o un diagrama lo mostraría.
- Un adorno que se hace pasar por dato: barras sin números, un ícono en lugar del dato, un botón que no
  hace nada.
- Más de 4 números peleando arriba.
- Una nota bajo cada número o cada título. Si la etiqueta necesita la nota, se cambia la etiqueta.
- La misma lista dos veces (un calendario y una tabla, cards y una tabla).
- Pelada: sin montos, reglas ni ejemplos, para que se vea limpia.
- Una pieza «arreglada» que se ve igual que la vieja: mismas secciones, mismo orden.

### Paso 5 [DET]: el output

Hoja de hallazgos: número, el problema en el título, la cita de la pieza, el fix. Cada hallazgo lleva su
peso: **cambia la forma**, **le falta al lector** o **pulido**, ordenados así. Un título que es etiqueta se
marca acá (es forma); una sigla sin definir también. Lo que es redacción de una frase queda para
`anti-slop`. Arriba de todo, el veredicto de forma:

- **Forma correcta.** Sin hallazgos, o con hasta 3 cambios chicos sugeridos.
- **Forma correcta, con fallas.** Se arreglan los hallazgos y se mantiene el layout.
- **Forma equivocada.** Va rearmada como {forma}. Se dice cuál y por qué en una línea.

## Modo rearmar [LAT]

Solo con `MODO: rearmar`, o cuando el usuario elige «rearmar» en la bajada de `/brain-lastcheck`.

1. **Cuánto cambiar.** Forma equivocada, o falla una pregunta del Paso 3: se rearma (es lo usual).
   Pasa todo salvo 1 o 2 cosas chicas: se arreglan esas y se mantiene el layout. Pasa todo: se dice, y
   no se cambia nada sin OK.
2. **Rearmar desde el lector, no desde la pieza vieja.** Volvé al Paso 1 como si la vieja no existiera.
   No copies sus secciones, su orden ni sus cajas.
3. **Cortar es el trabajo.** La nueva tiene la mitad de palabras o menos, contando lo que estaba en
   pestañas. Se queda cada dato que el lector necesita para actuar, y las razones a la vista.
4. **No agrega nada.** Ningún dato, número ni nombre que no estuviera. Cada número se chequea contra la
   pieza vieja: rearmar no puede volver falso un dato.
5. **Por medio:** un deck va a `/brain-deck` desde la etapa de estructura, con la forma elegida como
   dato. Una landing, un post o un HTML se rearman acá, siguiendo la forma del Paso 2.
6. **Se muestra antes de guardar.** La versión nueva va al lado, con sufijo `-v2`.

## Adentro de `/brain-lastcheck`

Cuando el panel la llama en el preset `last-check`, corre en modo `marcar` y devuelve, en 250 palabras
o menos: el veredicto de forma y los 3 hallazgos más importantes con su cita. Si el veredicto es
«forma equivocada», el panel suma a la bajada una card «Rearmar como {forma}».

## Qué NO es

- No limpia frases: eso es `anti-slop`.
- No chequea números, fechas ni citas contra su fuente: eso es `verificar`.
- No arma una pieza desde cero.
- No ordena carpetas ni archivos: eso es `declutter`.

## Output esperado

```
## Anti-slop grenade: {pieza} · para {lector}

**Forma:** {correcta | correcta, con fallas | equivocada → {forma}}. {una línea de por qué}

1. **{el problema}**
   La pieza dice: «{cita}»
   Fix: {qué cambia}
2. …
```

## Success metrics

- [ ] El lector y su trabajo están dichos antes de cualquier hallazgo.
- [ ] Hay veredicto de forma, y si es «equivocada» nombra la forma correcta.
- [ ] Cada hallazgo cita la pieza. Ninguno es «podría mejorarse».
- [ ] En modo rearmar: ningún dato nuevo, cada número chequeado contra la vieja, la original intacta.
