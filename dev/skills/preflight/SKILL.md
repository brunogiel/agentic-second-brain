---
name: preflight
description: >
  Gate previo al build: verifica que el entorno tiene todo lo que el trabajo necesita y que sus
  límites aguantan, ANTES de tocar una línea. Checklist determinístico con PASS/FAIL por ítem:
  worktree limpio y base correcta, variables y credenciales que el spec nombra (se chequea el
  NOMBRE, jamás se imprime el valor), CLIs conectados, baseline verde (typecheck, lint, build en
  la base) y presupuesto de intentos por frente. Devuelve veredicto PASS / PARK / STOP. Sirve en
  cualquier repo; `construir` lo llama en su paso 3c. Usalo con "preflight", "chequeá que esté
  todo antes de buildear", "¿tenemos todo para arrancar?", "baseline verde?", "faltan
  credenciales para esto?", "fijate que el entorno esté sano antes de tocar código". NO es
  `/brain-verify` (juzga un entregable ya hecho) ni `/brain-spec` (define qué se construye).
---

# preflight — ¿se puede construir esto, acá y ahora?

Worker. Corre una vez, antes del build, y devuelve un veredicto con evidencia. No construye, no
arregla, no instala nada.

## Por qué existe

El spec dice QUÉ se construye. Nadie chequea que el entorno pueda construirlo. El resultado es el
patrón de siempre: el builder arranca, descubre a mitad de camino que falta una key, que el CLI de
GitHub no tiene sesión o que la base ya venía con el build roto, y quema intentos en un problema
que no era del código. Peor: un baseline rojo contamina el verify, porque no se sabe si el
fallo es del cambio o de antes.

Este skill es ese gate. Es barato (comandos de lectura), falla rápido y es idempotente. Toda
falla se clasifica en dos tipos con destinos distintos: lo que el usuario puede destrabar se
estaciona; lo que está roto en el entorno frena la corrida.

## Parámetros

| Parámetro | Required | Descripción |
|---|---|---|
| `spec` | No | Path al spec (`specs/<slug>.md`). De ahí salen las variables y CLIs que el trabajo nombra. Si falta, usá el `specs/*.md` más reciente; si no hay ninguno, chequeá solo los pasos 1, 4 y 5. |
| `repo` | No | Path del repo. Default: el directorio actual. |
| `frentes` | No | Frentes del plan, para declarar presupuesto por frente. Si faltan, uno solo llamado `unico`. |

## Regla dura: los valores de secretos nunca salen

Se chequea que un nombre EXISTE (variable definida y no vacía, clave presente en el archivo de
entorno, secreto listado). **Jamás** se imprime, loguea, escribe en el JSON ni se pega en un
comando visible el valor. Permitido: `[ -n "${NOMBRE:-}" ]`, `grep -q '^NOMBRE=' .env.local`, el
comando de tu plataforma que lista nombres de variables sin valores. Prohibido: `echo $X`, `env`,
`printenv`, `cat .env*`, `set -x`, imprimir un `git remote -v` con tokens embebidos. El `detalle`
de un ítem dice "definida" o "falta", nunca el valor ni un prefijo suyo.

## Flujo

### 1. Worktree y base [DET]
- `git status --porcelain` vacío = PASS. Cambios sin commitear = FAIL `destrabable` (el usuario
  decide qué hacer con ellos). Nunca stashear ni resetear por cuenta propia.
- Compará rama y commit con la base que declara el spec o `construir`. Rama equivocada = FAIL
  `entorno`. Base atrasada contra `origin` es un aviso en el detalle, no frena.
- Un directorio sin git = FAIL `entorno`.

### 2. Variables y credenciales que el spec nombra [DET]
- Extraé del spec los nombres de variables, secretos y keys (sección de dependencias, los `Rn`, o
  cualquier identificador `MAYUSCULAS_CON_GUION_BAJO` con `KEY|TOKEN|SECRET|URL|ID`).
- Para cada nombre: ¿existe en el entorno del proceso, en `.env.local` o `.env`, o en el proyecto
  remoto, según dónde el trabajo la necesite? Solo existencia.
- Falta una → FAIL `destrabable`. **Nunca inventes un valor ni pongas un placeholder para que pase.**
- Al listar lo que falta, sumá los nombres de variables que YA existen del mismo proveedor y
  preguntá «¿uso `X` en vez de crear `Y`?». Puede haber otra cargada con el mismo fin.
- Si el spec o el e2e piden login: UN intento con la credencial de prueba antes de lanzar
  agentes. Si no entra, FAIL `destrabable`. Nunca un segundo intento con otro código.

### 3. CLIs y servicios conectados [DET]
Solo los que el spec o el repo usan, no todo el mundo:
- `gh auth status`. Sin sesión = FAIL `entorno`.
- Tu herramienta de deploy: una llamada de lectura mínima (whoami, lista de proyectos).
- Tu base de datos u otro servicio que el spec nombre: una lectura mínima.
- CLI no instalado (`command -v`) = FAIL `entorno`. Falta una cuenta o un permiso que solo el
  usuario puede dar = FAIL `destrabable`.

### 4. Baseline verde [DET]
Con el worktree tal cual está, sin tocar nada, corré los chequeos de la base:
- Detectá los comandos en este orden: el archivo de flujo de trabajo del repo, si trae uno (por ejemplo
  `.brain/coding-workflow.md`), `CLAUDE.md`, los scripts de `package.json` (`typecheck`, `lint`, `build`, `test` si
  es rápido). Si no hay forma de detectarlos, marcalo ⚠ y FAIL `destrabable` pidiendo el comando.
  No adivines.
- Cada comando es un ítem aparte. Rojo en la base = FAIL `entorno`: el trabajo no arranca sobre
  una base rota, porque el verify no podría distinguir qué rompió qué.
- Capturá solo las primeras líneas relevantes del error, sin volcar logs enteros, y pasalas por
  el mismo filtro de secretos.

### 5. Presupuesto por frente [DET]
- Por cada frente declarar `max_intentos` (default **3**) y `presupuesto_tokens` (estimación
  gruesa según el tamaño del spec y la cantidad de archivos).
- Solo se impone `max_intentos`: el loop de `construir` lo respeta. Los tokens se loguean.

### 6. Veredicto [DET]
- Algún FAIL `entorno` → **STOP**. Frena la corrida y avisa qué está roto.
- Sin FAIL `entorno` pero con algún FAIL `destrabable` → **PARK**. Se estaciona el frente y se le
  pide al usuario exactamente qué falta, por nombre.
- Todo PASS → **PASS**.
- STOP gana sobre PARK.

## Output esperado

JSON compacto, seguido de la tabla legible:

```json
{
  "items": [
    {"nombre": "worktree-limpio", "estado": "PASS", "tipo": "entorno", "detalle": "sin cambios"},
    {"nombre": "var:PAYMENTS_SECRET_KEY", "estado": "FAIL", "tipo": "destrabable", "detalle": "falta en .env.local y en el proyecto remoto"},
    {"nombre": "baseline:typecheck", "estado": "PASS", "tipo": "entorno", "detalle": "0 errores"}
  ],
  "veredicto": "PARK",
  "presupuesto": {
    "frentes": [{"nombre": "unico", "max_intentos": 3, "presupuesto_tokens": 150000}]
  }
}
```

```markdown
## Preflight — <repo> — <PASS | PARK | STOP>

| # | Ítem | Estado | Tipo | Detalle |
|---|---|---|---|---|
| 1 | worktree limpio | PASS | entorno | sin cambios |

**Presupuesto:** frente `x` — 3 intentos, ~150k tokens (solo se loguea)
**Qué necesito de vos:** [solo si PARK: los nombres que faltan] / **Qué está roto:** [solo si STOP]
```

## Success metrics

- Cero valores secretos en el output, el JSON o cualquier log: ningún `detalle` contiene un
  valor, un prefijo ni un hash.
- Falla rápido: ante un FAIL `entorno` de los pasos 1 a 3, no corre el baseline caro del paso 4.
- Idempotente: dos corridas sobre el mismo estado dan el mismo veredicto y no modifican nada.
- Cada FAIL trae `tipo` y un `detalle` accionable (qué falta, por nombre).
- Nunca inventa datos para pasar un ítem: lo que no puede validar es FAIL, no PASS.
- El veredicto es el peor individual, con STOP > PARK > PASS.

## Qué NO hace

- No arregla: no crea variables, no instala CLIs, no corrige el baseline, no hace login (salvo el
  único intento de prueba del paso 2).
- No juzga el spec ni el código (eso es `/brain-spec`, `auditar-spec`, `/brain-verify`).
- No decide qué hacer con un PARK o un STOP: lo reporta. Decide el orquestador o el usuario.
- No corre el build de producción ni deploya nada.
