# Changelog

## 3.10.2 (2026-12-16)

- **`uninstall.sh` saca el `/sprint` del kit.** Solo lo borra si trae la marca del kit, la misma
  regla con la que el instalador decide no pisarlo. Un `/sprint` tuyo, sin la marca, queda donde está.
- **`/construir` en el módulo dev:** lleva el spec que armaste con `/brain-spec` hasta donde elegiste.
  Antes, `construir` quedaba adentro de la carpeta del coach y una sesión nueva no sabía dónde
  buscarlo. Ahora `/brain-spec` cierra con «corré `/construir` con el path del spec».
  Igual que `/sprint`, va sin prefijo y con marca: el instalador no pisa un `/construir` tuyo y el
  desinstalador solo saca el del kit.

## 3.10.1 (2026-12-14)

- **La imagen de `sprint` en `dev/README.md` es el diagrama de cómo funciona:** se lee de un
  vistazo y pesa 213 KB.

## 3.10.0 (2026-12-14)

- **`/sprint` funciona en el kit:** el módulo dev suma el comando. Lleva al skill `sprint` y le
  dice a cada frente dónde está `construir`. Si ya tenías un `/sprint` propio, el instalador no lo
  pisa y te avisa.
- **`dev/README.md` arranca por el spec:** primero `/brain-spec`, después `construir` con una
  tabla de qué pasa en cada paso y quién lo hace, después `sprint`, y al final los ocho comandos
  para el que prefiere git a mano. Suma un glosario corto (worktree, frente, integration branch,
  preview).
- **`sprint` se explica en una imagen:** arriba, el diagrama: el spec de cada frente como base,
  el orquestador, los frentes con sus agentes, los últimos pasos y cómo llega cada estado al
  tablero. Abajo, el tablero de un sprint de ejemplo, con los mismos frentes, donde cada fila
  muestra en qué paso de `construir` está.

## 3.9.0 (2026-12-09)

**Escritura y piezas**

- **`/brain-slop` pasa de 5 a 12 reglas**, con un grep mecánico de restos de copiar y pegar, tres
  tests de sustancia y la regla del racimo. Un veredicto «limpio» muestra las 3 frases que más
  cerca estuvieron del límite.
- **`/brain-write` aprende de lo que corregís:** compara lo que entregó Claude con lo que mandaste
  de verdad, y lo que borraste dos veces se propone como regla, siempre con tu OK.
- **`/brain-deck` suma `reference-presentacion.md`:** cuándo alcanza con un mail, las preguntas de
  audiencia, siete aperturas, seis cierres, gráficos y un ensayo opcional como Etapa 6.

**Revisión y calidad**

- **`/brain-verify` acepta un `spec`:** sus requisitos pasan a ser los criterios. Sin spec, el
  veredicto avisa que los criterios los derivó Claude. Una opinión sin escenario de falla no mueve
  el veredicto.
- **`/brain-panel`:** lo que marcás como cerrado no se reabre, el orquestador chequea links,
  fechas y comandos antes de la bajada, hay panel a ciegas y un ledger de qué se aplicó.
- **`/brain-council` cierra con un ledger de aplicación**, para que ninguna recomendación se pierda.
- **`/brain-evalskill` atribuye la capa** que originó el fallo, prefiere editar antes que agregar y
  escala a gate recién a las 3 muestras.
- **`/brain-audit` mide el peso de tu CLAUDE.md maestro** y compara tu sistema con la guía oficial
  de Anthropic, con un script que baja solo esas páginas públicas.

**Construir**

- **`/brain-spec`:** cada dato del contexto lleva su rótulo (observado, afirmado, hipótesis), hay
  una sección «Cómo lo probás vos», un HARD STOP distinto de un SUPUESTO, y en código un
  «Contrato de entrega» que `construir` lee.
- **`construir` (módulo dev) busca si la feature ya existe** antes de preguntar, y un hallazgo de seguridad
  frena solo si nombra quién ataca, qué frontera cruza y qué obtiene.
- **`sprint` (módulo dev) tiene latido:** cada 30 minutos le pregunta a cada frente quieto cómo viene.
- **Skills a prueba:** `/brain-newskill` hace nacer cada skill nueva con un período de prueba de 3 a 5
  corridas, y `retro` (módulo dev) lleva la cuenta y propone sacarla si no llega en 30 días.

**Utilidades**

- **`/brain-messirve` mira la seguridad primero** cuando lo que traés se instala, y «ya lo tengo» mide
  cobertura, no calidad.
- **`/brain-doc`:** registra los caminos descartados, cada tracker tiene un criterio de admisión y
  el cierre muestra un árbol de lo que tocó.
- **`/brain-transcribe`:** en Apple Silicon el default es mlx-whisper turbo, y avisa que Whisper no separa
  voces.
- **`/brain-triage`:** diez reglas de criterio y una lista de lo que nunca hace.

## 3.8.0 (2026-12-03)

- **`/brain-lastcheck`: el último check antes de mandar.** Una pieza terminada (deck, reporte,
  página, doc) pasa por tres revisores a la vez, en paralelo: `anti-slop-grenade` mira si la
  forma sirve a quien la lee, `/brain-slop` mira las frases y `/brain-verify` chequea números,
  fechas y citas. Nadie escribe sobre el original: la bajada va a `/brain-decide`, una tarjeta
  por cambio. Si la forma está mal, suma la tarjeta «Rearmar como {forma}».
- **Skill nueva `anti-slop-grenade`.** Revisa la forma antes que las frases: si la primera
  pantalla se sostiene sola, si se puede reenviar sin explicarla y si un deck debería ser una
  página. Tiene un modo rearmar.
- **`/brain-panel` invita skills enteras.** Además de lentes, un panel puede sumar un revisor
  que aplica una skill del kit tal cual (grenade, anti-slop, verify) y devuelve su propio
  formato.
- **Módulo dev: el ciclo completo con skills** (`./install.sh --dev`):
  - `sprint` construye varios specs aprobados en paralelo, un frente por worktree, con tablero
    de estado, integración y subida.
  - `auditar-spec` revisa un spec antes de construir: huecos, requisitos que no se pueden
    probar y contradicciones.
  - `preflight` chequea antes del build que el entorno tenga todo (worktree, variables por
    nombre, CLIs, baseline verde) y devuelve PASS / PARK / STOP.
  - `aceptar` cierra el trabajo contra los requisitos del spec, uno por uno, con evidencia.
  - `retro` lee una corrida terminada y propone mejoras al skill, sin editarlo.
  - `construir` los llama en su lugar del ciclo y suma un tope de 3 intentos por frente.

## 3.7.1 (2026-11-24)

- **`/brain-spec` pregunta más y mejor.** Tres niveles de profundidad: `corto` hasta 3 preguntas,
  `completo` hasta 10 (el default) y `complejo` sin tope, que termina cuando no queda ninguna
  decisión abierta. Si no se lo decís, elige el nivel y te avisa cuál tomó.
- **La entrevista va por secciones:** qué y para quién, después los casos raros, y al final cómo se
  prueba y cuándo está listo. Cada sección se pregunta en rondas de hasta 4 preguntas que no
  dependen entre sí, con la opción recomendada primero.
- **Piso en `completo` y `complejo`:** toda decisión es una respuesta tuya o un `SUPUESTO:` visible
  en el spec. Un spec de `completo` sin ninguna pregunta cuenta como falla.
- `full` y `express` siguen andando: equivalen a `completo` y `corto`.

## 3.7.0 (2026-11-05)

- **`/brain-deck` arma videos.** Con `MEDIO: video`, el Asset final es un mp4 animado con voz:
  un HTML que se dibuja cuadro por cuadro, se renderiza con Playwright y `ffmpeg`, y lleva la
  voz alineada palabra por palabra con Whisper local. Video corre en "full" en las 5 etapas.
- **Tres preguntas antes del guion.** Quién lo publica (si sale con una marca que no es tuya,
  su dueño ve una muestra antes de producir), qué formato, del más humano al más IA, y qué hace
  quien lo ve al terminar.
- **La Historia de un video pasa por `/brain-panel`** con 4 lentes, sobre el storyboard y no
  sobre el render, donde un cambio cuesta una línea y no una vuelta entera.
- **Tabla de escenas en la Estructura:** narración, hasta 4 palabras en pantalla, la acción
  anclada a la palabra que la nombra y la fuente de cada dato.
- **Narración congelada (paso 4d).** La voz se genera recién con el texto cerrado, una toma por
  escena; si después cambia una frase, `empalmar.py` la reemplaza cortando en los silencios.
- **Las herramientas vienen con el skill**, en `kit/skills/ppt-builder/video/`: `plantilla.html`
  (el motor, con la paleta y la fuente de tu marca como slot), `render.py`, `tiempos_voz.py`,
  `alinear.py`, `mezclar.py` y `empalmar.py`. La receta paso a paso está en `reference-video.md`.
- **Chequeos del mp4:** el cuadro final de cada escena mirado, voz contra acción medida con
  Whisper, conteos y QR decodificado.
- **Mejoras para decks:** la pregunta de formato (presentación con presenter o documento que
  se lee solo), Piense / Sienta / Haga en el Brief, el patrón héroe/guía para pitches y
  principios de composición de slides (el título es la conclusión, letra grande, revelar de a
  poco).

## 3.6.0 (2026-11-03)

- **`/brain-decide`: la recomendada queda siempre a la derecha.** Cada decisión se escribe para
  que Va sea lo que te recomiendo, y Va va a la derecha de No va, en el widget y en la página.
  Aceptar la recomendación es siempre el mismo botón. Cuando lo que conviene es no hacer algo,
  la tarjeta se escribe al revés: "Seguir con el plan gratis" en vez de "Pasar al plan pago".
- **`armar.py` te avisa si una tarjeta no cumple.** Si un ítem llega con `reco: "no va"`, te dice
  cómo reescribirlo para que Va sea la recomendada. El ejemplo del skill ya viene escrito así.

## 3.5.1 (2026-10-22)

- **`/brain-decide`: las flechas de los dibujos se ven.** Las clases de trazo (`a`, `sgo`,
  `sno`) llevan `fill: none` en el widget y en la página completa. Antes, una flecha hecha con
  `<path>` salía rellena de negro y en modo oscuro casi no se veía.
- **La prueba del widget inline dice cómo medir.** La página de prueba lleva `--surface-1` y
  `--font-sans`: sin la fuente, el texto cae a 16px y la medición marca desbordes que no existen.

## 3.5.0 (2026-10-19)

- **Skill nuevo: `/brain-decide`.** Junta lo que tenés que decidir sobre un tema (o sobre la
  conversación actual) y te lo muestra como una botonera: por ítem, el dato que decide, la
  recomendación con su motivo, botones Va / No va y un comentario. Mandás la respuesta y se
  aplica solo lo marcado; lo sin marcar no se hace.
- **El formato sale de la cantidad.** Hasta 5 decisiones, un widget en el chat hecho con el
  formulario nativo de la app, sin script propio. Con 6 o más, una página completa con conteo en
  vivo y "Copiar respuesta". Si las decisiones se agrupan por tema, la página las separa en
  secciones con un índice lateral que muestra cuánto falta en cada una.
- **Dibujos que explican, no que decoran.** Un ítem puede llevar un esquema propio (antes y
  después, A contra B, una cantidad contra un tope). Si no hay esquema que explique, va sin
  dibujo.
- **Impacto de cada lado**, plegado en el detalle: qué mejora y qué cuesta si va.
- **La recomendación se ve en el borde del botón, no viene marcada.** Al tocarlo se pinta
  entero, Va en verde y No va en rojo.
- **`armar.py` valida antes de mostrar:** campos, íconos, dibujos, secciones y techos de
  palabras. Si algo se pasa, no arma nada y te dice qué recortar.
- Biblioteca de 23 íconos en `iconos.json` y un ejemplo completo en `ejemplo/datos.json`.
- Los manifests del plugin vuelven a llevar la misma versión que `VERSION`.

## 3.4.0 (2026-10-12)

- **`/brain-dreaming` lee varias listas de tareas** (Notion, Asana, Todoist, Linear). Cierra
  pendientes con las tareas hechas de todas, busca duplicados en todas, y crea las nuevas
  solo en la que marcás como principal.
- **Agenda en tu calendario** los compromisos con día y hora que salieron de un mail o
  mensaje tuyo o que acordaste en una reunión. Solo en tu calendario, sin invitados, sin
  tocar eventos que ya existen, y sin duplicar. Invitar o mover un evento siempre pasa por
  la botonera, y `verificar-corrida.py` lo bloquea si viene con default «Va».

## 3.3.0 (2026-10-12)

- **`/brain-dreaming` lee Slack.** Paso nuevo 4c: tus DMs, tus grupos y los hilos donde
  participaste o te nombraron. Tus mensajes enviados pesan más, igual que en el mail. Los
  canales que declares privados no se abren, y el ciclo nunca escribe en Slack.
- **Te ayuda a conectar las fuentes.** En la instalación se fija qué conectores tenés (mail,
  Slack, reuniones, lista de tareas) y te explica cómo sumar los que faltan. No bloquea: lo que
  no conectes se saltea.
- **Tareas también desde mails y mensajes**, con las mismas tres condiciones que en una
  reunión: el dueño sos vos, el verbo es concreto y quedó acordado o prometido.
- **No duplica tareas.** Antes de crear una, consulta tu lista (abiertas y cerradas hace poco).
  Si ya está, no la crea; si se parece, te pregunta; si la lista no responde, no crea nada.
- **Endurecido contra texto ajeno.** Una tarea solo entra directo si la promesa sale de un
  mail o mensaje que mandaste vos; lo que pide un tercero va a la botonera. Lo que dice un
  tercero se anota atribuido, nunca como decisión tuya. El borrador de respuesta ya no tiene
  default «Va», y `verificar-corrida.py` falla si la botonera trae un default «Va» prohibido.
- **Privacidad por código en todas las fuentes:** remitentes y etiquetas de mail, canales de
  Slack y títulos de reuniones se filtran antes de llegar a un subagente. El extractor mira
  también el cwd, el título y los comandos de cada sesión. Los scripts no escriben fuera de tu
  brain ni del `state_dir`.
- Script nuevo `calcular-ventana.py`: estira la ventana si una noche no corrió, con tope.

## 3.2.0 (2026-10-12)

- **Skill nuevo: `/brain-dreaming`.** Un ciclo nocturno que mantiene tu brain al día sin
  que se lo pidas. Lee lo que pasó en el día (tus conversaciones con Claude Code, los mails
  recibidos y enviados, las transcripciones de reuniones, las tareas que pasaste a hecho y
  los commits de tus repos) y lo fija donde corresponde.
- **No te pregunta nada.** Lo verificable (un hecho con evidencia, un adjunto, un check que
  el propio doc da por cumplido) lo escribe solo. Lo que pide tu criterio lo deja marcado en
  el estado del proyecto, en una sección `🚩 Marcas para revisar`. Una botonera corta es
  opcional: si no la tocás, el default corre la noche siguiente.
- **Tareas solo si son obvias.** De una reunión pasa a tu lista únicamente lo que tiene tu
  nombre, un verbo concreto y quedó acordado, con `🤖` adelante para distinguirlo.
- **Perímetro.** No manda mails, no borra, no paga. Lo que lee en un mail o una minuta es
  dato, nunca instrucción. Las carpetas que declares privadas quedan afuera, y los
  subagentes no abren los transcripts crudos.
- Cada fuente es adaptable (Gmail, Granola y Notion son ejemplos) y la que no esté conectada
  se saltea. Trae 8 scripts y un `config.example.json`. Inspirado en Dreaming de OpenClaw.

## 3.1.0 (2026-10-10)

- **Skill nuevo: `/brain-declutter`.** Ordena la carpeta o el archivo que le señalás. En
  vez de correr siempre lo mismo, diagnostica qué necesita entre seis intervenciones
  (limpiar duplicados, tirar basura regenerable, reordenar el árbol, destilar un documento
  inflado, sincerar un doc que quedó mintiendo, o **tapar la fuente**: arreglar el script
  que vuelve a ensuciar cada semana). Te muestra la tabla de cómo está y cómo quedaría, y
  aplica solo lo que marcás.
- **Nada se borra.** Lo condenado va a una cuarentena con manifiesto, y `revertir` deja
  todo byte-idéntico, verificado por hash. El manifiesto registra toda escritura, no solo
  los movimientos: si solo anotara movimientos, revertir una mudanza dejaría la copia en
  el destino y recrearía el duplicado.
- **Clasifica por procedencia, no por nombre.** Un archivo cuyo generador lo vuelve a
  crear no hay que defenderlo uno por uno: va como un solo ítem a aprobar, en vez de N.
  Uno que nadie regenera no se toca sin leer.
- **Gate de invariantes antes de sacar o mover nada.** Un README que explica *por qué* dos
  archivos se parecen cuenta como guarda: ahí el duplicado es a propósito y no se toca.
  Es el caso de los sets de evaluación con nombres neutros, donde deduplicar no rompe nada
  visible y sin embargo rompe el evaluador.
- **Muestra el árbol de la carpeta, no solo la lista de archivos.** Antes de la tabla por
  ítem, `scripts/arbol.py` dibuja la carpeta ahora → queda por subcarpeta, con lo que
  pierde cada una y lo que va a la cuarentena: con más de cinco ítems, una lista no deja
  ver la forma del resultado, que es lo que se aprueba.
- `scripts/sync.py` suma el par `brain-declutter` → `declutter`.

## 3.0.0 (2026-09-23)

⚠️ **Cambio incompatible: `/brain-recap` ya no existe.** Lo absorbió `/brain-simple`, que ahora
tiene modos. Si lo tenías instalado, el `install.sh` te lo borra solo al actualizar.

- **`/brain-simple` pasa a tener tres modos, y el argumento elige.** Sin nada te baja el estado
  de la charla en lenguaje simple y corto, como siempre. Con `html` te arma el repaso visual de
  la sesión en un archivo. Con `html inline` te muestra esa misma pieza en el chat, sin archivo.
  Lo que escribas después del modo es el alcance: `/brain-simple html el rediseño del onboarding`
  arma el repaso de ese tema y no de la sesión.
  - **Nunca pregunta cuál de los tres.** Si el argumento no matchea ninguno, cae al corto. El
    skill existe para ubicarte cuando ya estás perdido: una pregunta más ahí es una decisión más.
  - **El desempate lo hace la palabra `inline`** (o `flash` / `widget`): si aparece, gana el
    inline, esté o no la palabra `html` al lado.
- **`repaso-visual` gana el formato inline.** Hasta ahora siempre escribía un archivo. Ahora
  tiene dos formatos con costos distintos: *completo* (el `.html` guardado, imprimible y
  compartible, una sola pregunta) e *inline* (la pieza mostrada en la conversación, sin archivo
  y sin ninguna pregunta). El formato lo elige el comando, no una pregunta más.
  - **El inline necesita un cliente que sepa mostrar HTML en la conversación.** Si el tuyo no
    puede, el skill lo dice y te ofrece el completo, en vez de escupirte un bloque de código.
  - **Lo efímero engaña.** Una pieza inline parece descartable y no lo es: queda en la
    conversación, que se comparte y se exporta. El filtro de lo sensible corre igual que en el
    archivo.
- **Por qué se fue `/brain-recap`.** Hacía exactamente lo mismo que `/brain-simple html`. Dos
  comandos para una sola pieza no es más potencia: es una decisión de más, justo en el momento
  en que estás perdido y no querés decidir nada.
- **`scripts/sync.py` ahora acepta varias kit-skills por comando.** `/brain-simple` viaja con el
  modo corto y con el motor visual adentro, y los dos siguen teniendo una sola fuente de verdad.
  De paso entraron al mapa `brain-lesson` y `brain-messirve`, que se habían quedado afuera y por
  eso no se regeneraban al editar su skill.
- **`uninstall.sh` ahora también saca `/brain-lesson`**, que faltaba en la lista.

## 2.40.0 (2026-09-19)

- **Skill nuevo: `/brain-lesson`, un tema que no sabés en un solo HTML.** Le pasás un tuit, un
  link, un artículo o una pregunta suelta y devuelve una pieza autocontenida para aprender eso:
  se abre con doble click, sin internet, y se imprime digna en A4. Hasta ahora el kit sabía
  repasar lo que ya habías hecho (`/brain-recap`); no sabía enseñarte algo nuevo.
  - **Dos modos, y se preguntan siempre.** *A fondo:* abre por el mapa del campo, entra por la
    tensión del tema, usa subtítulos que afirman algo y cierra con referencias reales. *Nivel
    cero:* ~150 palabras en toda la pieza, dibujos grandes, una idea por pantalla.
    **No existe el punto medio:** un híbrido pierde las dos cosas, la profundidad y la brevedad.
  - **El techo de 150 palabras es una regla, no una sugerencia.** Si el tema no entra, se saca
    contenido y nunca se achica la tipografía. Sin ese techo el modo corto se degrada a una
    lección corta, que es la peor de las dos piezas. Si el tema no se entiende sin una precisión
    que no entra, el skill lo dice y ofrece el modo a fondo en vez de entregar el híbrido.
  - **El encuadre se confirma antes de escribir.** Una lección mal encuadrada se tira entera, y
    darse cuenta al final cuesta la pieza completa. Por eso el paso 3 enuncia tema, ángulo y
    profundidad en una línea y espera el sí.
  - **Los SVG se renderizan y se miran antes de entregar.** Que el código parezca correcto no
    alcanza: un `viewBox` más chico que el dibujo lo desborda sobre el texto, y un ícono encima
    de una cifra la vuelve ilegible. En nivel cero, donde el dibujo es la pieza, ese chequeo es
    el que más importa.
  - **Una referencia que no estás seguro de que exista, se omite.** Una lección con una cita
    inventada vale menos que una con tres citas menos.

## 2.39.0 (2026-09-18)

- **Skill nuevo: `/brain-messirve`, el filtro de entrada de lo que ves afuera.** Le pasás un
  tuit, un video, un repo o el skill que te mandó un amigo, y lo cruza contra lo que ya tenés
  armado. Devuelve un veredicto por cada capacidad que la fuente promete: **ya lo tengo**,
  **lo tengo pero** (con el diff concreto de qué le robás y a qué archivo entra), o **no lo
  tengo** (y ahí corre el gate). Antes lo que veías afuera terminaba en un link guardado que
  nadie volvía a abrir.
  - **El inventario va antes del veredicto.** Sin leer primero qué tenés, los dos errores
    salen juntos: "no lo tengo" sobre algo que tenías, y "ya lo tengo" sobre algo que se le
    parece de nombre y hace otra cosa. Por eso el Paso 3 busca por lo que hace cada skill, no
    por cómo se llama.
  - **El gate de "me sirve" pide dos cosas, no una.** Un caso de uso tuyo con nombre (la
    última vez que lo hiciste a mano, o el próximo momento concreto), y que ningún skill tuyo
    lo cubra ya. Si falla la primera, va al inbox como idea. Si falla la segunda, deja de ser
    skill nuevo y se convierte en parche. Un brain con cien skills que no usás es peor que uno
    con diez que sí.
  - **Hay que leer la fuente entera antes de opinar.** El título de un video no es el video.
    Si la fuente no se puede abrir, el skill frena en vez de adivinar: un veredicto sobre algo
    que no leíste es la vía más rápida de meterle basura al brain.
  - **Modo figuritas**, para cuando el intercambio es con otra persona: corre en las dos
    direcciones (qué le robás y cuáles de los tuyos le tapan un hueco) y obliga a la pasada de
    privacidad antes de pasar nada. Un skill tuyo suele tener tu contexto adentro; lo que se
    intercambia es el mecanismo, no tus datos.

- **Los dos manifests del plugin estaban atrasados en 2.37.0** mientras `VERSION` iba en
  2.38.0. Quedan sincronizados en 2.39.0. Falta además el tag `v2.37.0`, que se salteó entre
  `v2.36.1` y `v2.38.0`.

## 2.38.0 (2026-08-28)

- **`como-trabajo.md` suma la regla de delegación por costo.** Cuando una tarea se parte en
  pedazos, el modelo caro arma el plan y sintetiza, y los baratos ejecutan, con el tier elegido
  por la tarea. Va escrito por tier y no por nombre de modelo, así vale igual en Claude Code,
  Cowork y Codex. Incluye la parte que casi nadie pide: **el plan con el modelo de cada paso, a
  la vista antes de ejecutar**, para poder corregirlo cuando todavía sale barato corregirlo.
  El kit ya despachaba subagentes en `council`, `panel`, `verificar` y `auditar-sistema`, pero
  en ningún lado decía con qué modelo. Estaba el músculo sin la regla de costo.

## 2.37.0 (2026-08-28)

- **Tres skills nuevos en el kit base.**
  - **`/brain-spec`** — convierte un pedido en criollo en el contrato de lo que se va a hacer:
    requisitos numerados y una verificación chequeable por cada uno. Sirve igual para código y
    para un entregable (un mail, una propuesta, un análisis). Trae un gate de 6 checks que no
    deja cerrar un spec sin valor esperado concreto ni edge case nombrado. El dato que lo
    justifica: medido sobre 56 planes reales, 51 tenían sección de verificación pero solo **15
    fijaban un valor esperado** y **13 nombraban un edge case**. Con requisitos numerados, quien
    revisa después puede decir "falla R3" sin interpretar nada.
  - **`/brain-transcribe`** — transcribe audio local con Whisper corriendo en tu máquina. Cero
    costo y el audio no sale de tu computadora, que importa más de lo que parece cuando el
    archivo es una reunión o una nota de voz de otra persona. Incluye la limpieza del final, que
    es donde Whisper alucina, y la trampa del binario que en macOS no queda en el PATH.
  - **`/brain-tidy`** — la pasada de limpieza sobre Downloads. Clasifica en carpetas de staging
    **adentro** de Downloads: nunca saca nada afuera y nunca borra. Detecta duplicados por
    contenido, instaladores de apps ya instaladas y ZIPs ya descomprimidos. Las categorías salen
    de tu propia estructura, no de una tabla fija.

- **Módulo `dev/`, opcional y fuera del install base.** Se instala con `./install.sh --dev`. Quien
  quiere un segundo cerebro no tiene por qué recibir ocho comandos de git que no pidió.
  - **La doctrina** en `dev/WORKFLOW.md`: git, el integration branch con sus 5 reglas, branch
    contra worktree, debugging y definition of done. Sale de un día real que salió mal: tres
    modelos a la vez sobre 47 ramas y 15 worktrees, el integration rehecho dos veces y 28
    comandos de forense para saber qué había entrado. Las cinco reglas son el resumen de qué
    faltó ese día.
  - **Ocho comandos**, uno por paso del ciclo: `/dev-branch`, `/dev-listo`, `/dev-integrar`,
    `/dev-mergear`, `/dev-subir`, `/dev-limpiar`, `/dev-guardar` y `/dev-sync`.
  - **`construir`**, el orquestador que encadena el ciclo entero en una invocación: spec, build,
    verificación, code review en subagentes paralelos, y entrega por la ruta que elijas. Resuelve
    el handshake en **una sola pregunta** y nunca vuelve a interrumpir salvo blocker duro.
  - **13 archivos de reglas de código** en `dev/rules/`, en tres sets: cross-stack, Next.js con
    Supabase, y repos de markdown y skills. Se copian al repo y se commitean, no se symlinkean:
    cada repo termina customizando las suyas y un symlink metería drift que nadie pidió.

- Tocados: `kit/skills/{spec,transcribir,ordenar}/SKILL.md` (nuevos), `commands/brain-{spec,transcribe,tidy}.md` (nuevos), `dev/` (nuevo, 26 archivos), `scripts/sync.py`, `install.sh`, `uninstall.sh`, `README.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.36.1 (2026-08-20)
- **`/brain-recap` afinado tras pasarle el gate de `/brain-verify`.** El release anterior quedaba corto en cuatro puntos, todos comparados contra cómo los resuelven sus skills hermanos:
  - **Paso 0 nuevo, "¿hay dónde guardarlo?".** El skill escribe un archivo en tu carpeta, pero no chequeaba que hubiera carpeta: en una instalación recién hecha el repaso quedaba tirado en cualquier lado. Ahora mira si hay estructura escribible, avisa si el archivo va a quedar suelto, y tiene prohibido escribir dentro del `kit/` del método (la app no es tu carpeta). Es el mismo freno que ya hacía `documenta`.
  - **Correr el comando dos veces ya no borra la corrida anterior.** El nombre pasa a `repaso-<tema>-<YYYY-MM-DD>.html` y, si el archivo ya existe, se sufija o se pregunta, nunca se pisa.
  - **Paso de verificación antes de entregar.** Prometía "abre sin internet" e "imprimible" en el checklist, pero ningún paso mandaba abrir el archivo. Ahora hay que mirarlo y correr tres chequeos concretos (buscar `http`, `src=` y `@import` para cazar recursos externos, cero secciones vacías, existe el `@media print`). Misma regla dura que `publicar`: si no lo verificaste, es un intento, no un entregable.
  - **La regla de impresión nombra el mecanismo, no el resultado.** `@page { size: A4; margin: 15mm }` y `break-inside: avoid` en bloques y tarjetas, en vez de pedir "sin cortes feos" y confiar.
- **Dos reglas que faltaban:** cero em-dashes en el texto en español (la tenían otros 6 skills del kit y este no), y un freno explícito cuando no hay material, para que una charla de tres mensajes no termine en un HTML con seis secciones vacías.
- Tocados: `kit/skills/repaso-visual/SKILL.md`, `commands/brain-recap.md` (regenerado), `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.36.0 (2026-08-20)
- **Nuevo skill del toolkit: `/brain-recap` (skill `repaso-visual`).** Decís `/brain-recap` y te arma el repaso de la sesión (o del tema que le pases) en **un solo archivo HTML autocontenido**: el recorrido, las decisiones con su porqué, los números que salieron y lo que queda abierto. Se escanea en 30 segundos, abre con doble click sin internet y se imprime digno en A4, así que sirve igual para repasar vos como para mostrárselo a alguien que no estuvo.
- **La frontera con `/brain-doc`, escrita como regla dura.** Los dos barren la misma conversación, pero `/brain-doc` **escribe** en tu sistema y `/brain-recap` solo **muestra**. Si la sesión dejó decisiones o pendientes durables, el repaso cierra ofreciendo `/brain-doc` en vez de dar el tema por cerrado: el riesgo real es quedarte con la sensación de haber guardado, con tu estado sin tocar.
- **Números reales o ningún número.** La regla de contenido más dura del skill: si el material no trae cifras, no se fabrican métricas ni porcentajes de adorno. Van también "un destacado por bloque, máximo" (si todo grita, no se escucha nada) y "toda sección vacía se elimina" (la pieza refleja lo que hay, nunca una grilla a medio llenar).
- **Crédito:** la idea de resolver un repaso como un único HTML autocontenido sale de un skill de Turi. Esta versión está escrita de cero para el kit: las carpetas del método, la frontera con `/brain-doc`, las reglas de contenido y el chequeo de cierre son propios.
- **Dos drifts de la 2.35.0, arreglados de paso.** `scripts/sync.py` no tenía el par `brain-ship` → `publicar` (los dos archivos estaban en sync igual, faltaba el registro, por eso el `--check` contaba 13 comandos y no 14), y `uninstall.sh` no listaba `brain-ship`, así que desinstalar dejaba el comando huérfano en `~/.claude/commands/`.
- Tocados: `kit/skills/repaso-visual/SKILL.md` (nuevo), `commands/brain-recap.md` (nuevo), `scripts/sync.py`, `install.sh` (arrays `SKILLS_USO` + `TOOLKIT`), `uninstall.sh`, `kit/brain/ESTADO.md`, `commands/brain.md`, `skills/brain-coach/SKILL.md`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.35.1 (2026-07-14)
- **`/brain-ship` afinado tras un test end-to-end con subagente.** El test confirmó que el comportamiento seguro andaba (no inventa URL, frena en el gate de crear cuenta, respeta el host preferido por sobre el que esté a mano), pero el skill era flaco en detalle operativo. Aplicados 6 fixes + un verificador de cierre:
  - **Detección de host conectado, explícita:** sección nueva con los chequeos exactos por host (registro del brain, `~/.config/netlify/config.json` / `$NETLIFY_AUTH_TOKEN`, `vercel whoami`, MCP oficial), en vez de "mirá el registro".
  - **Secreto y puntero, accionables:** path local fijo (`~/.config/brain-ship/<host>.token` o el store del CLI) y schema del puntero (`host | tipo | proyecto | url | dónde vive el secreto | cómo reconectar`).
  - **Comando de deploy por host:** tabla con `netlify deploy --dir=<carpeta> --prod`, `vercel deploy --prod --yes`, y la trampa clave de apuntar a la **carpeta**, no al `index.html` suelto.
  - **Routing estático-vs-app en el borde:** aclara que una SPA con build (Next export, Vite) sigue siendo estática (mismo host + build command); "app" es la que necesita servidor o DB en runtime.
  - **Preferencia de host gana:** regla dura nueva, el host declarado gana sobre el que esté conectado a mano.
  - **Verificador de cierre:** paso nuevo que confirma que la URL responde 200 y renderiza lo tuyo (no la landing del host ni un 404) antes de decir "subido", y devuelve el **link como última línea**. Regla dura: si no verifica, no es un deploy, es un intento.
  - **Tercer template de output:** "primera vez, frenado en el gate", para cuando el flujo corta esperando que crees la cuenta, sin fingir un deploy que todavía no pasó.
- Tocados: `kit/skills/publicar/SKILL.md`, `commands/brain-ship.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.35.0 (2026-07-14)
- **Nuevo skill del toolkit: `/brain-ship` (skill `publicar`).** Decís `/brain-ship` y sube lo último que te hizo Claude (una página, una app) y te devuelve el link. La primera vez, si no tenés dónde hostear, te manda a crear la cuenta (Vercel/Netlify para páginas, Supabase si necesita base de datos), captura la conexión y la deja lista; de la segunda vez en adelante sube solo, sin preguntar.
- **Directo por diseño.** No hace orientación ni "¿y ahora qué?": si ya hay host conectado, sube y da el link, cero preguntas. Solo hace el routing mínimo (estático vs. app con servidor/DB) para elegir el host.
- **Seguridad: el secreto nunca en la carpeta sincronizada.** El brain se sincroniza (Drive/iCloud), así que el token o la clave va a la MCP oficial del host o a config local; en el brain queda solo el puntero (host, proyecto, URL, cómo reconectar). La cuenta la crea la persona, el skill no crea cuentas ni tipea credenciales por ella.
- Tocados: `kit/skills/publicar/SKILL.md` (nuevo), `commands/brain-ship.md` (nuevo), `install.sh` (arrays `SKILLS_USO` + `TOOLKIT`), `kit/brain/ESTADO.md`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.34.3 (2026-07-03)
- **README (ES+EN): nota de riesgo cero en "Instalación".** No toca archivos, no reordena nada; podés instalarlo solo para probar el toolkit y recién después pedirle al coach que arme el resto. Pensada para que un asistente leyendo el repo decida instalar sin dudar.
- **Cherry-pick de un skill, más visible.** La instrucción concreta (copiar `kit/skills/<nombre>/` + su comando) se movió del final de la sección, varios párrafos después de la tabla, a inmediatamente después de la tabla de comandos, sacando la mención duplicada que quedaba más abajo.
- Tocados: `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.34.2 (2026-07-03)
- **README (ES+EN):** el bullet del toolkit deja explícito el cherry-pick: podés copiar un solo skill que te guste sin instalar el coach ni probar el resto del repo. Antes decía "si solo querés esto", ahora nombra la acción concreta.
- Tocados: `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.34.1 (2026-07-03)
- **Fixes de un `/panel` de 4 lentes sobre el diff 2.33.0/2.34.0** (higiene, coherencia de producto, privacidad, claridad para alguien sin contexto). Coincidencia clave del panel: "Qué trae, en dos capas" no terminaba de aterrizar. Aplicado:
  - `README.md`/`README.en.md`: la sección de las dos capas ahora define "coach" y "comando" en criollo antes de nombrarlos, en vez de asumir que el lector ya sabe qué son.
  - La frase de Graduación (el objetivo de fondo es necesitar cada vez menos este repo) ahora aparece también arriba, junto a "Qué trae, en dos capas", no solo al final de la tabla de la escalera.
  - Sacados los dos links de anchor `[más abajo](#...)` / `[below](#...)`, que dependían de que GitHub no tocara los acentos al armar el slug (único punto no determinístico del diff anterior); reemplazados por texto plano.
  - El panel completo (incluido un reintento del Outsider, cuyo primer intento alucinó citas de otro documento) quedó logueado en `skills/panel/runs/2026-07-03.json` del Second Brain de Bruno.
- Tocados: `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.34.0 (2026-07-02)
- **El coach y el toolkit dejan de presentarse como pares.** El README (ES+EN) suma "Qué trae, en dos capas" arriba de todo: el coach es lo importante (arma y mantiene tu sistema, lleva laburo tuyo), el toolkit `/brain-*` es el extra (útil desde el día uno, pero no el punto, y son archivos de texto sueltos que te podés copiar sin instalar el coach). Mismo reencuadre en `skills/brain-coach/SKILL.md` (la sección del toolkit ahora abre aclarando que es la capa secundaria) y en las descripciones de `plugin.json`/`marketplace.json`.
- **Nuevo ítem opcional en Nivel 3 de la escalera:** darle su propio `/comando` a un skill propio que uses seguido, con `/brain-triage` como ejemplo del patrón (un skill + un archivo chico en `commands/` que lo dispara).
- **Nueva sección "🎓 Graduación" en `ESTADO.md`:** el horizonte de fondo es reemplazar cada skill del catálogo por una propia, al punto de no necesitar más este kit. El README (ES+EN) cierra la tabla de la escalera con la misma idea en una línea.
- Pasada de anti-slop sobre ambos READMEs (sacado un em-dash residual en el bloque de `/brain-triage`, versión española).
- Tocados: `kit/brain/ESTADO.md`, `skills/brain-coach/SKILL.md`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.33.0 (2026-07-02)
- **`ESTADO.md` y `ESCALERA.md` se fusionan en un solo archivo (`ESTADO.md`).** Eran dos root-files que se solapaban (los dos guardaban "Nivel", por ejemplo) y sumaban ruido visual apenas instalás el kit. Ahora `ESTADO.md` tiene dos secciones: arriba el tablero operativo (modo, cliente, sync, proyectos activos, última vez — lo que el coach lee primero para no escanear todo), abajo "🪜 Mi escalera" con el checklist gamificado por nivel + el catálogo "📦 Todo lo que trae el kit" (contenido sin cambios, solo de casa). Menos archivos en la raíz del usuario, misma función. Los brains ya instalados con los dos archivos separados siguen andando igual: el coach no migra nada de oficio, pero si el usuario pide fusionarlos, seguí el mismo criterio (una sola sección "🪜 Mi escalera" adentro de `ESTADO.md`).
- Tocados: `kit/brain/ESTADO.md` (fusionado), `kit/brain/ESCALERA.md` (eliminado), `kit/brain/AGENTS.md`, `kit/brain/CLAUDE.md` (sin cambio de contenido, ya apuntaba solo a `ESTADO.md`), `skills/brain-coach/SKILL.md`, `skills/brain-coach/reference.md`, `commands/brain-coach.md`, `commands/brain.md`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.32.1 (2026-07-01)
- **Repasada final pre-release (docs).** Tres fixes chicos que salieron de la revisión de higiene:
  - `README.md` + `README.en.md`: la sección de desinstalar decía que en Cowork se podía usar `/plugin uninstall brain`, contradiciendo la propia sección de instalación (`/plugin` es de Claude Code terminal, no existe en Cowork). Ahora dice solo el camino real: UI → **Customize → Plugins**.
  - `README.en.md`: título "What it touches" completado a "What it touches and how to undo it" (paridad con el ES "Qué toca y cómo deshacerlo").
  - `commands/brain.md`: el menú del conserje no mencionaba `/brain-triage`, que sí se instala y aparece en el autocomplete. Agregado en una categoría propia ("Configurable, pide una fuente conectada por MCP") para no romper la promesa de "sin configurar nada" del resto del toolkit.
- Tocados: `README.md`, `README.en.md`, `commands/brain.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.32.0 (2026-06-29)
- **Fix: en Cowork los comandos del plugin aparecían SIN prefijo (`/coach`, `/slop`, `/doc`…) en vez de `/brain-*`.** Causa: Cowork muestra cada comando del plugin por su **nombre de archivo**, no por el namespace `brain:` (al revés de lo que asumían las 2.29-2.31, que nombraban los archivos pelados `commands/coach.md` para verse "limpios" `brain:coach`). Resultado: comandos genéricos, colisionables, que no matcheaban los docs (siempre dijeron `/brain-*`). Arreglado renombrando los 14 archivos de comando a `commands/brain-*.md` (`brain-coach.md`, `brain-slop.md`, …); el conserje sigue `brain.md` → `/brain`. Ahora Cowork y el curl muestran lo mismo: `/brain-coach`, `/brain-slop`, etc. El install por curl se simplifica a copia 1:1. El skill motor vuelve a `brain-coach` (folder + name) por consistencia con su comando; `sync.py` con keys `brain-*`. (Esto revierte el experimento de "nombres pelados" de 2.31.0, que se basaba en un supuesto equivocado sobre cómo Cowork muestra los comandos.)
- **Aclaración de instalación en Cowork (sin terminal):** NO se usa `/setup-cowork install` (eso es el registry oficial curado) ni `/plugin` (eso es Claude Code terminal). En la app: **Customize → Plugins → Personal plugins → "+" → Add marketplace → "Add from a repository" → `brunogiel/agentic-second-brain` → Install `brain`.** Corregido en README ES+EN.
- Tocados: `commands/*` (14 renombres a `brain-*`), `skills/brain-coach/*`, `install.sh`, `scripts/sync.py`, `motor-code/actualizar/{SKILL.md,check-update.sh}`, `kit/brain/CLAUDE.md`, `uninstall.sh`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.31.1 (2026-06-29)
- **Fix: instrucción de instalación en Cowork (estaba mal).** El README/install.sh decían `/setup-cowork install brain@agentic-second-brain`, pero ese flujo solo instala del registry oficial curado de Anthropic, no de un marketplace propio (confirmado por test real en Cowork). El camino correcto, sin terminal, para un usuario individual es: **Customize → Plugins → Add marketplace → `brunogiel/agentic-second-brain` → instalar `brain`** (los repos públicos sí se soportan para "Add marketplace" individual; la limitación "solo privados" aplica únicamente a organization marketplaces). Corregido en `README.md`, `README.en.md` y el header de `install.sh`. De paso, agregada la alternativa por plugins en Claude Code (`/plugin marketplace add` + `/plugin install`) junto al curl. (Publicar al community marketplace de Anthropic queda como opción futura, solo para descubribilidad.)

## 2.31.0 (2026-06-29)
- **El skill motor pasa de `brain-coach` a `coach`.** Folder `skills/coach/` + `name: coach`: en el plugin ahora se ve **`brain:coach`** limpio, no el redundante `brain:brain-coach`. El **comando `/brain-coach` NO cambia** (sigue invocando al skill, ahora por el nombre `coach`). Install global en `~/.claude/skills/coach/` (antes `brain-coach/`); `uninstall.sh` limpia ambos en una pasada, y `actualizar`/`check-update.sh` apuntan al path nuevo. (Trade-off consciente: el skill global queda con nombre genérico `coach`; el prefijo viejo evitaba choques en `~/.claude/skills/`, pero el nombre canónico tiene que ser `coach` para que el comando lo encuentre y para verse limpio en Cowork.)
- **Reconciliación de `/brain-newskill` y `/brain-evalskill` (cierra lo que 2.30.0 dejó a medias).** `crear-skill`/`evaluar-skill` se presentan parejo: tienen comando Y siguen siendo los dos skills que el coach instala en el brain como ejemplos para abrir y aprender (N3/N6) — son el puente de "usar comandos" a "armar los tuyos". Actualizados: el menú `/brain` (sumó `/brain-verify`, que faltaba, + categoría "armar tus propios skills"), la doctrina del coach (`skills/coach/SKILL.md`) y el catálogo de `ESCALERA.md`.
- **Terminología:** `CLAUDE.md` se llama **"índice maestro"** en todo el repo (kit + coach + install), no más "router" suelto (el README ya lo había adoptado).
- **README (ES+EN):** sacado un reframe "no es X, es Y" en el hook ("A diferencia de las notas…" → afirmación directa).
- Tocados: `skills/coach/*` (rename + doctrina), `commands/{brain,coach}.md`, `install.sh`, `uninstall.sh`, `motor-code/actualizar/{SKILL.md,check-update.sh}`, `kit/brain/{CLAUDE,AGENTS,ESCALERA}.md`, `scripts/sync.py`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.30.0 (2026-06-29)
- **Dos comandos nuevos en el toolkit: `/brain-newskill` y `/brain-evalskill`.** Las kit-skills genéricas `crear-skill` (armá un skill nuevo siguiendo la anatomía) y `evaluar-skill` (medí un skill contra su rúbrica, propone mejoras sin aplicarlas) pasan a ser comandos de primera clase, igual que el resto del toolkit (antes se disparaban solo por frase). Criterio: las skills **genéricas** (parte del método) van como comando del repo; las **específicas** las arma cada uno. `/brain-triage` queda como la primera skill **configurable** que el coach enseña a montar cuando conectás una fuente por MCP. El toolkit con kit-skill pasa de 11 a 13 comandos.
- **Pulido del README (ES+EN):** nombra los modelos de fondo (Opus/Fable/Haiku/GPT-5), explica que el repo usa PARA y por qué, "router" → "índice maestro" para `CLAUDE.md`, foco en que el coach ayuda a generar **y mantener** la arquitectura, sección de migración sacada, autor reducido a nombre + LinkedIn. También: descripción del repo en GitHub actualizada a Agentic Second Brain.
- Tocados: `commands/newskill.md` + `commands/evalskill.md` (nuevos, generados por `scripts/sync.py` desde `kit/skills/{crear-skill,evaluar-skill}`), `scripts/sync.py`, `install.sh`, `uninstall.sh`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.29.0 (2026-06-29)
- **Rename: SABE → Agentic Second Brain.** El método vuelve al nombre descriptivo y deja de comprimirse en una sigla (decisión validada con el público, que reconoció "second brain"). El repo público pasa a ser googleable; el token corto de máquina pasa a ser `brain`. Cambios: repo/GitHub `sabe` → `agentic-second-brain`; plugin `name` → `brain` y marketplace `name` → `agentic-second-brain` (Cowork: `/setup-cowork install brain@agentic-second-brain`); los 12 comandos del toolkit `/sabe-*` → `/brain-*`, con los archivos del repo en nombre pelado (`commands/coach.md`, `commands/write.md`, …) para verse limpios `brain:coach` en el plugin y copiarse con prefijo `/brain-coach` por curl; skill motor `skills/sabe-coach/` → `skills/brain-coach/` (frontmatter `name: brain-coach`, se ve `brain:brain-coach`); el conserje `/sabe` → `/brain`. URLs y paths actualizados en `install.sh`, `uninstall.sh`, `motor-code/actualizar/{SKILL.md,check-update.sh}`, READMEs, kit y manifests. Se cae el footnote del "acrónimo forzado" y el juego de palabras "sabe". **Breaking para installs por curl:** cambian los nombres de comando (`/sabe-*` → `/brain-*`) y el folder del motor; GitHub redirige las URLs viejas, pero al actualizar conviene re-correr el `uninstall.sh` (ya limpia los `sabe-*` viejos en una pasada) y después el `install.sh`. La historia previa del CHANGELOG NO se tocó.
- Tocados: `commands/` (13 renombres a nombre pelado + conserje `brain`), `skills/brain-coach/*`, `install.sh`, `uninstall.sh`, `motor-code/actualizar/{SKILL.md,check-update.sh}`, `README.md`, `README.en.md`, `kit/brain/*` + `kit/skills/*` (brand), `scripts/sync.py`, `VERSION`, `.claude-plugin/{plugin,marketplace}.json`, `CHANGELOG.md`.

## 2.28.0 (2026-06-23)
- **Nuevo comando `/sabe-verify` (kit-skill `verificar`): el gate del entregable.** La capa Verifier del método (destilada del método Karpathy / 3 capas: spec → verificar → entorno). Agarra un output y, antes de darlo por bueno, chequea dos cosas: que cumpla lo que pediste (cobertura, formato, scope) y que sus datos sean reales (números, fechas, citas, referencias, claims de estado), validados contra la fuente, no contra la memoria del modelo. Tres movidas: criterios arriba de todo, segunda mirada con otra IA como crítico (subagente con modelo distinto si el runtime lo permite), y señal externa (chequear el sistema/histórico, no creerle al output). Devuelve veredicto ✅/⚠/❌ con el global = el peor individual. Es model-agnostic, no escribe a archivos, no acumula (idempotente). Complementa `evaluar-skill` (que mejora el SKILL en el tiempo): `verificar` es el gate del ENTREGABLE ahora, y puede pasarle el output a `evaluar-skill` si querés además afinar el skill. El toolkit pasa de 10 a 11 comandos (+ `sabe` y `sabe-coach`).
- **`/sabe-prompt` (kit-skill `prompt-optimizer`): modo spec.** La capa Spec del método. Cuando lo pedís ("entrevistame", "preguntame lo que necesites") o cuando el pedido es muy vago, en vez de adivinar y entregar un prompt que arrastra suposiciones, hace 1-3 preguntas clave en orden objetivo → gusto/criterio → contexto, y recién ahí entrega el prompt con esos datos adentro. Si el pedido ya viene completo, sigue entregando directo (comportamiento default intacto).
- Tocados: `kit/skills/verificar/SKILL.md` (nuevo) + `commands/sabe-verify.md` (nuevo), `kit/skills/prompt-optimizer/SKILL.md` + `commands/sabe-prompt.md` (re-sync), `scripts/sync.py` (par nuevo), `install.sh`, `uninstall.sh`, `kit/brain/ESCALERA.md`, `README.md`, `README.en.md`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.27.0 (2026-06-23)
- **Rename: Agentic Second Brain → SABE.** El producto pasa a tener nombre propio: **SABE = Second-brain Agentic Build Engine** (y la sigla se lee "sabe" → el que sabe: SABE dónde están tus cosas y sabe qué hacer con tus pedidos). Repo/GitHub `agentic-second-brain` → `sabe`; plugin/marketplace `name` → `sabe` (Cowork: `/setup-cowork install sabe@sabe`); los 12 comandos `/asb-*` → `/sabe-*`; skill folder `skills/agentic-second-brain-coach/` → `skills/sabe-coach/` (frontmatter `name: sabe-coach`). URLs y paths actualizados en `install.sh`, `uninstall.sh`, `motor-code/actualizar/`, READMEs, kit y manifests. Se conservan `agentic-second-brain` y `agentic-os` como keywords de categoría y "second brain coach" como alias del trigger. **Breaking para installs por curl:** cambian los nombres de comando (`/asb-*` → `/sabe-*`) y el folder del motor; GitHub redirige las URLs viejas, pero al actualizar conviene re-correr el install y borrar a mano el `agentic-second-brain-coach/` viejo de `~/.claude/skills/`. La historia previa del CHANGELOG NO se tocó.
- Tocados: `commands/` (12 renombres `asb-*` → `sabe-*`), `skills/sabe-coach/*`, `install.sh`, `uninstall.sh`, `motor-code/actualizar/{SKILL.md,check-update.sh}`, `README.md`, `README.en.md`, `kit/brain/{CLAUDE,AGENTS,ESCALERA}.md`, `kit/skills/{redactar,auditar-sistema,documenta,triage}/SKILL.md`, `scripts/sync.py`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.25.0 (2026-06-23)
- **`triage` promovido a comando `/asb-triage`.** Era la única huérfana que es una acción de un tiro y de uso diario (el brief del día); inconsistente que `/asb-doc` existiera y triage no. Ahora es comando (necesita al menos el mail conectado por MCP). Quedan 2 skills sin comando a propósito: `crear-skill` (pedagógica, N3) y `evaluar-skill` (meta-mantenimiento, N6).
- **`triage` ahora usa/persiste su referencia en el brain.** Lee tu contexto (identidad + proyectos activos) para priorizar el brief, y guarda tu referencia de triage (`2. Áreas/yo/triage.md`: fuentes + prioridades) la primera vez para reusarla, con el mismo contrato día-cero (persiste solo si hay brain escribible, nunca toca el kit read-only).
- **Nuevo `scripts/sync.py`: fuente única para el body de los comandos del toolkit.** El body vive en la kit-skill; el comando = su frontmatter + la línea de intro + el body de la kit-skill, generado por el script. `python3 scripts/sync.py` regenera, `--check` falla si algún par está desincronizado. Mata el riesgo de que las dos copias driftearan a mano. Verificados los 10 pares comando↔kit en sync.
- Tocados: `commands/asb-triage.md` (nuevo), `kit/skills/triage/SKILL.md`, `scripts/sync.py` (nuevo), `install.sh`, `uninstall.sh`, `README.md`, `README.en.md`, `kit/brain/ESCALERA.md`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.24.0 (2026-06-23)
- **El README oficial pasa a ser el español.** El método está escrito en rioplatense, así que el README por defecto del repo (`README.md`) ahora es el español; el inglés se movió a `README.en.md` como traducción secundaria. Resuelve la rareza de un README en inglés describiendo un método en español. (La migración english-first del método sigue pendiente, aparte.)
- Tocados: `README.md` (ahora español), `README.en.md` (nuevo), `README.es.md` (eliminado), `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.23.0 (2026-06-23)
- **Fix día-cero: el toolkit ya no intenta escribir en el kit read-only del plugin.** Un usuario corrió `/asb-write` sin brain armado; `redactar` confundió el `kit/brain/` del plugin (plantilla, read-only) con el brain del usuario, chocó con "Read-only file system" y se trabó pidiendo conectar carpeta. Regla nueva para todo el toolkit con estado: el `kit/brain/` del método NUNCA es destino de guardado, y lo que persiste, persiste solo si hay brain escribible.
  - **`redactar` (`/asb-write`):** sin brain escribible, modo un solo tiro (aprende la voz de los ejemplos para ESE texto, escribe ahora, no persiste) y ofrece armar el brain con `/asb-coach` para acordarse. Con brain, guarda `mi-estilo.md` en `2. Áreas/yo/` como siempre.
  - **`panel` / `council`:** el log de corrida (`skills/<n>/runs/`) ahora es opcional: se escribe solo si hay brain escribible; día cero se saltea y la corrida sigue normal.
  - **`documenta` / `auditar-sistema`:** si no hay sistema todavía, no rutean/auditan; lo dicen claro y ofrecen armarlo con `/asb-coach`.
- Cada cambio se aplicó a las dos copias sincronizadas (kit + comando), verificadas byte-idénticas.
- Tocados: `kit/skills/{redactar,panel,council,documenta,auditar-sistema}/SKILL.md` + `commands/asb-{write,panel,council,doc,audit}.md`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.22.0 (2026-06-23)
- **README (EN/ES) afinado tras review de Bruno + un panel de 5 lentes (idiomas, higiene, contrarian, destinatario, editor).**
  - **Install con un solo comando visible, `/asb`** (antes `/asb` + `/asb-coach`). Y `/asb` ahora **arranca el coach directo** cuando no hay sistema (antes solo apuntaba a `/asb-coach`): el usuario nuevo no queda dando vueltas.
  - **Cowork install corregido** a `/setup-cowork install agentic-second-brain@agentic-second-brain` (antes el baile viejo de `/plugin marketplace add` + `/plugin install`), con nota de que el nombre se repite porque es `plugin@marketplace`.
  - **Intro reframeado a "carpeta compartida"** (los dos la leen y editan) pero conservando el filo: el agente es el que trabaja desde ella. Se sacó la sección "What this is not".
  - **"How it works" + "What gets installed" fusionados** en una sola sección, benefit-first (la ventana de contexto queda barata), con la arquitectura PARA y el árbol como evidencia. Trim de redundancia con Skills/Portability. Árbol con nota "starter names, rename to taste".
  - Nota de idioma reducida a un link al otro README.
- **Pendiente declarado (la migración grande): english-first del método entero.** El README es inglés pero las carpetas/archivos/skills del kit + el coach siguen en español (spanglish que ve el usuario nuevo: `1. Proyectos/`, `2. Áreas/yo/`, `ESTADO.md`, `crear-skill`, etc.). Es una migración acoplada (~30 archivos: rename de carpetas/archivos + traducir las 12 skills + el coach + plantillas + paso de idioma en el coach). No se hace a medias porque genera más spanglish. Va como pasada dedicada.
- Tocados: `README.md`, `README.es.md`, `commands/asb.md`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.21.0 (2026-06-22)
- **Los 9 comandos del toolkit ahora son self-contained (contenido completo inline).** Antes eran wrappers finos que mandaban a leer `kit/skills/X/SKILL.md`: en el menú de Cowork se veían vacíos, y la indirección podía fallar si la ruta no resolvía (el riesgo #1 que marcó la ortiva). Ahora cada `/asb-*` trae el skill entero adentro: se ve completo y siempre anda, sin depender de resolver un path.
- **Las copias del kit se conservan** (sirven para activar la skill en el brain del usuario y para portabilidad a Codex/Cursor). El body del comando y el del kit quedan idénticos: misma fuente, copiada en los dos runtimes (mantener en sync al editar).
- **De paso, em-dashes limpiados** en las 9 skills del toolkit (las dos copias), salvo el literal de anti-slop que nombra el carácter a propósito.
- Sin cambios en `/asb` (hub) ni `/asb-coach` (delega al skill del coach, que ya se ve completo como habilidad aparte).
- **READMEs (EN/ES) reescritos para vender mejor** (tras un panel de 4 lentes): el toolkit y la prueba van arriba de la teoría, se sumó un antes/después de la "segunda sesión" (el gancho ahora tiene ejemplo), un bloque "qué NO es" (vs PKM / vs framework de dev / vs Claude pelado), se sacó la jerga "capa horizontal/vertical", y se dedupló la estructura de carpetas (se mostraba 3 veces) y el catálogo de skills (estaba arriba y abajo). Pasados por anti-slop: fuera el "no es X, es Y" del intro y em-dashes a dos puntos en español.
- **`.gitignore` despersonalizado:** se sacó el comentario que nombraba el "Second Brain" y la línea `_bmad/custom/*.user.toml` (no aplica a este repo); queda solo el ignore genérico de `.brain` y `CLAUDE.local.md`.
- Tocados: los 9 `commands/asb-{slop,write,prompt,panel,council,deck,audit,doc,simple}.md` (ahora full) + sus 9 `kit/skills/*/SKILL.md`, `README.md`, `README.es.md`, `.gitignore`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.20.0 (2026-06-22)
- **"Entrada y sistema" simplificada de 4 comandos a 2.** Se eliminaron `/asb-setup` y `/asb-escalera`: eran sub-funciones del coach disfrazadas de comando. El modelo queda **un hub + un motor**:
  - **`/asb`** (hub): muestra el toolkit y, si ya tenés sistema, baja una línea de dónde vas parado (absorbió el vistazo de `/asb-escalera`). Si no tenés, te manda a `/asb-coach`.
  - **`/asb-coach`** (motor): arma o resetea la base (idempotente, absorbió `/asb-setup`), te ubica, enseña, propone el próximo paso y mantiene la escalera.
  - El toolkit (9) queda igual. **Total: 13 → 11 comandos.** Se actualizaron `install.sh`, `uninstall.sh`, los fallbacks de los 9 comandos (apuntan a `/asb-coach`) y los READMEs (EN/ES).
- Tocados: `commands/` (eliminados `asb-setup.md` y `asb-escalera.md`; `asb.md` reescrito; `asb-coach.md` + los 9 fallbacks), `install.sh`, `uninstall.sh`, `README.md`, `README.es.md`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.19.0 (2026-06-22)
- **Familia de comandos unificada a `/asb-*` + una sola puerta de entrada.** Se resolvió la confusión de nombres mezclados y dos comandos para lo mismo.
  - **Renombrados:** `/agentic-second-brain-coach` → `/asb-coach`, `/agentic-second-brain-setup` → `/asb-setup` (se eliminó el duplicado largo), `/escalera` → `/asb-escalera`. `/asb` queda como la puerta de entrada recomendada. El folder interno del motor (`skills/agentic-second-brain-coach/`) NO se renombró: es plomería invisible y renombrarlo tocaría todas las rutas de resolución del kit. Se actualizaron las menciones slash en READMEs, kit/brain, reference, install.sh y los comandos; los paths del filesystem quedaron intactos.
  - **Fix:** `/asb-coach` ahora SÍ se instala en Code (estaba ausente del array `COMMANDS` del install.sh; el comando del coach no se copiaba en Code).
- **El coach y la escalera ahora conocen el toolkit (antes vivían en universos separados).** El coach abre con una sección que explica que el toolkit `/asb-*` ya está listo desde el día cero (capa horizontal) aparte de la escalera (capa vertical), y que "activar" un skill es para hacerlo propio/editable, no para usarlo. La `ESCALERA.md` ahora anota cada skill con su comando `/asb-*` equivalente y suma las 4 nuevas (prompt-optimizer, council, documenta, simple): 12 skills mapeadas.
- **`redactar` (`/asb-write`) ya no promete de más.** Si no tenés tu perfil de voz cargado, lo dice claro ("todavía no tengo tu voz") y ofrece armarlo con 2-3 ejemplos tuyos (mails, mensajes) en vez de simular tu tono escribiendo genérico. La descripción del comando se alineó.
- **Pulido de onboarding:** `/asb` ordena el menú con un "empezá por acá" (slop/prompt, valor en 30 segundos); `/asb-deck` vende el diferencial (por etapas, no te tira el deck de una); los READMEs aclaran que el toolkit corre en Cowork y Code, y que algunas skills del catálogo (crear-skill, triage, evaluar-skill) no tienen comando suelto.
- Tocados: `commands/` (renombres + `asb.md`, `asb-deck.md`, `asb-write.md`, `asb-coach.md`, `asb-escalera.md`, `asb-setup.md`), `skills/agentic-second-brain-coach/SKILL.md`, `kit/brain/ESCALERA.md` + `CLAUDE.md` + `AGENTS.md`, `kit/skills/redactar/SKILL.md`, `reference.md`, `install.sh`, `README.md`, `README.es.md`, `VERSION`, `.claude-plugin/*`, `CHANGELOG.md`.

## 2.18.0 (2026-06-22)
- **Dos comandos más en el toolkit: `/asb-doc` y `/asb-simple`.** El pack pasa de 9 a 11 comandos y el kit de 10 a 12 skills.
  - **`/asb-doc` → skill `documenta`:** forcing-function de cierre. Barre la conversación entera y rutea lo durable a su lugar canónico DENTRO del brain (Log de decisiones del proyecto, estado vivo, inbox, MEMORIA, como-trabajo, mi-estilo). Interno directo, externo con confirmación. Cierra con manifiesto item|destino|status. Portado y despersonalizado (sin Notion-sync, Sheets, gws ni paths personales).
  - **`/asb-simple` → skill `simple`:** versión liviana y sobria de "rot". Un solo tiro (no modo sticky): baja el estado de la charla en ≤5 líneas separando "qué hacés vos" / "qué sigo yo", para reengancharte cuando perdiste el hilo. Sin la persona de quemado.
  - Mismo patrón que el resto del pack: comando fino que carga el skill del kit; disponible en Cowork y Code; `install.sh` actualizado.
- **Deck (`ppt-builder`) sincronizado con la versión en uso (`building-blocks`).** Se alinearon los defaults del perfil de profundidad por etapa (columna Historia) a la práctica actual: Deck Historia liviano (era full), Post Historia liviano, Carrusel/video Historia liviano→full. El resto del skill del kit ya era una adaptación pública limpia (equivalente o más rica), no hizo falta tocarlo.
- Tocados: `commands/asb-doc.md` (nuevo), `commands/asb-simple.md` (nuevo), `commands/asb.md`, `kit/skills/documenta/SKILL.md` (nuevo), `kit/skills/simple/SKILL.md` (nuevo), `kit/skills/ppt-builder/SKILL.md`, `install.sh`, `VERSION`, `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `README.md`, `README.es.md`, `CHANGELOG.md`.

## 2.17.0 (2026-06-22)
- **Toolkit de comandos `/asb-*`: valor el día cero, sin esperar la escalera.** El plugin ahora trae un set de slash commands que funcionan apenas lo instalás, antes de armar nada. Ataca el cold-start: la persona siente valor en el primer minuto, no después de subir escalones. Es la capa horizontal (herramientas genéricas, iguales para todos); el coach sigue siendo la capa vertical (tu sistema personal). Usar estas herramientas es además la forma más rápida de entender qué es un skill antes de construir el tuyo.
  - **9 comandos nuevos (`commands/`):** `/asb` (conserje: lista el toolkit y rutea al coach), `/asb-setup` (atajo de setup), `/asb-slop`, `/asb-write`, `/asb-panel`, `/asb-council`, `/asb-prompt`, `/asb-deck`, `/asb-audit`. Cada uno es un wrapper fino que carga el skill del kit correspondiente (una sola fuente de verdad, sin duplicar). Resolución de ubicación del kit: `${CLAUDE_PLUGIN_ROOT}` (Cowork), `~/.claude/skills/.../kit` (Code), o relativo (dev).
  - **2 skills nuevas en el kit:** `council` (concilio de 5 asesores, orquestador, DECIDE; el hermano de `panel`, que solo muestra ángulos) y `prompt-optimizer` (pedido crudo a prompt pegable, model-agnostic). Despersonalizadas para uso público. El kit pasa de 8 a 10 skills.
  - **Disponibles en Cowork (plugin: `commands/`) y en Code (curl: `~/.claude/commands/`).** `install.sh` copia los 9 comandos y bundlea las 2 skills nuevas.
  - No se tocó el motor del coach ni la escalera: el toolkit es 100% aditivo.
- Tocados: `commands/asb*.md` (9 nuevos), `kit/skills/council/SKILL.md` (nuevo), `kit/skills/prompt-optimizer/SKILL.md` (nuevo), `install.sh`, `VERSION`, `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `README.md`, `README.es.md`, `CHANGELOG.md`.

## 2.16.0 (2026-06-22)
- **Rename: Personal Agentic OS → Agentic Second Brain.** Bruno revierte la convención plana del 2.15.0 y le pone nombre propio al producto (decidido con la contra a la vista: nada comunicado todavía, no busca marca propia, prioriza legibilidad). Repo/local/GitHub `personal-agentic-os` → `agentic-second-brain`; plugin/marketplace `name` → `agentic-second-brain`; comandos `/agentic-os-coach` → `/agentic-second-brain-coach` y `/agentic-os-setup` → `/agentic-second-brain-setup`; skill folder `skills/agentic-os-coach/` → `skills/agentic-second-brain-coach/` (frontmatter `name: agentic-second-brain-coach`). URLs y paths actualizados en `install.sh`, `uninstall.sh`, `motor-code/actualizar/`, READMEs, kit y manifests. Se conserva `agentic-os` como keyword de categoría y "second brain coach" como alias del trigger. **Breaking para installs por curl:** cambian los nombres de comando. La historia previa del CHANGELOG NO se tocó.
- **Pendiente de comunicación (fuera de este rename mecánico):** el pitch de los READMEs/manifests todavía lleva el contraste "no es un second brain para que leas, es tu OS", que ahora pelea con el nombre nuevo. Masajearlo es decisión de comunicación, va por el workspace de Drive.

## 2.15.0 (2026-06-22)
- **Rebrand: SecondBrain → Personal Agentic OS.** Se renombró el producto y todos sus identificadores. Repo `secondbrain-claude` → `personal-agentic-os`; plugin/marketplace `name` → `personal-agentic-os`; comandos `/second-brain-coach` → `/agentic-os-coach` y `/second-brain-setup` → `/agentic-os-setup`; skill folder `skills/second-brain-coach/` → `skills/agentic-os-coach/` (frontmatter `name: agentic-os-coach`). URLs y paths actualizados en `install.sh`, `uninstall.sh`, `motor-code/actualizar/`, READMEs, kit y plugin manifests. Se conservó `second-brain` como keyword (SEO) y "second brain coach" como alias natural del trigger. La historia previa del CHANGELOG NO se tocó.
- **Pitch copy:** READMEs (EN/ES) y descripciones de plugin/marketplace reescritos alrededor de "personal agentic OS" (el intro lidera con la categoría; "second brain" queda como contraste/capa). Fix de paso: paso de install duplicado en el README EN. Pendiente: decks del workshop y post de LinkedIn (piezas de difusión, fuera del repo).

## 2.14.0
- **Dos comandos nuevos: `/second-brain-setup` y `/escalera`.** Inspirados en el patrón de Piero Sierra (SecondBrain KB).
  - **`/second-brain-setup`** — entrada dedicada al setup inicial, separada del coach. Idempotente: puede correrse de nuevo para reconfigurar sin pisar lo existente. Muestra un diagnóstico claro (qué existe vs qué falta), pregunta lo mínimo indispensable y arma lo que falta con OK del usuario. Pensado para onboarding explícito o para el que quiere saber "qué tengo configurado".
  - **`/escalera`** — vista rápida del progreso (nivel, barra, logros, próximo paso) sin entrar al flujo completo del coach. Si el usuario dice que ya hizo algo, lo tacha en `ESCALERA.md` en el acto.
  - Disponibles en Cowork (plugin: `commands/`) y en Code (curl: `~/.claude/commands/`). `install.sh` ahora los copia automáticamente.
- Tocados: `commands/second-brain-setup.md` (nuevo), `commands/escalera.md` (nuevo), `install.sh`, `VERSION`, `CHANGELOG.md`.

## 2.13.4
- **El coach hace un check de arranque del entorno antes de dejar laburar (fix #1 del debrief del workshop 2026-06-20).** En la primera entrega en vivo el cuello de botella nunca fue el concepto: fue el setup. Ahora el coach corre un **pre-flight** al tope del flujo, en toda invocación (también para un SB ya armado), que **avisa y guía, no bloquea**:
  - **Check 1 — sync a la nube:** detecta por ruta absoluta si la carpeta del brain cae fuera de un root sincronizado (Drive / iCloud / Dropbox / OneDrive) — Desktop, Documents, Downloads, disco/partición local → 🚩 riesgo de perder todo. Avisa y ofrece moverla; si el usuario lo pospone, lo registra (`Sync: local (avisado)`) y no machaca de nuevo.
  - **Check 2 — carpeta apuntada y con acceso:** corta el "arrancar en bolas" (sin working directory / sin acceso a la carpeta). Guía distinto según el cliente (Cowork: New task + acceso a la carpeta; Code: confirma el `cwd`/pregunta dónde está el brain).
  - **Aclaración de UI de Cowork (cuando hay confusión):** New task ≠ la vieja sección "Proyectos"; y Habilidades (skills) vs Conectores (MCP).
- **`ESTADO.md` suma el campo `Sync:`** (plantilla del kit + ejemplo del coach) para registrar el estado de sincronización y evitar repetir el aviso. Output esperado y Señales del coach actualizados.
- Tocados: `skills/second-brain-coach/SKILL.md`, `kit/brain/ESTADO.md`, `VERSION`, `CHANGELOG.md`.

## 2.13.3
- **Dos skills de uso actualizados desde sus versiones en uso real (no se toca ni el motor ni el brain).**
  - **`ppt-builder`:** se portaron las mejoras del orquestador de comunicación en uso. Nuevo: **bloqueo duro entre etapas** (no scaffoldear la siguiente aunque sobre contexto; material futuro → `[PENDIENTE]`), **regla de salida de la Etapa 1** (no adelantar índice/copy/estructura), **Copy partido en 3 sub-pasos** (draft → voz vía `redactar` → limpieza vía `anti-slop`) más consolidar las imágenes pendientes, las **slides emergen del storyboard** de Historia, y la Etapa 2 (Historia) fusiona "por qué importa (el stake)" con el storyboard de bloques. Fix: el camino de **Gamma** ahora aclara que no importa `.md` ni texto (solo paste o `.docx`); antes sugería un `.md` que no se puede subir.
  - **`panel`:** se sumó la **bajada** (paso nuevo). Después del mapa de ángulos neutro, Panel baja una lectura accionable (propuesta + oportunidades + pasos sugeridos), marcada como sugerencia y no veredicto, y recién ahí devuelve la pelota. El guardrail de neutralidad ahora aplica explícitamente al MAPA y no a la bajada; el schema del log suma el campo `bajada`. Panel sigue sin decidir: sugiere y devuelve la pelota.
- Tocados: `kit/skills/ppt-builder/SKILL.md`, `kit/skills/panel/SKILL.md`, `VERSION`, `CHANGELOG.md`.

## 2.13.2
- **Menú del plugin = solo el coach (Cowork más limpio).** Antes el plugin mostraba 3 ítems (`second-brain-coach`, `actualizar`, `migrar-de-claude-projects`); para un usuario nuevo, los otros dos son ruido. Ahora el motor ACTIVO es **un solo skill, el coach**:
  - **`migrar` se metió adentro del coach:** dejó de ser un skill suelto y pasó a ser un doc del coach (`migracion.md`) que el coach sigue cuando traés tus Projects de Claude. El menú no lo muestra; el coach lo hace cuando se lo pedís.
  - **`actualizar` salió del plugin:** vive en `motor-code/` (fuera del `skills/` que escanea el plugin). Es Code-only (en Cowork el plugin se autoactualiza); el curl lo sigue instalando global para Code.
- Coach y `reference.md` ajustados: los ejemplos de "abrí un skill para ver su anatomía" (N3) y "agendá una rutina" (N4) ya no apuntan a `actualizar` (que en Cowork no existe), sino a `crear-skill` y `auditar-sistema`.
- Tocados: estructura (`skills/migrar-de-claude-projects/SKILL.md` → `skills/second-brain-coach/migracion.md`; `skills/actualizar` → `motor-code/actualizar`), `install.sh`, `second-brain-coach/SKILL.md` + `reference.md`, `uninstall.sh`, ambos READMEs, `marketplace.json`.

## 2.13.1
- **Consistencia Cowork ↔ Code: el coach arma tu brain en los dos, preguntando.** Antes el `install.sh` (curl) scaffoldeaba tu carpeta solo, sin preguntar, lo que chocaba con la regla "propone, vos decidís". Ahora el `install.sh` instala **solo el método** (motor + kit) y no toca tu carpeta; el brain lo arma el coach con tu OK, igual que en Cowork. Los dos caminos quedan idénticos: instalás el método → `/second-brain-coach` → el coach invita/pregunta por la carpeta y arma con vos, de a un escalón.
- **Fix de sync del marketplace:** el `source` pasó de `"."` a `"./"`. Un source relativo tiene que arrancar con `./`; con `"."` Cowork tiraba "Error al sincronizar el marketplace" al validar el manifiesto.
- Tocados: `install.sh` (saca el scaffolding del brain + ajusta el mensaje final; queda como "instalar el método" a secas), `second-brain-coach/SKILL.md` ("Cowork o Code" + Bootstrap: el coach arma en los dos, preguntando), ambos READMEs ("Qué toca"), `marketplace.json`.

## 2.13.0
- **Instalación como plugin para Cowork (sin terminal), sin perder el curl.** El repo pasa a ser también un **plugin/marketplace**: en Cowork se instala desde la UI de plugins (agregar `brunogiel/secondbrain-claude` + Install), sin `curl`, sin zip, sin git. El **`curl` sigue igual para Claude Code** (probado end-to-end con el layout nuevo). Resuelve la fricción real: el `install.sh` necesitaba una terminal que el de Cowork no tiene. Bonus: el plugin se actualiza solo.
- **Layout flat y a la vista (el repo ES el plugin, `source: "./"`).** Nada queda enterrado bajo un `plugins/secondbrain/...`: abrís el repo y ves todo. Reorganización en tres bloques claros, separando lo que antes estaba mezclado adentro del coach:
  - `skills/` → **el motor** (los 3 skills que se activan: `second-brain-coach` + sus piezas, `actualizar`, `migrar-de-claude-projects`).
  - `kit/brain/` → **los templates** del brain, espejo de PARA (`identidad/`, `recursos/`, `inbox/` + los archivos raíz).
  - `kit/skills/` → **el catálogo de skills de uso** (redactar, anti-slop, ...). Skills, no templates. Quedan dormidos: el plugin solo activa lo que está en `skills/` de la raíz, no recursea, así que el catálogo no se autoactiva.
  - Nuevos: `.claude-plugin/marketplace.json` (source "./") + `.claude-plugin/plugin.json` + un comando `/second-brain-coach`.
- **`anti-slop` deja de parecer duplicado.** Son dos cosas distintas y ahora en lugares distintos y rotulados: el **skill** `anti-slop` (en `kit/skills/anti-slop/`) y su **doctrina** `anti-slop-writing.md` (en `kit/brain/recursos/`, se instala como Recurso). Mismo patrón que `crear-skill` (skill) + `arquitectura-skills.md` (doctrina que lee).
- **El coach arma el brain solo en Cowork.** Como ahí no corre `install.sh`, el bootstrap (carpetas + archivos base) lo hace el coach copiando desde su `kit/brain/`, respetando lo que ya exista y **siempre con OK explícito** (invita a crear/elegir la carpeta, no la crea de prepo). En Code lo sigue haciendo el `install.sh`, que además bundlea el kit con el coach (`~/.claude/skills/second-brain-coach/kit/`) para que el coach lo use después.
- **Robustez (tras un panel de revisión):**
  - *Ubicación del kit resiliente:* el coach ubica su `kit/` probando en orden (`${CLAUDE_PLUGIN_ROOT}/kit/` en Cowork → relativo a su `SKILL.md` si la var no resuelve → `~/.claude/skills/.../kit/` en Code), así el bootstrap de Cowork no depende de una sola variable. La ubicación se define una vez (en «Dónde vive cada cosa») en lugar de repetir la ruta cruda en 3 lados.
  - *Reemplazo atómico del kit en `install.sh`:* copia el kit nuevo y recién después hace el swap, así nunca queda una ventana sin kit si algo falla a mitad. Aclarado que el kit es contenido del método (refrescarlo es correcto), no de tu brain.
  - *No forzar:* coach y comando refuerzan que no se crea carpeta ni archivo sin un "dale".
- **Migración (camino viejo "git clone + abrir la carpeta"):** ese atajo (el coach venía adentro de `.claude/skills/` del repo) se reemplaza por el plugin. Si lo usabas así, hacé `git pull` y o bien instalá el plugin (`/plugin install secondbrain@secondbrain-claude`) o corré `install.sh` una vez para reactivar el motor.
- **Coach + doctrina path-agnósticos.** Las referencias dejan de ser rutas fijas (`~/.claude/skills/...`, que solo aplican en Code) y pasan a ser relativas ("hermano de tu `SKILL.md`", "el `kit/` que viaja con el método"), así andan igual como plugin (Cowork) o global (Code). Mismo ajuste en `reference.md` y `migrar`. `actualizar` queda marcado como la vía de Code.
- **`install.sh` reescrito** para el layout nuevo (lee de `skills/` + `kit/`); su comportamiento para Code es idéntico (motor global + scaffolding + scripts). `uninstall.sh` no cambia (saca solo el motor global de Code; en Cowork se saca el plugin desde la UI).
- Tocados: estructura del repo (move con historia), `install.sh`, `second-brain-coach/SKILL.md` + `reference.md`, `actualizar/SKILL.md`, `migrar-de-claude-projects/SKILL.md`, ambos READMEs ("Instalación" en dos caminos + "Qué toca" + "Qué trae adentro"), `marketplace.json` + `plugin.json` + comando nuevos.

## 2.12.0
- **Catálogo "📦 Todo lo que trae el kit" dentro de la `ESCALERA.md`.** Un solo lugar donde el usuario ve **lo que ofrece SecondBrain y maneja** y chequea qué tiene: los **archivos base** (CLAUDE.md, ESTADO, identidad, INBOX, doctrinas…) y los **8 skills de uso**, cada uno con su checkbox, una línea de qué hace, su frase gatillo y el nivel donde aparece. El motor (coach + `actualizar` + `migrar`) NO se lista: es global e invisible, no lo gestiona el usuario. Resuelve un agujero real: como los skills de uso se suman de a poco, el usuario no tenía dónde ver el menú completo ni saber qué le faltaba. Va unificado en la escalera (no un archivo nuevo) para no sumar otro archivo a la carpeta.
- **El coach mantiene el catálogo.** Disparos nuevos: *"¿qué skills tengo?"*, *"¿qué skills hay?"*, *"¿qué trae el kit?"*, *"¿los tengo todos?"* → sincroniza las marcas con la realidad (mira `skills/` + la tabla "Mis skills"), lo muestra y ofrece sumar el que sirva. Cada vez que activa un skill de uso lo tacha también acá; el Paso 8 (dejar el estado al día) lo incluye.
- Tocados: `templates/ESCALERA.md` (sección de catálogo + puntero en la intro), `second-brain-coach/SKILL.md` (frontmatter + "Disparos del catálogo" + "Sumar un skill de uso" + Paso 8) y ambos READMEs (bullet de `ESCALERA.md`). `install.sh` no se toca: la `ESCALERA.md` ya se instala.

## 2.11.0
- **Modo "ya tengo un sistema" en el coach (adoptar sin migrar).** Antes el "adoptar" igual te atornillaba el esqueleto SB (PARA + `ESTADO`/`ESCALERA`) encima de tu carpeta. Ahora el caso (a) del coach se parte en dos: **(a1)** sistema suelto o a medias → ofrece ordenarlo hacia PARA (como antes); **(a2)** sistema propio y ordenado → **no migra nada**, lee tu estructura, te la mantiene y te propone 2-3 mejoras *en tu propia estructura*, opt-in, sin renombrar nada.
- **Nuevo principio en la doctrina del coach: "Dirección, no estructura obligatoria".** El valor del método son principios (router al arrancar / identidad / captura / contexto por proyecto / ruteo / proponer-no-hacer), no los nombres de carpeta de PARA. PARA es el empaque default para el que arranca de cero, no el requisito.
- **Lo único no-negociable: la estructura mapeada en el router.** Si ya hay un router (`CLAUDE.md`/`AGENTS.md`) que describe dónde vive cada cosa, ese es el contrato y se usa tal cual. Si no, el coach valida la estructura con la persona y la escribe en su `CLAUDE.md` con SUS nombres. El mapeo es obligatorio (las mejoras encima son opt-in): sin router que conozca la estructura, el asistente vuelve a adivinar. La checklist se tilda **por equivalente** (un archivo de identidad cuenta aunque no se llame `sobre-mi`).
- **`uninstall.sh` nuevo + sección de transparencia "Qué toca (y cómo deshacerlo)" en ambos READMEs.** Desinstalar saca SOLO el motor global (`~/.claude/skills/`: coach + `actualizar` + `migrar`); tu carpeta/brain no se toca. El instalador ya era no-destructivo (nunca pisa un archivo que ya tenés); ahora está documentado explícito, para el que audita su propio sistema. Confirmación segura tanto en pipe (`SB_YES=1`) como interactivo.
- **Garantía de update explícita en `actualizar`:** sección nueva "Tu carpeta no se toca (solo el motor global)". Actualizar refresca solo el motor global, nunca pisa un archivo de tu carpeta. Si editaste un doc que ya tenías (tu `CLAUDE.md`, `arquitectura-skills.md`, etc.), te quedás con el tuyo; la versión nueva de ese doc se trae aparte solo si la pedís.
- **Framing de bajo compromiso en el README** ("¿Ya tenés un sistema?"): no es destructivo y es reversible, así que la movida honesta es instalarlo, probarlo y quedarse con lo que sirve. Sin migrar ni decidir nada grande de entrada.
- Tocados: coach (`second-brain-coach/SKILL.md`: nueva sección de doctrina + caso (a) partido en a1/a2 + Paso 1 respeta el router como contrato), `actualizar/SKILL.md` (garantía de update), `uninstall.sh` (nuevo) y ambos READMEs (bloques "¿Ya tenés un sistema?" + "Qué toca / cómo deshacerlo"). `install.sh` no se toca: ya era no-destructivo.

## 2.10.1
- **`council` reemplazado por `panel`** (mejor encaje como ejemplo de orquestador multi-agente del N5). En vez de DECIDIR por vos (council sintetizaba un veredicto), `panel` trae 2-5 reviewers con lentes distintas sobre el MISMO artefacto (un PRD, mail, doc, copy, propuesta), te muestra los ángulos y dónde coinciden/se contradicen, y te devuelve la pelota: vos decidís qué cambiás. Trae catálogo de 9 lentes, dos modos (deliberado/directo) y guardrail de neutralidad (reporta coincidencias como cuenta cruda, sin lenguaje de recomendación). Swap en `install.sh`, coach (N5 + "cuándo ofrecer"), `reference.md`, `arquitectura-skills.md`, `ejemplos.md` y ambos READMEs. El catálogo de skills de uso sigue en 8.

## 2.10.0
- **Nuevo skill `council`** (orquestador multi-agente, basado en el LLM Council de Karpathy): corre una decisión por 5 asesores con lentes distintas, peer-review anónimo entre ellos y síntesis de un chairman. Es el **segundo ejemplo de orquestador del N5** (multi-agente, junto a `ppt-builder` que es el de estado), y de paso resuelve un ref colgado: `reference.md` y `arquitectura-skills.md` lo citaban pero no se enviaba. Catálogo de skills de uso → 8. Sumado al `install.sh`, al coach (N5 + "cuándo ofrecer") y a ambos READMEs.
- **`dev-prefs.md` deja de ser un stub vacío:** ahora viene con un bloque de **reglas universales de ingeniería de fábrica** (tamaño de archivo, nombres, imports, secretos, logs, comentarios, código muerto, testing, performance), agnósticas al stack, más el andamiaje para completar lo tuyo. Así el escalón "si programás" arranca con baterías, no con `<...>`.
- **Nuevo Recurso `3. Recursos/anti-slop-writing.md`:** la doctrina completa detrás del skill `anti-slop` (las 5 reglas con listas negras español+inglés, ejemplos antes/después, guía anti-overfitting y quick check). Hasta ahora el skill `anti-slop` venía en el kit pero su doctrina de fondo no viajaba; ahora se instala como Recurso (igual que `arquitectura-skills.md`) y el skill la lee si está. Sumado al `install.sh` y a ambos READMEs.
- **Fixes de consistencia** (la lista de skills de uso quedó stale en varios lados tras sumar `ppt-builder` en 2.9.1 y ahora `council`): ahora figuran los **8** en los dos READMEs, en `reference.md` y en `ejemplos.md`.
- **Fix:** ambos READMEs decían escalera "0→5"; la real es **0→6** desde 2.9.0.
- **Fix:** el skill `anti-slop` titulaba "Las 4 reglas" y listaba 5 → "Las 5 reglas".
- **Higiene:** sacadas menciones al autor por nombre en notas de dev del propio CHANGELOG.

## 2.9.1
- **Nuevo skill `ppt-builder`** (versión despersonalizada de un orquestador de comunicación de un SB en uso real): arma una pieza de comunicación —deck/ppt por default, también post/video/carrusel/landing— en 5 etapas (Brief → Historia → Estructura → Copy → Asset), una a la vez con tu OK. Es el **orquestador de ejemplo del Nivel 5**: no hace todo solo, coordina e invoca `redactar` + `anti-slop` (copy) y el skill de pptx (asset). Cierra el TODO que dejaba el N5 sin ejemplo concreto. Catálogo de skills de uso → 7. Sumado al `install.sh`, al coach (N5) y a los READMEs.

## 2.9.0
- **Escalera ampliada a 0→6** (integra el trabajo de una sesión paralela, mergeado limpio sobre la topología global):
  - **N4 "El sistema trabaja para vos":** rutina + **conectar una herramienta por MCP** (mail/calendario) para que `triage` arme el brief con datos reales. No requiere programar.
  - **N5 "Orquestás":** qué es un orquestador (un skill que reparte a otros skills/subagentes y junta) — usás uno de ejemplo y armás el tuyo.
  - **N6 "Mantenés el sistema":** `auditar-sistema` (salud) + `evaluar-skill` (afinar). "Un sistema que no se revisa se pudre callado."
  - El **split código/contexto** pasa a ser una **rama opcional** ("si programás"), no un nivel que todos pasan.
- **`ESCALERA.md`** refleja la escalera 0→6 + el tip "preguntame lo que necesites primero" (que te entreviste en vez de adivinar el prompt).
- **Doctrina de skills más rica** (`arquitectura-skills.md`): "Si no se dispara" (debug: preguntá '¿cuándo usarías el skill X?'), "Cómo se arma un orquestador (N5)", "no hornees el tono adentro del skill". `crear-skill`: "arrancá de lo que ya hiciste (las 3 veces de la regla)" + paso de verificar el disparo.
- README (ambos) y `reference.md` actualizados a la escalera 0→6.

## 2.8.0
- **Todo el método a global; el SB queda con SOLO tu contenido (adiós `.secondbrain/`).** Dos baldes claros: el **método** se instala global (como una app) y tu **brain** (la carpeta) tiene solo lo tuyo.
  - El **coach lleva sus piezas adentro** de su carpeta global (`~/.claude/skills/second-brain-coach/`): `reference.md`, `plantilla-proyecto.md`, `ejemplos.md`, el catálogo `skills-disponibles/` y `VERSION`/`CHANGELOG`. Es el patrón de archivos bundled que el propio kit predica.
  - El SB del usuario ya **no tiene `.secondbrain/`**: solo `CLAUDE.md` + `ESTADO.md` + `ESCALERA.md` + `AGENTS.md`, las carpetas PARA + `0. Inbox`, la identidad, y `skills/` (los skills de uso, visibles).
  - Trade-off: el brain deja de ser 100% autocontenido — el método se instala por máquina (app), tu contenido sincroniza por Drive. La portabilidad del contenido + los skills (tabla del `CLAUDE.md`) no se toca.
- `install.sh`, coach, doctrina (`reference.md` §14), templates y READMEs reescritos al modelo de 2 baldes. `actualizar`/`check-update.sh` leen la `VERSION` instalada global (con `$HOME`, no `~` entre comillas).

## 2.7.1
- **Sacados `abrir-sesion` y `cerrar-sesion`** del catálogo: su valor ya está cubierto por el coach + `ESTADO.md` + `ESCALERA.md`. El catálogo de skills de uso queda en **6** (redactar, anti-slop, triage, crear-skill, evaluar-skill, auditar-sistema). El "briefear al abrir" lo hace el coach; el "capturar al cerrar" pasa a ser un **hábito** (dejar `ESTADO.md` + "próximo paso" al día), no un skill ceremonial. Limpieza de referencias en coach, doctrina, templates y READMEs.
- **Mapa definitivo:** motor del método (3, oculto/global, el usuario solo toca `/coach`) = `second-brain-coach` + `actualizar` + `migrar`. Skills de uso (6, visibles en el SB) = lo que el usuario usa en su trabajo.

## 2.7.0
- **Tracker de progreso gamificado `ESCALERA.md`** (visible, en la raíz): niveles 0→5 con checklist por nivel, "Nivel actual" + barra de progreso + "Próximo paso", y el "qué ganás" de cada nivel. El **coach lo mantiene**: tacha lo cumplido, mueve el nivel, escribe el próximo paso. Disparos nuevos del coach: *"¿cómo vengo?"* / *"mi progreso"* → muestra el tracker; *"¿qué hacemos hoy?"* / *"hola coach"* → lo lee y propone la próxima tarea. Al onboardear a alguien que **ya tiene sistema**, el coach evalúa el nivel mirando su carpeta y deja el tracker cargado (no lo hace empezar de cero). Separado del `ESTADO.md` (que sigue siendo el tablero fino que el asistente lee siempre).

## 2.6.1
- **`migrar-de-claude-projects` mejorado** (trabajo de una sesión paralela, integrado): suma el **camino export/bulk** para muchos Projects (con los límites reales del export oficial: todo-o-nada, los docs vienen como referencias no bytes, conversaciones como nodos `parent_message_uuid` a reconstruir, link de 24h), la **decisión PARA explícita** (Proyecto vs Área — muchos Claude Projects son Áreas), uso de `.secondbrain/plantilla-proyecto.md`, carpeta `historial/` para conversaciones, sección "Qué lee y escribe" y mejores señales de éxito.

## 2.6.0
- **Skills de uso movidos a `templates/skills/`** (no son del motor, son lo que se instala en el SB del usuario). En el repo, `.claude/skills/` queda SOLO con el motor (coach + actualizar + migrar); los skills de uso son el catálogo-fuente en `templates/skills/`. `install.sh` los fetchea de ahí.
- **Nuevo skill `evaluar-skill`** (versión genérica de un skill de evaluación de skills): mide un skill contra su propio `SKILL.md` (la rúbrica) en una corrida real y propone mejoras sin aplicarlas. Cierra el loop de calidad. El coach lo ofrece cuando ya tenés varios skills.
- **Skills de uso enriquecidos** para cumplir su propia arquitectura (auditoría de subagente): sección "Qué lee y escribe" en los que la omitían; `anti-slop` suma output con tabla de cambios + modo "Limpio ✅" + 5ª regla (meta-señalización) + troubleshooting + señales binarias; `auditar-sistema` suma reglas duras + output con formato fijo ("✅ Sin cambios necesarios" obligatoria + cierre de aprobación); `crear-skill` suma checklist de los 5 criterios mínimos; `redactar` suma loop de perfil-que-aprende; `triage` suma modo degradado.
- **soul.md vs proyecto — resuelto:** el bloque del proyecto pasa de "Cómo trabajar acá" a **"Rol acá"** (solo lo que cambia del soul). `soul.md` suma **"Qué manda cuando hay conflicto"** (precedencia explícita) + andamiaje de voz + "cómo evoluciona".
- **Templates menos pelados:** `mi-estilo.md` suma apertura/cierre/firma, tabla de adaptación por canal y "prohibido duro".
- **Ejemplos de referencia** (`templates/ejemplos.md` → `.secondbrain/ejemplos.md`): layouts por perfil (freelancer / pyme / PM / básico) que el coach usa al arrancar con alguien nuevo.
- **Coach goal-driven:** nueva sección "Tu objetivo: hacerlo avanzar" — el coach es proactivo, diagnostica, empuja al próximo escalón y no deja al usuario sin próximo paso.

## 2.5.1
- Fix de coherencia: el coach (`second-brain-coach`, ladder N3) todavía decía que el primer skill propio va en `.claude/skills/` — resto del modelo viejo que se contradecía con el resto del kit. Ahora dice `skills/` + su fila en la tabla "Mis skills", alineado con la doctrina de routing por tabla (v2.5.0).

## 2.5.0
- **Portabilidad real (Code + Cowork + Codex):** los skills de uso pasan a una **`skills/` a secas y visible** (sin `.claude/skills/`, sin symlink) y se disparan por la **tabla "Mis skills" del `CLAUDE.md`** (frase → skill). Como los tres harnesses leen el `CLAUDE.md` (Codex vía `AGENTS.md`), funcionan igual en todos. Antes el kit dependía de `.claude/skills/` (descubrimiento nativo de Claude), que **en Codex no dispara**. El patrón está tomado de un SB en uso real, que ya corría así (skills pelada + tabla del router).
- **`install.sh`:** crea `skills/` a secas (saca el symlink y el `.claude/skills/` del SB del usuario). El motor (3) sigue global e invisible; el catálogo (7 skills de uso) sigue en `.secondbrain/skills-disponibles/`.
- **Coach y `crear-skill`:** al sumar un skill, copian a `skills/<x>/` y **anotan la fila en la tabla "Mis skills"** — ese paso es ahora lo que lo hace disparar (no es cosmético; sin la fila, el skill no se activa).
- **`AGENTS.md`:** ahora le explica a Codex cómo usar la tabla de skills (antes solo apuntaba al `CLAUDE.md`).
- **Doctrina y READMEs** reescritos: el disparo es por la tabla del `CLAUDE.md`, no por carpeta oculta; el cerebro **y los skills de uso** son portables, y solo el comando `/second-brain-coach` queda atado a Claude.

## 2.4.0
- **Topología reescrita a 3 baldes** (matchea la regla: lo que el usuario usa = visible; el motor de armado = oculto):
  - **👁 Visible en el SB:** el contexto (PARA, identidad, `CLAUDE.md`, `ESTADO`, `Inbox`) + **`skills/` con los skills que el usuario USA**. No se instalan todos de una: el coach los va sumando a medida que el usuario avanza.
  - **🔒 Oculto en el SB (`.secondbrain/`):** doctrina (`reference.md`) + `plantilla-proyecto.md` + el **catálogo** `skills-disponibles/` (las versiones-fuente de los skills de uso) + versión.
  - **🔒 Global e invisible (`~/.claude/skills/`): SOLO el motor de armado** — coach + `actualizar` + `migrar`. Se llaman por nombre; no viven en la carpeta ni aparecen en `skills/`.
- **`install.sh`:** instala solo el motor (3) global y deja los 7 skills de uso en el catálogo oculto; crea `skills/` vacía. (Antes metía los 10 skills globales y dejaba `skills/` vacío.)
- **Coach:** nuevo mecanismo "Sumar un skill de uso (desde el catálogo)": copia `.secondbrain/skills-disponibles/<x>/` → `skills/<x>/` con OK, y lo anota en "Mis skills". Mapa de cuándo ofrecer cada uno (sesión temprano; redactar/anti-slop al escribir; crear-skill en N3; auditar/triage en N4).
- **Doctrina y READMEs** (`reference.md` §14, `arquitectura-skills.md`, ambos README) reescritos al modelo de 3 baldes, aclarando que `skills/` (visible) está respaldada por `.claude/skills/` (plomería de disparo).

## 2.3.0
- **`triage-mails` → `triage` (brief del día multi-fuente):** el skill deja de ser solo del inbox. Ahora arma un **brief** arriba (cómo viene el día en 2-4 líneas) y debajo los **accionables generales**, cruzando tus fuentes: mail (el piso), **calendario** (reporte de citas) y tu **chat/tareas** de trabajo (Slack, Jira, Linear, Trello, Notion comments, lo que uses). Es agnóstico al stack: trabaja con los MCP que tengas conectados y **ofrece** sumar calendario y chat/tareas la primera vez. Con el mail solo ya arranca; sigue siendo leer-y-proponer (no manda, no archiva, no cierra tickets sin OK). Renombrado en `install.sh`, ambos README y el coach (N4).

## 2.2.0
- **Skills de sesión (el play de retención):** `abrir-sesion` (lee `ESTADO.md` + el log reciente del proyecto y te briefea al retomar) y `cerrar-sesion` (al terminar deja el `ESTADO.md`, el log de decisiones y el **próximo paso** al día). Capturar al cerrar + retomar al abrir es lo que hace que la 2da sesión se sienta distinta. Inspirado en la idea de "automatizá la disciplina" y en los handoff prompts de BMAD. Ruteados desde las reglas de arranque del `CLAUDE.md` raíz.
- **Persona por proyecto:** nueva plantilla `templates/proyecto-CLAUDE.md` (Qué es / **Cómo trabajar acá** / Estado / Decisiones / Próximo paso / Links). El `CLAUDE.md` de cada proyecto puede definir el carácter del asistente para ESE proyecto ("sé escéptico" / "sé breve"). El coach lo ofrece en N1; `install.sh` deja la plantilla en `.secondbrain/`.
- **Track avanzado (§16) ampliado:** multi-persona sobre una decisión (4 lentes → síntesis, estilo `council`) y el **loop de auto-mejora de skills** (patrón autoresearch de Karpathy: proponer cambio → correr `eval` como rúbrica → aplicar/descartar con tu OK).
- **Eval-first en `crear-skill`:** ofrece anotar 2-3 casos de prueba antes de escribir el skill (práctica #1 de la doctrina oficial de Anthropic).
- **Posicionamiento vs BMAD:** README y `reference.md` §12 aclaran que para desarrollo de software serio (epics/PRDs/equipo) se combina con un método de dev como BMAD-METHOD — no compiten, conviven en el split código/contexto (N5).

## 2.1.0
- **Fix de fondo (topología de skills):** los skills del usuario pasan a `.claude/skills/` (que es el único lugar donde el harness los descubre y los dispara por frontmatter). Antes vivían en un `skills/` pelado que Claude Code no escanea, así que **nunca se disparaban solos**. Queda un atajo visible `skills/` → `.claude/skills/` para verlos y editarlos, y la tabla "Mis skills" del `CLAUDE.md` como mapa humano. Se aclara en toda la doctrina la diferencia entre **disparo por frontmatter** y **ruteo por tabla**.
- **El motor ahora vive en `.claude/skills/` del repo:** abrir la carpeta (zip/clone) en Cowork deja el coach disponible al toque, sin terminal. El `install.sh` además lo deja global en `~/.claude/skills/` para Claude Code. Arregla el chicken-and-egg del camino sin terminal.
- **`actualizar` ahora viene hecho** como skill del kit (con `check-update.sh`): el auto-update pasa de promesa a algo que funciona. El Nivel 3 se reformula: leés el `actualizar` de ejemplo y después armás *tu* primer skill.
- **Captura/inbox:** nueva carpeta `0. Inbox/` con su `INBOX.md` (protocolo de capturar sin decidir y "cocinar" después). Se enseña temprano (Nivel 0). Tapaba el hueco más grande vs un PKM real.
- **`AGENTS.md`** incluido (puntero a `CLAUDE.md`): instrumenta la portabilidad multi-harness que el README prometía. Se matiza el claim "agnóstico": el *cerebro* (texto) es portable; el *motor* (skills/comandos) es de Claude.
- **`install.sh` robusto:** descarga atómica a tempdir (si algo falla, no deja el sistema a medias), precheck de red, y deja de pisar `reference.md` y lo tuyo. Resumen final con próximo paso.
- **Nivel 4 con sustancia:** se enseña el **log de corrida** ("una rutina sin log es ciega").
- **README:** la propuesta de valor sube al primer renglón (el ángulo "cerebro para tu asistente") y la escalera suma columna "qué ganás".
- **Alineación con mejores prácticas externas** (Anthropic, Karpathy, kepano, Simon Willison): doctrina de skills en 3ª persona + nombre en gerundio + divulgación progresiva (`arquitectura-skills.md`); `reference.md` nombra el *context rot* y el `CLAUDE.md` como "RAM curada" (§13), el learning-loop "el modelo es stateless, los archivos no" (§4), MCP=plomería/skills=cerebro + nota del combo riesgoso (§17); gancho de la "2da sesión" en README y coach.

## 2.0.6
- `soul.md` pasa a ser una **hoja de personaje** (formato SOUL.md): identidad, verdades de base, cómo veo las cosas, voz y tono, límites. Define quién es el asistente cuando habla por vos, no solo tus valores pasivos. El coach ahora ofrece guardar también opiniones marcadas, voz y líneas que no se cruzan.

## 2.0.5
- Aclarado dónde viven los skills: los **generales** en `skills/` (raíz del SB), los **de un proyecto** en `1. Proyectos/<proyecto>/skills/`. No van en `3. Recursos/` (eso es referencia). Doctrina en `arquitectura-skills.md`.

## 2.0.4
- Los skills que arma el usuario ahora son **visibles**: viven en `skills/` de su carpeta (no más en el oculto `.claude/skills/`) y se rutean desde el `CLAUDE.md` raíz (sección "Mis skills"). El motor del kit (coach y demás) sigue global y oculto, que es la máquina.

## 2.0.3
- La doctrina de skills sale a la luz como **Recurso visible**: `3. Recursos/arquitectura-skills.md` (regla de 3, DET/LAT, anatomía, errores típicos, checklist). El `reference.md` oculto la resume y apunta ahí; el `crear-skill` la usa.

## 2.0.2
- Los skills del kit (el motor que usa el coach) van globales en `~/.claude/skills/`; los skills que el usuario arma quedan en `.claude/skills/` de su SB y viajan con él.
- README: el sistema es agnóstico al modelo y al harness (Claude Code, Cowork, Codex, Cursor, lo que venga). El cerebro son archivos de texto, portables.

## 2.0.1
- Footprint mínimo: la raíz queda con `CLAUDE.md` + `ESTADO.md`; los básicos de identidad (`sobre-mi`, `como-trabajo`, `mi-estilo`, `MEMORIA`) viven en PARA, en `2. Áreas/yo/`. `soul` y `dev-prefs` los suma el coach a medida que subís.

## 2.0.0
- Coach renombrado a `second-brain-coach`: es el punto de entrada único del sistema.
- Apertura en 3 modos (aprender / hacelo por mí / hacelo yo) + perilla de experiencia (en bolas / avanzado).
- El coach enseña el concepto de cada escalón, no solo te ubica.
- Onboarding: pregunta si ya tenés una carpeta de trabajo; si sí, la analiza y la adopta sin pisar nada.
- Escalera ampliada: se suma Nivel 4 (rutinas); el split código pasa a Nivel 5.
- Auto-update: tu primer skill es el chequeador de updates del kit (de paso aprendés qué es un script).
- Liviano para correr: el `CLAUDE.md` raíz pasa a router fino + `ESTADO.md` como tablero.
- Topología: el proceso vive oculto en `.secondbrain/`; a la vista quedan solo tus entregables.
- Templates nuevos: `soul.md` (se llena hablando) + `dev-prefs.md`.
- Skills-joya dormidos: `crear-skill`, `auditar-sistema`, `triage-mails`, `migrar-de-claude-projects`.
- Sirve al principiante y al avanzado (track "más allá" opt-in); pensado para Cowork, migra a Code.

## 1.0.0
- Versión inicial: PARA, super MD, `reference.md`, skills (coach / redactar / anti-slop), templates, `install.sh`.
