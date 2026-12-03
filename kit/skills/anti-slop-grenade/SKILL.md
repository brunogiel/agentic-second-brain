---
name: anti-slop-grenade
description: >
  Lee una pieza terminada como la persona que la recibe, sin el contexto de la charla.
  Dice si la forma sirve para lo que ese lector tiene que hacer (decidir, ponerse al día,
  seguir algo, aprender, decir que sí, usar, consultar), si la primera pantalla se sostiene
  sola y si la puede reenviar sin explicar nada. Por default marca; en modo rearmar propone
  la pieza en la forma correcta. Usala cuando digas "pasalo por grenade", "¿esto se
  entiende sin mí?", "¿lo entiende alguien que no estuvo?", "¿lo puede reenviar?", "¿qué
  forma tendría que tener esto?", "bajalo a una página de decisión", "rearmalo para que lo
  entienda X". Es uno de los tres revisores de `/brain-lastcheck`. NO limpia frases (eso es
  `anti-slop`), NO chequea datos (eso es `verificar`) y NO arma una pieza desde cero.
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
