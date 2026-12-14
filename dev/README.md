# Módulo dev — opcional, para el que además programa

Esto **no se instala con el método base**, y es a propósito: alguien que quiere un segundo
cerebro no tiene por qué recibir ocho comandos de git que no pidió.

Si además programás, acá está el ciclo completo: arrancar una tarea aislada, cerrarla,
consolidar varias, subir a producción y limpiar. Más las reglas de código que se commitean al
repo para que las lea todo el mundo, humanos y agentes.

## Qué trae

| | Qué es |
|---|---|
| [`WORKFLOW.md`](WORKFLOW.md) | La doctrina. Git, el integration branch y sus 5 reglas, branch vs worktree, debugging, definition of done. **Leé esto primero:** los comandos son los pasos de este flujo |
| [`commands/`](commands/) | Ocho comandos, uno por paso del ciclo |
| [`skills/construir/`](skills/construir/SKILL.md) | El orquestador: encadena todo el ciclo en una sola invocación |
| [`skills/sprint/`](skills/sprint/SKILL.md) | Varios specs aprobados en paralelo: una sesión con worktree por frente, tablero, integración y registro |
| [`skills/auditar-spec/`](skills/auditar-spec/SKILL.md) | Un agente que no escribió el spec le busca agujeros antes del build |
| [`skills/preflight/`](skills/preflight/SKILL.md) | Gate previo al build: entorno, credenciales (solo nombres), baseline verde y presupuesto de intentos |
| [`skills/aceptar/`](skills/aceptar/SKILL.md) | Aceptación del preview con vos como gate: notas, triage, fixes y cierre en "conforme" |
| [`skills/retro/`](skills/retro/SKILL.md) | Retrospectiva de una corrida: qué falló, qué regla faltó, propuestas para el skill |
| [`rules/`](rules/) | Reglas de código que se copian al repo y se commitean |

## Los ocho comandos

Están pensados para un día con **varias tareas en paralelo**, cada una en su propio worktree.

| Comando | Cuándo |
|---|---|
| `/dev-branch` | Arrancás una tarea. Crea el worktree y el branch con nombre |
| `/dev-listo` | La terminaste. Comitea, pushea y la deja esperando |
| `/dev-integrar` | Juntás las terminadas en un integration branch y sacás **un** PR |
| `/dev-mergear` | Revisaste el preview y va a producción. **La única acción que toca prod** |
| `/dev-subir` | Una sola cosa lista que no quiere esperar al batch |
| `/dev-limpiar` | Cierre del día: borra lo ya mergeado |
| `/dev-guardar` | Parás a mitad y seguís en otra máquina. Parking de trabajo a medio hacer |
| `/dev-sync` | Volvés y ponés el repo al día con lo que se pusheó desde otro lado |

El ciclo típico de un día con tres tareas:

```
/dev-branch  ×3   (una por tarea, en paralelo)
/dev-listo   ×3   (a medida que cada una termina)
/dev-integrar     (una sola vez, saca el PR y el preview)
/dev-mergear      (cuando revisaste el preview)
/dev-limpiar      (al cierre)
```

O `construir` una vez, que hace todo eso solo y te devuelve el link.

## El ciclo con skills

`construir` encadena, en este orden, las piezas de arriba:

```
/brain-spec  →  auditar-spec  →  preflight  →  build ↔ verify  →  review
             →  aceptar (preview, hasta "conforme")  →  envío  →  limpieza  →  retro
```

- **`auditar-spec`** y **`preflight`** son los dos gates antes de tocar código: uno mira el
  contrato, el otro mira el entorno.
- **`aceptar`** va después del preview y antes del merge, en las rutas con preview.
- **`retro`** cierra la corrida y deja propuestas para mejorar el ciclo. Solo propone.
- **`sprint`** es `construir` en paralelo: toma varios specs aprobados y lanza un `construir` por
  frente, cada uno en su sesión y su worktree.

Todos dejan sus artefactos de proceso en `.construir/` (log, auditoría, feedback, tablero del
sprint). Es una carpeta que no se commitea: agregala a `.git/info/exclude`.

## Un sprint, en dos imágenes

Cómo funciona `sprint`: el orquestador abre un hilo por spec, cada hilo corre `construir` con sus
propios agentes, y el estado de cada hilo llega al tablero y a vos.

![Diagrama de un sprint: el orquestador abre un hilo por spec, cada hilo corre construir con sus agentes y escribe su estado, y el orquestador arma el tablero con esos estados](img/sprint-como-funciona.png)

Un tablero a mitad de un sprint, con datos de ejemplo. El kit lo arma como `tablero.md`; esta es
la misma información en una vista HTML, con los agentes de un hilo abierto.

![Tablero de un sprint de ejemplo con 8 hilos: uno espera tu OK, uno bloqueado, cuatro en curso, uno listo para mergear y uno en producción](img/sprint-ejemplo.png)

## Las reglas

Se **copian** al repo de destino, no se symlinkean, y se commitean. Cada repo pasa a ser dueño
de su copia y la evoluciona según su realidad: symlinkear causa drift que nadie pidió.

- **`rules/universal/`** — cross-stack. Tamaño de archivo, naming, manejo de secretos. Va casi
  siempre.
- **`rules/nextjs-supabase/`** — Next.js con App Router, TypeScript, ShadCN, TanStack Query,
  Supabase y arquitectura por capas. Solo en repos de ese stack.
- **`rules/markdown-skills/`** — repos cuyo contenido es markdown, skills y agents, no una app
  web. Los lee un modelo como instrucciones, no una persona como interfaz.

```bash
cd tu-repo
mkdir -p .cursor/rules          # o .claude/rules
cp ruta/al/kit/dev/rules/universal/*.md .cursor/rules/
git add .cursor/rules && git commit -m "Reglas de código base"
```

**No las copies todas por defecto.** El set de un stack en un repo de otro stack es ruido que el
modelo va a intentar aplicar igual.

## Instalación

```bash
./install.sh --dev
```

Sin el flag, el método base se instala como siempre y este módulo no aparece.
