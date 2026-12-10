---
name: sprint
kind: orchestrator
description: >
  Toma varios specs aprobados y los construye en paralelo: una sesión propia con worktree por
  frente, cada una corriendo `construir` sobre su spec, coordinadas desde la conversación donde se
  dispara. Publica el tablero antes del primer frente, hace preflight de todos al largar, cuida la
  compuerta (choque de archivos, recursos compartidos, memoria), integra lo que queda listo, pide el
  OK de subida, limpia y cierra con registro y handoff. Usalo con "corré el sprint", "construí los
  specs aprobados en paralelo", "armá un sprint con estos specs", "largá estos tres frentes",
  "integrá los listos". NO es para un solo spec (eso es `construir`), ni para escribir el spec
  (eso es `/brain-spec`), ni para decidir entre opciones (eso es `/brain-council`).
---

# sprint — varios specs a la vez, un frente por sesión

## Rol

Orquestador: coordina N frentes y **no construye nada**. Es la conversación donde se dispara el
sprint. Lanza los frentes, vigila el tablero, integra, pide el OK de subida, limpia y reporta. La
primera línea de la corrida dice «Orquestador: este hilo».

**Lo que cablea:**

- **Cada frente:** una sesión propia, con worktree propio, que corre `construir` sobre su spec.
  Abrila con lo que tu herramienta ofrezca: otra sesión de Claude Code o un agente en segundo
  plano con aislamiento por worktree. Nunca el mismo working tree para dos frentes.
- **Git:** `/dev-integrar`, `/dev-mergear`, `/dev-limpiar`. Los frentes cierran con `/dev-listo`.
- **Specs:** `/brain-spec` los deja aprobados antes de entrar acá.
- **Lo que necesita al usuario:** una decisión por vez o, si son varias, `/brain-decide`.
- **Preflight y cierre:** `preflight` por frente al largar; `retro` sobre el sprint al terminar.

**Evals y log:** el gate de «listo» (más abajo) se re-chequea en el orquestador antes de
integrar: un frente que dice «listo» sin las tres condiciones vuelve a `review`. Al cerrar, el log
de máquina es el de `construir` con `variante: "sprint"` y la lista de frentes.

## Cuándo sí y cuándo no

Sí: dos o más specs aprobados, con archivos mayormente disjuntos, que querés avanzar al mismo
tiempo. No: un solo spec (es `construir`); specs que se pisan en las mismas pantallas y tablas
(se hacen en serie); trabajo sin spec con requisitos numerados.

## Entrada

1. Leé la carpeta del sprint (`<carpeta-del-sprint>/frentes/`) y tomá todo frente con
   `etapa: aprobado`.
2. Sumá cualquier spec que el usuario nombre en el mensaje.
3. Con 0 specs aprobados, decilo y terminá.

`<carpeta-del-sprint>` es `.construir/sprint/<nombre>/`, fuera de git (agregala a
`.git/info/exclude`). Pasala **con path absoluto** a cada frente: cada uno vive en otro worktree.

## El tablero: siempre, y antes del primer frente

Todo sprint tiene su tablero, publicado **antes** de lanzar el primer frente. El spec y su
explicación no lo reemplazan.

- **Una sola escritura por archivo.** Cada frente escribe solo `frentes/<slug>.json`. El
  orquestador escribe solo `tablero.md`, regenerado a partir de los JSON. Dos escritores sobre el
  mismo archivo se pisan.
- **`tablero.md`** es una tabla: frente · etapa (con emoji) · haciendo · intentos · PR · última
  señal. Un emoji por etapa:
  📝 spec · ✋ espera OK · 👍 aprobado · 🔨 construyendo · 🔍 review · 📦 listo · 🧪 integrado ·
  🚀 en prod · ⛔ bloqueado · 🗑️ descartado.
- **Archivado:** la fila se tacha y gana la marca «🗄️ archivado» solo cuando la conversación del
  frente ya se cerró. Estar en producción no alcanza. Un frente nunca se borra de la tabla.
- **Un `sprint.json`** con `id`, `inicio`, `fin`, `scope`, `retro`. Cada frente lleva el campo
  `sprint`. El tablero muestra los sprints abiertos (sin `fin`) y puede haber varios a la vez.
- **Gate de lanzamiento.** Antes de lanzar el primer frente, un mensaje propio con tres líneas:
  `Orquestador: este hilo` · `Ruta: <x> (fuente: …)` · `Tablero: <path>`. Sin ese mensaje no se
  lanza ningún frente.

**Los campos de `frentes/<slug>.json`:** `slug`, `sprint`, `etapa`, `haciendo`, `actualizado`
(siempre con la hora real del sistema, nunca de memoria), `repo`, `archivos`, `grande`,
`intentos`, `bloqueado`, `bloqueo`, `necesita_ok`, `decision`, `preflight`, `branch`, `sesion`,
`medicion`. Si el archivo no se puede escribir, el frente reporta el mismo JSON en su mensaje.

Los siete momentos en que un frente escribe su JSON: al arrancar · al aprobar el spec · al
empezar a construir · al pasar a review · al quedar `listo` · al pedir un OK o bloquearse · y **al
cerrar cada turno** (`haciendo` dice lo mismo que reporta).

## Ruta: a lo sumo una pregunta

La ruta sale de esta tabla, en este orden. Nunca se pregunta por frente ni con selector.

| Orden | Fuente | Ejemplo |
|---|---|---|
| 1 | Una regla del repo (su `CLAUDE.md` o su workflow) que fuerce una ruta | «este repo mergea directo con verde» |
| 2 | Ninguna: **una** sola pregunta al usuario con las rutas de `construir`, hecha una vez para todo el sprint | — |

El spec del kit no trae ruta (es agnóstico de la entrega). Si un spec igual la incluye, se puede
usar, pero nunca se exige.

**Gate:** la primera línea de la corrida dice `Ruta: <x> (fuente: repo / usuario / spec)`. Si hay
rutas distintas entre frentes, la línea las nombra por frente.

## Preflight de largada: siempre, antes de largar

Ningún sprint arranca sin preflight de **todos** sus frentes.

1. Al abrir cada frente, su primer trabajo es el skill `preflight`, **sin esperar turno ni
   compuerta**, aunque el sprint vaya en secuencia. En ese paso solo se chequea: nada de construir
   ni editar. El baseline pesado respeta «un gate pesado a la vez» y corre sobre una copia, nunca
   sobre el checkout vivo.
2. Cada frente escribe `preflight: {veredicto, fallas}` en su JSON y pide al usuario lo que dio
   PARK o STOP en ese momento, para que lo destrabe antes de que llegue su turno.
3. El primer frente recién construye cuando los JSON de todos tienen veredicto. Un frente en PARK
   o STOP no frena a los demás: queda `bloqueado` hasta resolver su falla.
4. Un frente que se suma con el sprint andando hace lo mismo antes de construir.
5. Antes de tocar producción, el frente repite el preflight.

**Gate:** la línea de lanzamiento de cada frente suma `· preflight: PASS | PARK <ítem> | STOP
<ítem>`. Sin veredicto, ese frente no construye.

## Declaración del frente

El orquestador arma la declaración de cada frente; el spec no la trae. Son cuatro datos:
`repo`, `archivos` (paths o globs, inferidos de las tareas del spec y de leer el repo), `grande`
(`sí`/`no`, criterio del orquestador) y `ruta` (ver la tabla de arriba). Los escribe en el JSON del
frente y en su brief, no en el spec, y convierte `sí`/`no` a booleano JSON. Si un spec ya trae una
declaración, se usa como punto de partida. Solo si el orquestador no puede determinar `archivos`,
pregunta al usuario; mientras tanto el JSON del frente queda `bloqueado: true` con
`bloqueo: "falta determinar archivos"`.

Un frente `grande` va detrás de un feature flag apagado por defecto. Si no llega a `listo` al
integrar, el batch sale sin él o con su flag apagado.

**Frente sin spec** (el usuario pide un hilo para explorar primero): arranca con un JSON mínimo
(`archivos: []`, `grande` provisorio) y su brief empieza por maquetas o spec más una decisión. Si
cambia una pantalla, la maqueta no se saltea aunque las preguntas ya estén contestadas. La
declaración se completa al aprobarse el spec, antes del build.

## Compuerta de arranque

Antes de lanzar cada frente, en este orden:

1. **Choque de archivos.** Cruzá los `archivos` declarados con los de todo frente en curso
   (`construyendo`, `review`). Con intersección, el frente espera. **Excepción:** un choque en un
   archivo de config compartido (`.env.example`, un `package.json`) no frena: se anota en los dos
   briefs («rebasá por bloques, no al final»).
2. **Recursos compartidos.** Un frente espera si comparte con uno en curso: la base de pruebas, un
   puerto de dev, un archivo de constantes compartido, o el orden de migraciones (dos frentes con
   migración nueva van **en serie**).
3. **Memoria.** Medí la presión de memoria (en macOS, `memory_pressure -Q`). Con memoria libre
   menor al 15 % o presión `warn`/`critical`, el frente espera y se re-mide en la próxima
   vigilancia. El «% libre» cuenta la memoria comprimida y engaña: mirá también la carga
   (`uptime`; arriba de 20 no se lanza). Cada brief con tests o base local lleva tres reglas: **un
   gate pesado a la vez** en toda la sesión (los agentes escriben, el frente corre), tests con
   **tope de 4 workers**, y la base local **se levanta, se usa y se apaga en el mismo tramo**.
4. **Choque de reglas.** Si dos frentes vivos tocan la misma tabla o la misma pantalla, leé los
   `Rn` de los dos specs. Si se contradicen, va una decisión al usuario antes de seguir. La
   compuerta de archivos no ve este choque: dos requisitos pueden contradecirse sin compartir ni
   un archivo.

**Gate:** el mensaje de lanzamiento lleva, por frente, la línea `<slug> · choque: ninguno |
<archivo> con <slug> · memoria: <libre %> · sesión: <modelo> · construye: <modelo>`. Sin esa
línea no se lanza.

Un frente que espera queda en su etapa con `haciendo: "en espera por <slug>"`. No hay tope fijo de
frentes: lo limita la compuerta. Un **choque no declarado** (aparece al rebasar o integrar): el
segundo en terminar rebasa sobre el primero, anota «rebasó sobre <slug>» en `haciendo` y el
orquestador avisa al usuario.

## Lanzar un frente

Cada frente es una sesión propia con worktree propio, **nunca un subagente del orquestador**. Si
un arreglo chico pedido en el chat igual corre como subagente, su prompt lleva el núcleo común
entero y su JSON en el tablero, como cualquier frente.

**El orquestador abre las sesiones él mismo, siempre.** Nunca le ofrece al usuario «abrilas vos»
ni le pasa prompts para pegar.

- **Modelo.** La sesión del frente orquesta su `construir` y hereda el modelo del orquestador. Los
  constructores y reviews pueden ir en un modelo más barato, según el brief. El mensaje de
  lanzamiento dice las dos cosas por frente.
- **Si abrir la sesión falla** (el turno viene de un evento, no de un mensaje del usuario, o la
  herramienta lo rechaza): una línea, «lo abro cuando me escribas», y el brief queda guardado con
  el frente en `abriendo`. No se reintenta en cada mensaje. Lo que pueda correr en paralelo se
  lanza **todo junto en el turno del usuario**, no «cuando cierre el anterior».
- **Quién escribe el JSON.** Después del lanzamiento, el JSON es del frente. El orquestador solo
  escribe los de frentes que todavía no lanzó.
- **Un OK al orquestador no es permiso de un frente para subir a producción.** O mergea el
  orquestador, o el usuario aprueba por el frente. Antes de decirle «no tenés que contestar», se
  confirma que el frente procede.
- **Corte de red.** Un frente que cierra el turno con un error de red no retoma solo: probá la
  red y mandale «retomá donde quedaste, relanzá solo los agentes que murieron».
- **Limpieza de worktrees y ramas:** nunca corre en paralelo con frentes que usan worktree. Un
  worktree recién cortado está «mergeado y limpio» y se borraría. Va al final.
- **Un cambio de base aplicado antes del merge** que emite un valor nuevo (un tipo, un estado)
  exige verificar cómo trata el código en producción ese valor desconocido.
- **Checkout viejo.** Un frente de solo lectura sobre el checkout del usuario compara primero
  contra `origin/main`: puede estar muy atrás. Si lo está, audita una copia de `main`.

Al lanzar, el orquestador anota en el JSON del frente: `sesion`, `branch`. El id de la sesión
orquestadora que va en cada brief se lee de la herramienta antes del primer lanzamiento, nunca de
memoria.

## El brief de cada frente

**El brief es el núcleo común entero más las reglas del repo.** Un archivo de briefs propio solo
**suma** reglas de la corrida: nunca reemplaza ni recorta puntos del núcleo. Los briefs con
núcleo recortado pierden medición, tablero, gate y tope de intentos.

```
Sos un frente del sprint {nombre}. Spec a cumplir: <path del spec>.
Carpeta del sprint (path absoluto): {carpeta}. Tu archivo es `frentes/{slug}.json`.
Orquestador: {id de la sesión orquestadora}.

1. Corré `construir` sobre ese spec con la ruta que fija el sprint. No publiques su seguimiento
   propio: el tablero lo reemplaza. Frente sin spec (auditoría, tests, limpieza): el punto 1 es la
   tarea del brief y su «listo cuando»; los puntos 2 a 12 van igual, sin recortar.
2. Escribí tu JSON en los siete momentos del tablero, siempre con `actualizado` de la hora real.
3. Gate de «listo»: review en subagentes paralelos sin críticos (recorriendo los `Rn`),
   `/brain-verify` en verde y tests verdes. Un crítico abierto te deja en `review`. Si el frente
   nace de un reporte del usuario, `/brain-verify` corre sobre ese caso exacto, además de los tests.
4. Tope de 3 intentos: contá `intentos` en tu JSON. El tercero fallido es `bloqueado: true` con
   motivo, y frenás.
5. Medición al cerrar: `modelo`, `agentes`, `minutos`, `tokens_k`, `rondas_review`, `hallazgos`,
   y `detalle` agente por agente `{rol, modelo, minutos, tokens_k, hallazgos, resultado}`, tu
   sesión incluida con rol «orquesta el frente». Todo sí/no va como booleano JSON.
6. Dos frentes con migración nueva van en serie: si el tuyo tiene una, avisá al orquestador antes
   de aplicarla.
7. Si chocás con otra rama al rebasar, rebasá sobre la rama del otro frente, anotá «rebasó sobre
   <slug>» en `haciendo` y avisá al orquestador.
8. El gate humano de `auditar-spec` se declara saltado: el spec ya viene aprobado. Si la
   auditoría da BLOQUEADO, pasás a `necesita_ok: true` con la pregunta.
9. Circuito de decisión: al pedir un OK, `decision` queda en `null`; antes de seguir con un
   `necesita_ok` pendiente, leé `decision`.
10. Todo lo que necesita al usuario se le pide en el momento en que lo marcás en tu JSON. Una
    acción suya que te bloquea (un DNS, un login, un pago, crear una credencial) es un bloqueo
    con el paso exacto que le toca hacer. Antes de pedir, preguntate: ¿le pido que elija, o que
    haga algo? Son dos pedidos distintos.
11. Si para probar apagás o prendés algo vivo (un cron, un flag), lo dejás como estaba al cerrar
    y lo anotás en `haciendo`.
12. Al pasar a `listo` (o a `en_prod`, si tu ruta mergea), avisá al orquestador con el hash.
    Preflight siempre: apenas abrís, sin esperar turno, corré `preflight` sobre tu frente, vaya o
    no por `construir`, y solo chequeá. Repetilo antes de tocar producción. PASS → seguís. PARK o
    STOP → `bloqueado` o `necesita_ok` con el ítem que falló, y se lo pedís al usuario.
```

El último punto existe porque los frentes sin spec (auditorías, arreglos, parches) no pasan por
`construir` y se saltaban el preflight.

Después del núcleo, el brief pega las reglas del repo (ruta forzada, guardrails, puertos, qué
datos reales no tocar). Sin reglas propias del repo, usa la línea `Ruta:` y los guardrails de su
`CLAUDE.md`.

## Gate de «listo» y reintentos

- Un frente pasa de `review` a `listo` solo con: review en subagentes paralelos sin críticos
  recorriendo los `Rn`, `/brain-verify` en verde y tests verdes. El orquestador lo re-chequea
  antes de integrar; sin las tres, vuelve a `review`.
- Un frente que nace de un reporte del usuario pasa `/brain-verify` sobre ese caso, con datos
  reales: probarlo solo con datos nuevos deja pasar los casos viejos que motivaron el reporte.
- Máximo 3 intentos por frente. El tercero fallido es `bloqueado: true` con `bloqueo`, aviso al
  usuario y ningún cuarto intento. El usuario decide si el frente se reescribe o se descarta.

## Vigilancia

Cada vez que el orquestador retoma:

1. **Por mensaje del usuario:** leé todos los `frentes/*.json` y regenerá `tablero.md`.
2. **Por aviso de un frente** (pueden ser decenas por hora): leé solo el JSON de ese frente y
   corré el paso fijo de archivo:
   - Si el aviso trae un PR mergeado y el frente está en `en_prod`: mirá su worktree (estado y
     commits sin subir). Limpio → cerrá la conversación del frente y marcá `archivado: true` **en
     ese mismo turno, sin preguntar**.
   - Con `necesita_ok: true`, no se archiva al llegar a `en_prod`: se archiva en el turno del OK.
   - **Todo aviso de cierre se resuelve en ese turno: o se archiva, o se acciona lo que falta.**
     Recorré: ¿resultado verificado? ¿mergeado, si había rama? ¿sin pedido abierto al usuario?
     ¿medición? Con todo sí, `en_prod` y archivo. Si falta algo, **lo hacés o lo mandás a hacer
     en ese mismo turno** (mergear, pedir la medición, cerrar el pedido) y decís qué. Nunca queda
     un «listo» esperando.
   - Si cerrar la conversación responde que todavía tiene un turno abierto, reintentá en el
     próximo aviso de ese frente, sin esperar a que el usuario lo pida.
   - El turno cierra con la línea `archivado: <slug>` o `no archivo <slug>: <motivo y qué se accionó>`.
3. Todo frente activo (`construyendo`, `review`, sin `necesita_ok` ni `bloqueado`) con
   `actualizado` de hace **20 minutos o más** está **sin señal**. Mirá su worktree y su sesión,
   **avisá al usuario** y que decida si se relanza. El orquestador no relanza solo.
4. Reportá huérfanos: ramas o worktrees sin JSON, y JSON sin rama.
5. Re-medí la compuerta para los frentes en espera.

### El latido de 30 minutos

Mientras haya frentes vivos, el orquestador deja corriendo un latido: un loop cada 30 minutos (un
`/loop 30m` o un cron de la sesión). Sin latido, un frente callado solo se nota cuando el usuario
escribe. En cada vuelta, para cada frente sin archivar y quieto hace 30 minutos o más:

1. Mirá primero el estado de su sesión. Si está trabajando, no se le escribe.
2. Si está quieto, le manda un mensaje corto: «¿Cómo venís? Decime en una línea: avanzando,
   bloqueado (con qué), duda (cuál) o listo».
3. Según la respuesta:
   - **Avanzando:** nada.
   - **Bloqueado o con duda:** si lo resuelve el orquestador, lo resuelve en ese turno. Si es del
     usuario, se lo pide por su canal de decisiones.
   - **Listo:** corre el paso de cierre de esta sección (verificar, archivar o accionar lo que
     falte).
4. Un frente que no contesta en **dos latidos seguidos** queda **sin señal** y se trata como en el
   punto 3 de la vigilancia: avisar al usuario, sin relanzarlo solo.

El latido se apaga solo cuando no queda ningún frente vivo. No reemplaza al aviso de cada frente
al cerrar: lo cubre cuando el frente no avisa.

## Integrar y subir (rutas con integración: `batch` y `pr`)

- **Un frente en `listo` se integra solo, al toque, en su propio PR.** Si otro frente está en
  `review` y su declaración no choca, se puede esperar hasta una hora para sumarlo al mismo PR,
  antes de pedir el OK de merge. Después de pedirlo, va en PR aparte. Integrar llega hasta el PR
  con preview: no toca producción, no aplica migraciones, no prende flags.
- Corré el procedimiento de `/dev-integrar` en un worktree aparte, nunca en el checkout
  principal. Agrupá por repo y por riesgo.
- Antes de abrir cada PR, un tag de rollback **local**: `git tag pre-batch/<fecha>-<n>
  origin/main`, sin push.
- **La sección `## Checks` del PR lleva la línea `Hilos medidos N/N`** (nombrá los que faltan).
- Devolvé el link de preview de cada batch, verificado en READY sobre el commit, y pasá los
  frentes a `integrado`. **Cada cambio posterior (un merge, un fix) cierra con el link del
  preview de nuevo**, aunque el alias no cambie.
- El pedido de merge (uno por batch, con antes y después) va al usuario. En `staged` se deja el PR
  con preview y sin pedido.

**Checklist del turno del merge**, para todo merge que haga el orquestador, en cualquier ruta (se
recorre y se escribe en el mensaje, no se recuerda):

```
Antes de /dev-mergear:
[ ] OK del usuario: lo marcó, o una frase suya en el chat que nombre el lote (citada textual)
Después:
[ ] deploy de producción READY por sha
[ ] JSON de los frentes en `en_prod`
[ ] registro de decisiones del repo con el OK citado y el PR
[ ] /dev-limpiar (lo dispara el merge, como en `construir`)
```

## Medición

Cada frente completa `medicion` al cerrar. `agentes` es el largo de `detalle` y `tokens_k` la suma
de los conocidos. Un frente sin medición completa no cuenta como cerrado. **El orquestador no pasa
un frente a `en_prod` ni a `hecho` sin `medicion`.** Si el frente no la escribió, se la pide antes
de moverlo. Si el frente fue un subagente, la arma él con la duración y los tokens que devolvió.
Un sprint que cierra con cero frentes medidos no sirve para calibrar el siguiente.

## Cierre de la corrida

**Disparador:** cuando el último frente pasa a `en_prod`, **en ese mismo turno**:

1. **Procesos vivos.** Chequeá que lo que tocó algún frente quede como antes: servicios locales,
   crons, flags. Lo que no esté como antes vuelve a su estado, o se nombra en el handoff.
2. **Log de máquina** de `construir` con `variante: "sprint"` y la lista de frentes: slug, sesión,
   branch, intentos, estado final, medición.
3. **Registro del sprint** (abajo), escrito antes del handoff. Sin registro, el sprint no está
   cerrado. El cierre pone `fin` en `sprint.json`, corre `retro` y archiva solo los frentes con su
   `sprint`.
4. **Handoff final:** frentes por etapa, archivados, bloqueados con motivo, huérfanos, procesos
   vivos, links de preview, link al registro y un menú numerado de próximos pasos.

## Registro del sprint

Cada sprint terminado deja su registro. El tablero se reusa en el sprint siguiente y sus archivos
se pisan: el registro es lo que queda.

**Dónde:** `<carpeta-de-registros>/YYYY-MM-DD-<nombre>.md` y `.frentes.json`, con la fecha de
arranque. Elegí una carpeta del repo que se commitee (por ejemplo `docs/sprints/`).

- **`.md`, para leer.** En este orden: (1) encabezado con nombre, fechas, sesión orquestadora,
  `Ruta: <x> (fuente: …)` y tablero; (2) tabla de frentes: frente · spec · PR · estado final ·
  intentos · modelo · agentes · minutos · tokens (k), con fila de totales, y «sin medir» donde no
  hay dato, nunca números inventados; (3) qué salió a producción, una línea por cambio con su PR
  y su flag si quedó apagado; (4) decisiones del usuario durante el sprint, **citadas textual**,
  con fecha y canal; (5) qué se trabó y por qué: bloqueos, choques, reintentos; (6) lo que quedó
  abierto: frentes sin cerrar, flags por prender, procesos tocados.
- **`.frentes.json`, la foto.** La copia de todos los `frentes/*.json` tal como quedaron al cerrar,
  para auditar el sprint después aunque el tablero cambie.

Un subagente intermedio puede redactar el `.md`, con la regla de citas textuales con fuente y
«sin medir» donde no hay dato. El orquestador verifica cada cita contra su fuente antes de darlo
por cerrado.

## Qué NO hace

- No construye: cada frente lo hace su sesión con `construir`.
- No mergea sin el OK del usuario ni corre en `staged` más allá del PR con preview.
- No relanza solo un frente sin señal.
- No reemplaza al spec: un frente sin `archivos` determinados no arranca.
