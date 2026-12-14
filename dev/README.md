# Módulo dev — opcional, para el que además programa

Esto **no se instala con el método base**, y es a propósito: alguien que quiere un segundo
cerebro no tiene por qué recibir ocho comandos de git que no pidió.

Si además programás, este módulo lleva un cambio de código desde el pedido hasta producción. Vos
escribís el spec al principio y probás el resultado al final. En el medio trabajan agentes que se
revisan entre ellos.

## Todo arranca en el spec

`/brain-spec` viene con el método base. Te pregunta por secciones y deja el contrato del cambio:
requisitos numerados (R1, R2…), cada uno con cómo se prueba, y por dónde querés que salga.

Es la pieza más importante del ciclo. La auditoría, el verify, la review y tu aceptación se
chequean contra esos requisitos. Un spec flojo da un build flojo, por más agentes que pongas
después.

## Un cambio: `construir`

`construir` lleva un spec aprobado hasta donde elegiste, en una sola invocación:

```
/brain-spec  →  auditar-spec  →  preflight  →  build ↔ verify  →  review
             →  aceptar (preview, hasta "conforme")  →  envío  →  limpieza  →  retro
```

| Paso | Qué pasa | Quién |
|---|---|---|
| `/brain-spec` | El contrato: requisitos numerados y cómo se prueba cada uno | Vos contestás |
| [`auditar-spec`](skills/auditar-spec/SKILL.md) | Un agente que no escribió el spec le busca agujeros antes del build | Agente |
| [`preflight`](skills/preflight/SKILL.md) | ¿El entorno aguanta? Credenciales (solo nombres), tests en verde de base y cuántos intentos hay | Agente |
| build ↔ verify | Un agente construye y otro, que no vio el build, lo prueba contra el spec. Hasta 3 intentos | Agentes |
| review | Code review en subagentes paralelos | Agentes |
| [`aceptar`](skills/aceptar/SKILL.md) | Probás el preview, anotás lo que falta y se corrige hasta que decís "conforme" | Vos |
| envío | Sale por la ruta del spec: `prod` directo, `pr` con preview, `batch` a integración o `staged` (integra y frena) | Agente |
| limpieza | Apenas hay merge, borra el worktree y la rama | Agente |
| [`retro`](skills/retro/SKILL.md) | Lee el log de la corrida y propone mejoras al ciclo. Solo propone | Agente |

`auditar-spec` y `preflight` son los dos gates antes de tocar código: uno mira el contrato, el
otro mira el entorno. `aceptar` corre en las rutas con preview, antes del merge.

Todo deja sus artefactos de proceso en `.construir/` (log, auditoría, feedback, tablero del
sprint). Es una carpeta que no se commitea: agregala a `.git/info/exclude`.

## Varios cambios a la vez: `sprint`

[`sprint`](skills/sprint/SKILL.md) es `construir` en paralelo. Toma varios specs aprobados y abre
un **frente** por spec: una sesión con su worktree y su rama, que corre su propio `construir`.
El orquestador no construye nada. Vigila los frentes, arma el tablero, integra lo terminado y te
pide el OK para subir.

![Diagrama de un sprint: el spec arriba como base de todo, el orquestador abre un frente por spec, cada frente corre construir con sus agentes y escribe su estado, el orquestador arma el tablero con esos estados y lo terminado sigue por preview, aceptar, envío, limpieza y retro](img/sprint-como-funciona.png)

Así se ve un tablero a mitad de un sprint, con datos de ejemplo. El kit lo arma como
`tablero.md`; acá va la misma información en HTML. Cada fila muestra en qué paso del ciclo está
su frente, y la de «Agenda del día» tiene abiertos sus agentes.

![Tablero de un sprint de ejemplo con 8 frentes, cada uno con su paso del ciclo de construir: uno espera tu conforme, uno bloqueado en preflight, uno escribiendo el spec, uno en auditoría, uno en build, uno en review, uno listo para subir y uno en producción](img/sprint-ejemplo.png)

## A mano: los ocho comandos

`construir` y `sprint` usan estos comandos por adentro. También los podés correr vos, paso por
paso, si preferís manejar git a mano. Están pensados para un día con **varias tareas en
paralelo**, cada una en su propio worktree.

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

La doctrina detrás de estos pasos está en [`WORKFLOW.md`](WORKFLOW.md): git, el integration
branch y sus 5 reglas, branch vs worktree, debugging y definition of done.

## Palabras que vas a ver

- **Worktree:** otra carpeta con una copia del repo y su propia rama. Deja trabajar en varias
  cosas a la vez sin pisarse.
- **Frente:** un spec dentro de un sprint, con su sesión, su worktree y su rama.
- **Integration branch:** una rama que junta varias tareas terminadas para sacar un solo PR y un
  solo preview.
- **Preview:** la app desplegada en una URL de prueba, antes de producción.

## Qué hay en la carpeta

| | Qué es |
|---|---|
| [`WORKFLOW.md`](WORKFLOW.md) | La doctrina de git y del integration branch |
| [`commands/`](commands/) | Los ocho comandos, uno por paso del ciclo a mano |
| [`skills/construir/`](skills/construir/SKILL.md) | El orquestador de un cambio: encadena todo el ciclo en una sola invocación |
| [`skills/sprint/`](skills/sprint/SKILL.md) | Varios specs aprobados en paralelo: un frente por spec, tablero, integración y registro |
| [`skills/auditar-spec/`](skills/auditar-spec/SKILL.md) | Un agente que no escribió el spec le busca agujeros antes del build |
| [`skills/preflight/`](skills/preflight/SKILL.md) | Gate previo al build: entorno, credenciales (solo nombres), baseline verde y presupuesto de intentos |
| [`skills/aceptar/`](skills/aceptar/SKILL.md) | Aceptación del preview con vos como gate: notas, triage, fixes y cierre en "conforme" |
| [`skills/retro/`](skills/retro/SKILL.md) | Retrospectiva de una corrida: qué falló, qué regla faltó, propuestas para el skill |
| [`rules/`](rules/) | Reglas de código que se copian al repo y se commitean |
| [`img/`](img/) | Las dos imágenes del sprint |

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
