---
name: triage
description: >
  Te arma el brief del día y los accionables, cruzando tus fuentes: mail,
  calendario (reporte de citas) y tu chat/tareas de trabajo (Slack, Jira,
  Linear, Trello, Notion comments, lo que uses). Usalo cuando digas
  "armame el brief del día", "triage", "qué tengo hoy", "briefeame",
  "leeme los mails", "qué llegó al inbox", "revisá mi correo". Cada fuente
  necesita su MCP conectado; con el mail solo ya arranca.
---

# triage: el brief del día

## Qué es
Lee tus fuentes y te las devuelve masticadas: arriba un **brief** (cómo viene el día en 2-4 líneas), abajo los **accionables generales** cruzando todo. No manda, no archiva, no cierra nada solo: propone.

El **mail** es el corazón. El **calendario** (reporte de citas) y tu **chat/tareas** (Slack, Jira, Linear, Trello, Notion comments, o lo que uses) son extras que se ofrecen y se suman si los tenés conectados. No asume tu stack: trabaja con lo que haya.

## Qué lee y escribe
- **Lee:** mail / calendario / chat / tareas por MCP (las fuentes conectadas), y tu contexto del brain si hay: identidad + proyectos activos (para priorizar el brief a vos), más tu referencia de triage `2. Áreas/yo/triage.md` si existe.
- **Escribe:** del brief, NADA (no manda, no archiva, no cierra tickets, no responde; actuar es siempre con tu OK y lo hace otro skill, ej. `redactar`). Lo único que persiste es tu **referencia de triage** en `2. Áreas/yo/triage.md`, y solo si hay brain escribible. Nunca escribe en el `kit/brain/` del método (es la plantilla, read-only).
- **Modo degradado:** si una fuente conectada falla a mitad, marcá `⚠ no pude leer X` arriba del brief; no la omitas en silencio.

## Precondición: las fuentes por MCP
Cada fuente entra por su MCP (si no sabés conectarlo, pedile al coach que te guíe):
- **Mail** (Gmail u otro) — el piso. Si no está, frená y guiá a conectarlo.
- **Calendario** — para el reporte de citas. Opcional.
- **Chat / tareas de trabajo** — Slack, Jira, Linear, Trello, Notion comments, lo que sea. Opcional, lo que tengas.

La primera vez (o si solo tenés el mail), **ofrecé** sumar calendario y chat/tareas: "¿querés que además te lea el calendario y el Slack/Jira/Linear/Trello para el brief completo?". No frenes todo por una fuente que falta: con el mail alcanza para arrancar.

## Flujo
0. **[DET]** **Tu referencia en el brain.** Si hay un brain escribible, fijate si existe `2. Áreas/yo/triage.md` (tus fuentes, qué priorizás siempre, qué es ruido para vos) y usala para priorizar. Si no existe y hay brain, armala con vos la primera vez (2 preguntas: qué fuentes, qué te importa) y guardala, así el próximo brief sale a tu medida sin re-preguntar. Si NO hay brain escribible (día cero), corré igual con lo conectado, no persistas, y al cerrar ofrecé: "si querés que recuerde tus fuentes y prioridades, armamos tu brain con `/brain-coach`". Nunca escribas en el `kit/brain/` del método.
1. **[DET]** Mirá qué fuentes hay conectadas por MCP (mail, calendario, chat/tareas). Para las que falten y servirían, ofrecé conectarlas, pero seguí con lo que haya.
2. **[DET]** Leé cada fuente conectada en el rango: mail y chat/tareas de las últimas 24h (o lo que pidas); calendario, el día de hoy (o el rango que digas).
3. **[LAT]** Armá el **BRIEF** (arriba, primero): 2-4 líneas con el titular del día. Cuántas citas tenés y la que importa, qué se movió en mail/chat, qué está prendido fuego. Es el titular, no la lista.
4. **[LAT]** Debajo, los **accionables generales**: los 3-5 que importan de verdad, cruzando TODAS las fuentes (no una lista por fuente). Cada uno: qué hay que hacer + de dónde salió (mail / cita / Slack / ticket).
5. **[LAT]** Detalle de apoyo, abajo:
   - **Reporte de citas** (si hay calendario): las reuniones de hoy en orden, con hora, con quién, y marcá las que necesitan prep.
   - **El resto** (mail/chat): FYI y ruido, agrupado, una línea cada uno.
6. **[LAT]** Si algo pide respuesta, ofrecé redactarla (con el skill `redactar` si está). NO mandes, archivés ni cierres tickets sin OK.

## Reglas de criterio (qué mira, cómo prioriza)

Antes de que un candidato entre al brief:

1. **Leé el estado del proyecto.** Si tenés un proyecto en pausa, no genera reclamos ni accionables. Un mail de ese proyecto es FYI, no un "hay que contestarle".
2. **No afirmes lo que no leíste.** Un "gracias por tu compra" no prueba que pagaste, ni cuánto. Si un dato sale de un asunto o de un snippet, abrí el hilo o sacá el dato. Lo mismo con el objeto del accionable: si propone "sacar algo de una lista", confirmá que la lista existe; si propone crear una tarea, buscá antes si ya está.
3. **Un hilo de persona tiene dos preguntas.** ¿El último mensaje es tuyo? Si sí, no espera nada de vos. Y si no lo es, ¿se resolvió por otro canal (una reunión posterior, un chat)? Cruzalo antes de armar la respuesta. Mirá además hacia atrás: un hilo que espera hace varios días no aparece en una ventana de 24 h, así que sumá los hilos de persona de la última semana cuyo último mensaje no es tuyo.
4. **Lo crítico se verifica vos** (alertas de seguridad, plata, producción). Los lectores baratos (un subagente que resume) dan falsos positivos: lo que reportan se cruza con la fuente antes de usarlo.
5. **Archivar solo lo que está en el inbox.** La búsqueda no filtra por bandeja: antes de proponer archivar, chequeá que el hilo tenga la etiqueta de inbox. Los newsletters que usás para otra cosa, no se proponen.
6. **No re-propongas lo ya rechazado.** Si descartaste un accionable en los últimos 30 días, no vuelve salvo que haya un hecho nuevo, y entonces el brief lo dice.
7. **Lo que ya lleva otra sesión o otra persona va al FYI**, no a un accionable: un PR abierto con dueño, un plan con su recordatorio.
8. **Un adjunto de salud, de banco o legal se abre.** No va como "mandó un adjunto, no lo abrí".
9. **Calendario: cruzá horarios, no solo la respuesta.** Dos invitaciones aceptadas pueden pisarse; avisalo. Una invitación "sin responder" puede estar aceptada en el calendario: leelo antes de proponer nada.
10. **Paginá.** Si una fuente devuelve exactamente el tope de la página (50 hilos, 100 filas), hay más: seguí hasta el final antes de decir "no hay nada".

**Tope: 5 accionables** en el brief. Lo urgente y lo que destraba a otro, primero. Lo que no entra va al FYI en una línea.

## Qué no hace, ni con tu OK
Pagar, entrar a portales con clave, borrar mails (solo archivar), escribir en el chat del trabajo en tu nombre, tocar registros de salud sin que lo hayas pedido explícito. Mandar un mail solo si lo pedís vos, con el texto a la vista. Los borradores se arman dentro del mismo hilo y quedan sin enviar.

## Cuándo NO usar
- Sin ninguna fuente conectada: conectá al menos el mail primero.
- Para actuar solo (mandar mails, archivar, cerrar tickets, responder en Slack): esto lee y propone, no ejecuta.

## Señales de que lo hiciste bien
- El brief de arriba se lee en 10 segundos y ya sabés cómo viene el día.
- Los accionables son cross-fuente y de verdad importan (no una lista inflada por canal).
- Si hay calendario, el reporte de citas está completo y marcaste lo que necesita prep.
- Si hay brain, usaste tu referencia `2. Áreas/yo/triage.md` para priorizar y la dejaste actualizada (no re-preguntaste lo que ya sabía).
- Ningún accionable afirma algo que no leíste en la fuente.
- No tocaste nada (ni mandar, ni archivar, ni cerrar) sin OK.
