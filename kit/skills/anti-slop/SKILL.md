---
name: anti-slop
description: >
  Limpia un texto del "olor a IA" en una sola pasada. Usalo cuando digas
  "pasalo por anti-slop", "limpiá este texto", "esto suena a IA", "sacale el slop",
  "revisá esto antes de mandarlo", "no me convence cómo quedó". Ideal para textos
  de 300 palabras o más. No cambia lo que decís, saca lo que sobra.
---

# anti-slop: sacarle el olor a IA a un texto

Una pasada de higiene. No reescribís el mensaje ni la voz: sacás los tics que delatan que lo escribió una máquina. **Una sola pasada, sin loops.**

## Las 12 reglas

Las reglas detectan por forma: buscan una construcción. Después van el grep mecánico y los tres tests de sustancia, y todo pasa por el umbral del racimo antes de reportar.

### 1. "No es X, es Y" (el tell número uno)
El patrón "no es X, es Y" / "no se trata de X sino de Y" / "menos X, más Y" es la muletilla más común de los LLM. Borrá la mitad negada y dejá solo la afirmación directa.
- Mal: "No es un problema de productividad, es de atención." → Bien: "El cuello de botella es la atención."
- Está OK contrastar solo para corregir un dato concreto: "La reunión es el martes, no el jueves."
- **Una pieza no abre definiendo lo que NO es.** Abrí por lo que la cosa es y para qué sirve. Mal: "No hacés prospección: los leads los generamos nosotros." Bien: "Los leads los generamos nosotros. Cada persona que te llega escribió primero." Revisá siempre las dos primeras oraciones aparte: ahí es donde más se cuela.
- **Dos formas que no niegan nada y por eso se escapan.** (a) Falsa concesión: "Si bien X es impresionante, Y sigue siendo un desafío." (b) Reframe participial: "Visto así, …", "Mirado en perspectiva, …", "En el fondo, …". Test para las dos: tapá la primera mitad; si la segunda se sostiene sola, la primera era andamio. Una concesión que pesa de verdad (nombra un costo real y la segunda mitad no se sostiene sin ella) no es falsa.
- **Se cuela sobre todo al corregir.** Con la cabeza en el hallazgo que estás arreglando, la forma "A, no B" aparece sola. Releé tu propia reescritura buscando reframes nuevos.

### 2. Verbos metafóricos donde no hacen falta
destilar, anclar, desempacar, cristalizar, potenciar, tejer, forjar, catalizar, sembrar. (En inglés: distill, unlock, leverage, harness, delve.) Cambialos por verbos planos: explicar, mostrar, sacar, juntar, reducir, definir, comparar.

### 3. Puffery y falsa profundidad
"un punto de inflexión clave", "marcando una evolución importante", "sentando las bases para", y participios decorativos al final ("subrayando su importancia", "reflejando tendencias más amplias"). Decí el hecho con números y dejá que el lector mida el peso.
- Mal: "Creció mucho, marcando un hito clave." → Bien: "Creció 40%: de 200 a 280 clientes."

### 4. Vocabulario muerto
robusto, escalable (fuera de contexto técnico), holístico, sinérgico, innovador, disruptivo, transformador, sin fricción, intuitivo, empoderar, visionario. Si hay una palabra más simple que dice lo mismo, usala.

### 5. Meta-señalización (el tic de "anunciar lo que vas a decir")
Frases que narran el acto de hablar en vez de hablar: "te tiro la pregunta directa", "sin más rodeos", "te dejo planteado", "vale la pena destacar que", "es importante notar que". Sacalas: arrancá directo con la idea.
- Mal: "Sin más rodeos, el problema es la retención." → Bien: "El problema es la retención."
- **También anuncian honestidad o lo obvio:** "te lo cuento derecho", "honestamente", "obviamente", "no hace falta decir que".
- **Y el anuncio con dos puntos.** Un sustantivo suelto antes de los dos puntos que solo avisa que viene algo importante: "El problema: nadie llena el form." → "Nadie llena el form." No se marcan los dos puntos que abren una lista, definen un término, explican lo anterior o completan un verbo. Test: si al sacar los dos puntos y lo que va antes el resto se sostiene solo, era anuncio; si queda un verbo colgado o una definición sin definido, no lo era.
- Un título seguido de una oración que repite lo que el título ya dijo ("## Velocidad" + "La velocidad importa."): borrá esa oración.

### 6. Dialecto ajeno
Los modelos tiran al español neutro o mexicano y eso canta como ajeno en quien escribe en otra variante (se cuela sobre todo al levantar frases de otra fuente). Respetá el dialecto del usuario, el de su perfil de voz. Para un rioplatense, por ejemplo: "en junta" (→ "en la reunión", "cuando nos juntemos"; el verbo "juntarse" sí va), "platicar", "ahorita", "checar", "rentar", "carro", y españolismos como "vale", "tío", "guay", "coger" por agarrar. No autocensures lo neutro que anda bien ("reunión", "charlar", "auto", "ahora"); ante la duda, marcalo en Notas en vez de cambiarlo.

### 7. Capa de servicio
El texto pide o entrega algo y el modelo le suma amabilidad que no aporta y suele ser falsa.
- **Utilidad inventada:** "los pongo en copia por si necesitás coordinar algo con ellos", cuando no hay nada que coordinar. Si no podés nombrar el caso concreto en que el otro la usaría, es inventada.
- **Promesas absolutas:** "nunca más", "y listo", "en dos minutos y no lo pensás más". Suenan a venta y nadie las cumple.
- **Andamiaje de más:** ofrecer una alternativa está bien; explicar cómo se coordinaría o detallar cada paso de algo que el otro resuelve solo, no. Mal: "Y si te queda más cómodo lo hacemos juntos por teléfono, avisame cuándo podés y te llamo." Bien: "Si te queda más cómodo lo vemos por teléfono, avisame."
- **Explicar el beneficio propio del pedido** en vez de decir qué destraba: "es un minuto tuyo" es una preferencia; "nos permite entregarte el informe antes del cierre del jueves" es una razón.
- **La persona asistente filtrada:** "¿Querés que profundice?", "Avisame si necesitás algo más", "Espero que te sirva", "¡Por supuesto!" al abrir. Le hablan a quien pidió el texto, no al destinatario. Se borran enteras, no se reescriben. Excepción: la frase entre comillas que es lo que *dice la máquina* y ese es el chiste de la pieza.
- No te pases: la regla no dice "no ofrezcas ayuda" ni "escribí seco". Una línea de ofrecimiento va bien; lo que sobra es el andamio alrededor, y tratar al lector como si no pudiera arreglárselas solo es peor que quedarse corto.

### 8. Forma ampulosa
Cuando hay una palabra simple y una pomposa que significan lo mismo, el modelo agarra la pomposa.
- **Pares:** utilizó → usó · con el fin de, a los efectos de → para · el hecho de que → que · realizó, llevó a cabo → hizo · falleció → murió · en el marco de → en · en virtud de, debido a que → por.
- **Cópula evitada:** "se erige como", "se posiciona como", "funge como", "cuenta con", "constituye", "representa" → "es" o "tiene". Un verbo más específico va solo si agrega información ("la app *reemplaza* la planilla" dice más que "es el reemplazo").

### 9. Simetría de fórmula
La simetría perfecta es el tell: los trade-offs reales son asimétricos.
- **Regla de tres** que no son tres cosas reales ("rápido, eficiente y confiable"). Si son tres, van tres; lo que se caza es agregar o sacar un ítem para cerrar el ritmo.
- **Anáfora en serie:** tres o más oraciones seguidas que abren igual.
- **Variación elegante:** rotar sinónimos para el mismo referente ("el sistema… la plataforma… la herramienta"). Se varía con un pronombre, nunca con un sinónimo: un referente, un nombre.
- **Tres excepciones que no se marcan:** (1) una tríada cuyo tercer elemento rompe la forma de los otros dos ("es plana, aburrida, y por momentos ni tiene sentido"); (2) un pronombre o artículo repetido al abrir los ítems de una lista; (3) la escalada deliberada del giro en una pieza pública pensada para eso (un post con frases cortas que abren igual a propósito). En mails, reportes y briefs la regla corre entera.

### 10. Vaguedad con cara de dato
Suena a información y no se puede verificar.
- **Atribución vaga:** "según especialistas", "los estudios muestran", "varias fuentes coinciden" cuando es una sola. Nombrá la fuente con su fecha o borrá la afirmación; no hay tercera opción.
- **Conexión vaga:** "estuvo vinculado a", "participó del proceso de" → afirmá el hecho ("maneja los anuncios").
- **Hedging apilado:** "podría potencialmente", "puede llegar a eventualmente". Queda un solo calificador, el que conserva la incertidumbre real.
- **Disclaimer de corte:** "hasta donde figura en las fuentes disponibles, probablemente…" y después especula. Si el dato no está, decí que no está y pará ahí.

### 11. Estructura de fórmula
Las reglas anteriores miran la oración; esta mira la forma del documento.
- **Bullets sin verbo:** cinco o más ítems adjetivo + sustantivo que no afirman nada ("Seguimiento confiable · Ruteo optimizado"). No aplica a changelogs, listas de tareas, de parámetros ni de ingredientes.
- **Uniformidad de oración:** todas del mismo largo, sin una corta que corte el ritmo. Se chequea leyéndolo en voz alta.
- **Negrita como tic:** la misma palabra en negrita cada vez que aparece. La negrita que marca el dato que importa en un bloque está bien.
- **Cierre de desafíos y futuro:** "Pese a estos avances, enfrenta desafíos de cara al futuro." Sin un pendiente concreto con nombre, el texto termina en el último hecho.
- **Pregunta retórica de transición:** "¿Y esto qué significa? Significa que…" cuando sirve para pasar de una sección a otra.

### 12. Jerarquía y procedencia
Mira la pieza larga o visual, no la oración.
- **Un destacado por bloque, como máximo:** una cifra grande, una frase o un hito. Si todo grita, nada se escucha.
- **Procedencia marcada:** lo que salió de buscar afuera se distingue a simple vista de lo propio, y la pieza cierra con las referencias y sus links.

## El grep mecánico (antes de las reglas, no se discute)
Buscá en el texto, literal, restos de copiar y pegar output de un modelo sin limpiarlo: `utm_source=chatgpt.com`, `utm_source=openai`, `referrer=grok.com`, `oaicite`, `citeturn`, `【`, `[cite:`, `attributableIndex`, y placeholders sin completar (`[Tu nombre]`, `[Nombre del cliente]`, `2025-XX-XX`). Cero criterio: si está, se saca, sin preguntar. Es lo más barato de chequear y lo más caro si se escapa en algo que va a un cliente.

## Los tres tests de sustancia
Las reglas miran la forma; estos miran el significado. Corren **después**, sobre lo que las reglas dejaron pasar, y obligan a dejar un artefacto que otro puede releer y discutir.

| Test | La operación | Qué dejás en el output | Hay defecto cuando |
|---|---|---|---|
| **Borrado** | Cortá el fragmento y nombrá qué se perdió | El fragmento cortado + la pérdida | La pérdida es "nada" |
| **Inversión** | Negá la afirmación entera y escribí la negación como oración publicable | La negación escrita | Nadie afirmaría la negación |
| **Extraño** | ¿Podría escribir esto alguien que nunca vio los datos? | El hecho específico que solo vos sabías | No podés nombrar ninguno |

- **Borrado.** "La app centraliza los pedidos, lo que resulta clave para la operación." Cortás la segunda mitad y no se pierde nada: se va.
- **Inversión.** "Este enfoque busca maximizar resultados." La negación sería "busca minimizar resultados": nadie la afirmaría, así que la original no excluye ningún estado del mundo. Una definición no cuenta: invierte a algo que nadie diría y no por eso es vacía.
- **Extraño.** "La tienda muestra resultados prometedores" lo escribe cualquiera; "la tienda vendió 14 mesas en marzo, 3 más que en febrero" solo lo escribe quien miró los datos. Genérico no es lo mismo que simple: "la reunión es el martes" es simple y específico.
- **Dónde corren.** En prosa que afirma (reporte, aviso, brief, propuesta, informe). En una pieza narrativa (post, mail de coordinación, escena) casi no discriminan y "Extraño" falla por construcción, porque esas piezas abren genérico a propósito: ahí corrélos solo sobre las frases de tesis, las que afirman una capacidad o un resultado.
- **La trampa:** negar una palabra en vez de la proposición ("no muy clave"), o cortar un fragmento y reescribir el resto para tapar el hueco. Si hacés eso, el test no corrió.
- **Un hallazgo de sustancia sin su artefacto no se reporta.** Son criterio ordenado, no medición.

## El umbral: la regla del racimo
Una señal suelta no es evidencia de nada, y editar por una sola es como se aplasta la voz. Contá señales después de la calibración de su propia regla (una tríada que pasa la excepción vale cero, no media señal):

| Señales independientes | Qué hacés |
|---|---|
| 0 | No reportás nada |
| 1 | La anotás en una lista aparte (`Para que mires`). **No tocás el texto** |
| 2 | La marcás y decís cuáles |
| 3 o más | Corregís |

- **Independiente = de reglas distintas.** El mismo verbo metafórico tres veces es una señal.
- **Dos hits en la misma oración son uno**, aunque sean de reglas distintas.
- El umbral de marcar y el de corregir son distintos a propósito: una señal suelta casi nunca justifica editar, pero entre las sueltas aparecen cosas groseras y el usuario quiere verlas para decidir él.
- Al cerrar, decí cuántas señales contaste y si el racimo daba para marcar o para corregir.
- El grep mecánico queda afuera del umbral: se saca siempre.

## El guion largo (em-dash)
El em-dash (—) metido por todos lados es marca típica de IA. En español, cambialo por coma, punto, dos puntos o paréntesis. En inglés es puntuación normal, dejalo. En texto bilingüe, juzgá por el idioma del bloque.

## El test único
> "¿Suena a algo que esta persona escribiría, o a una IA tratando de sonar humana?"

Si suena forzado, simplificá.

## Reglas de aplicación
- **Una sola pasada.** Si después sigue con slop, reescribí de cero. Los loops dan texto cada vez más estéril.
- **Prohibido el veredicto "cero cambios" sin evidencia.** Si la detección no marca nada, no alcanza con decir "está limpio": mostrá las 3 frases más cerca del límite de alguna regla y el motivo puntual por el que cada una se descartó. Un "todo bien" sin respaldo es cómodo de aceptar y no prueba que miraste el texto. Si el texto es tan corto que no da para 3 candidatas, decilo.
- **No sos el gate final.** Bajás el slop, no lo garantizás en cero. Después de tu pasada alguien relee el texto completo antes de mandarlo, y lo que quede se corrige a mano, nunca reinvocándote.
- **No toques la voz si el problema es la idea.** Si el texto es vago, no es slop: es que no hay un claim. Decilo en vez de pulir.
- **No sobre-corrijas.** No evites una palabra útil solo porque está en una lista. Si es la palabra exacta, va.

## Qué lee y escribe
- **Lee:** el texto que te pasan; si existe, `2. Áreas/yo/mi-estilo.md` (para no pisar la jerga ni la voz del usuario); y, si existe, `3. Recursos/anti-slop-writing.md` (listas negras y ejemplos antes/después de las reglas 1 a 5). Las reglas 6 a 12, el grep, los tests y el umbral viven acá, así que funcionás completo sin ese Recurso; con él afinás mejor las primeras cinco.
- **Escribe:** nada a archivos. Devolvés el texto limpio + el diff en el chat.

## Flujo
1. **[DET]** Leé el texto entero.
2. **[DET]** Corré el grep mecánico y sacá lo que aparezca.
3. **[LAT]** Revisá aparte las dos primeras oraciones (regla 1, apertura) y después marcá los problemas por regla (1 a 12 + el em-dash).
4. **[LAT]** Corré los tres tests de sustancia si el texto afirma cosas.
5. **[DET]** Aplicá el umbral del racimo: qué se corrige, qué se marca, qué se deja.
6. **[LAT]** Reescribí lo que cruzó el umbral: mismo mensaje, misma voz. Reglas de reescritura: reframe → borrá la mitad rechazada; falsa concesión o reframe participial → tapá la primera mitad y, si la segunda se sostiene sola, cortá la primera; forma ampulosa → el par simple; atribución o conexión vaga → fuente con fecha o afirmación directa, o cortá; hedging apilado → un solo calificador; persona asistente filtrada → borrá la frase entera.
7. **[LAT]** Releé el texto corregido completo: ¿sigue sonando a la voz original?, ¿quedó alguna oración rota?, ¿algún corte cambió el sentido?, ¿tu reescritura metió un reframe nuevo?
8. **[DET]** Entregá con el formato de abajo.

## Output esperado
```
## Versión corregida
{texto limpio}

## Cambios
| # | Antes | Después | Regla |
|---|---|---|---|

## Para que mires
Señales sueltas (1 sola en su pasaje). **No las toqué.** Decidís vos:
| # | Frase | Qué patrón es |
|---|---|---|

## Notas
- {lo que quedó a propósito y por qué, ej. "1 metáfora que pasa el test"}
- {señales contadas y si el racimo daba para marcar o para corregir}
```
- **Para que mires** va siempre que haya al menos una señal suelta, incluso cuando no cambiaste nada, y nunca mezclada con la tabla de cambios. Sin señales sueltas, se omite entera.
- Con una sola señal suelta el texto no está limpio: va este formato sin tabla de cambios y con esa sección.
- Cada hallazgo de los tres tests va con su artefacto (el fragmento cortado, la negación escrita, o la constancia de que no hay hecho nombrable).
- Si el texto tiene **cero** señales: devolvé `## Limpio ✅` con la tabla de las 3 frases más cerca del límite (frase, por qué se descartó). No inventes correcciones.

## Cuándo NO usar
- Textos de un par de líneas: no hace falta.
- Texto técnico, código o datos: ahí no hay slop que sacar.

## Si algo sale raro
| Situación | Qué hacer |
|---|---|
| Suena raro pero no hay patrón de la lista | Es ritmo, no slop: proponé 1-2 cortes, no inventes "correcciones". |
| Las correcciones aplastan la voz del usuario | Bajá la agresividad; preservá su jerga y sus cierres. |
| 30+ instancias en el texto | No edites oración por oración: decí "esto se rehace de cero, no se edita". |

## Señales de que lo hiciste bien (chequeo binario)
- [ ] 0 patrones "no es X, es Y" sin justificar, incluidas falsa concesión y reframe participial.
- [ ] 0 verbos metafóricos innecesarios y ≤1 metáfora en total.
- [ ] 0 puffery / falsa profundidad / meta-señalización (incluido el anuncio con dos puntos).
- [ ] 0 frases dirigidas a quien pidió el texto en vez de al destinatario (regla 7).
- [ ] 0 "utilizó / con el fin de / se erige como / cuenta con" (regla 8) y 0 atribuciones vagas sin fuente (regla 10).
- [ ] 0 artefactos de copy-paste ni placeholders sin completar (grep mecánico).
- [ ] Si el texto afirma cosas: los tres tests corridos, cada hallazgo con su artefacto.
- [ ] 0 em-dashes en texto en español.
- [ ] Mismo mensaje y misma voz; fue 1 pasada, no 10.
- [ ] Si no cambiaste nada, mostraste las 3 frases más cerca del límite.

## Modo sub-agente
Cuando otro skill te invoca vía `Agent` (por ejemplo `redactar` en un texto largo), el flujo es el mismo pero el output cambia: devolvé SOLO este JSON, sin narrativa.

```json
{
  "issues_count": 0,
  "issues": [
    { "antes": "...", "despues": "...", "regla": "Reframe | Verbo metafórico | Puffery | Vocab muerto | Meta-señalización | Dialecto | Capa de servicio | Forma ampulosa | Simetría de fórmula | Vaguedad | Estructura de fórmula | Jerarquía y procedencia | Artefacto de copy-paste | Borrado | Inversión | Extraño" }
  ],
  "texto_revisado": "...",
  "notas": "<1 línea si algo raro, vacío si ok>"
}
```
Input: `{ "texto": "...", "contexto": "...", "preservar_voz": true }`. Si el texto está limpio: `issues_count: 0`, `issues: []`, `texto_revisado` igual al original, y `notas` con las 3 frases más cerca del límite y por qué se descartaron.
