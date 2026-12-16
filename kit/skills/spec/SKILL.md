---
name: spec
description: >
  Convierte un pedido en criollo en el contrato de lo que se va a hacer: requisitos numerados
  `Rn` y una verificación chequeable por requisito. Sirve para dos dominios: **código** (el paso
  previo al build) y **entregable** (un mail, una propuesta, un análisis, un reporte). Se informa
  primero, leyendo el código o la fuente de cada dato, y después pregunta por secciones lo que la
  fuente no puede responder, siempre proponiendo la opción que asume. Tres niveles: corto, completo,
  complejo. En código también fija el contrato de entrega (ruta, verificación, revisión), así que
  `construir` arranca sin volver a preguntar. No construye nada. Usalo con "armá el spec
  de X", "definamos bien esto antes de tocar código", "escribí el contrato de este cambio", "antes
  de escribirlo definamos qué tiene que decir", "contra qué lo vamos a chequear". NO es para
  decidir entre opciones (eso es `council`), ni para revisar algo ya hecho (eso es `panel` o
  `verificar`), ni para trabajo exploratorio donde descubrir *es* el trabajo, ni para un fix de una
  línea, donde el spec cuesta más que el cambio.
---

# spec — el contrato, antes de hacer

## Qué es

Un plan te dice qué se va a tocar. Un spec te dice **contra qué se va a chequear**. Son cosas
distintas y la segunda es la que casi nunca se escribe.

Sin spec pasan dos cosas, las dos silenciosas. La primera: los huecos de producto los cierra el
modelo por su cuenta, sin avisar, porque leyó el código y "dedujo". La segunda: quien revisa el
resultado deriva los criterios del mismo pedido que produjo el resultado, así que el que hizo el
trabajo termina fijando la vara con la que se lo juzga.

**Las dos cosas que este skill agrega**, y si no hace estas dos es un plan con pasos de más:

1. **Pregunta lo que la fuente no sabe.** Los huecos se nombran y se preguntan, no se deducen.
2. **No cierra sin una verificación chequeable.** Medido sobre 56 planes reales: 51 tenían sección
   de verificación, pero solo **15 fijaban un valor esperado concreto** y **13 nombraban un edge
   case**. El gate del paso 6 fuerza esas dos.

## Parámetros

- `objetivo` (requerido): la tarea en criollo.
- `dominio`: `codigo` (default si estás parado en un repo) | `entregable`. Cambia el
  reconocimiento, dónde se escribe y la rúbrica del gate. El resto del flujo es idéntico.
- `profundidad`: cuántas preguntas puede hacer.
  - `corto`: hasta **3**. Cambio acotado, un solo frente, sin decisiones de producto nuevas.
  - `completo` (default): hasta **10**. Algo nuevo, o con decisiones abiertas.
  - `complejo`: **sin tope**. Termina cuando no queda ninguna decisión abierta ni supuesta. Para
    varios frentes, datos de usuarios reales, plata, o cuando el usuario lo pide.
  Si no te lo dicen, elegilo vos y declaralo en una línea al arrancar (`profundidad: completo,
  porque…`). Ante la duda entre dos niveles, el más alto. Los nombres viejos `full` y `express`
  equivalen a `completo` y `corto`.
- `interactivo`: `true` (default) | `false`. En `false` no se pregunta nada: cada hueco se escribe
  como una línea `SUPUESTO:` visible, **nunca se resuelve en silencio**.

## Cuándo NO correrlo

- **Trabajo exploratorio**, donde el descubrimiento es el trabajo. Un spec adelante te encierra en
  lo que ya pensabas.
- **Un fix de una línea.** El spec sale más caro que el cambio.
- **Si el repo ya tiene su propio sistema de specs.** Dos specs compitiendo es peor que ninguno:
  abstenete y devolvé el control.

## Flujo

1. **Abstención** [DET]: ¿ya hay un sistema de specs en este repo, o la pieza cae en un flujo que
   tiene el suyo? Si sí, decilo y terminá.

2. **Reconocimiento** [LATENT]: informate **antes de abrir la boca**. Cero preguntas en este paso.
   - `codigo`: qué archivos toca, qué convenciones sigue el repo, cómo se verifica hoy algo
     parecido, qué hay corriendo en producción. Antes de seguir, buscá si lo que piden **ya existe**
     (una pantalla, una ruta, un texto, a veces apagado detrás de un interruptor): si aparece, el
     pedido cambia y se lo decís primero.
   - `entregable`: **quién lo recibe y qué sabe ya**, de qué fuente sale cada dato, qué se le mandó
     antes sobre lo mismo, y qué reglas duras aplican.
   - **Cada dato que anotás lleva su rótulo** (se ve en el template): **Observado** si lo abriste vos
     y podés citar dónde, **Afirmado** si lo dijo el usuario u otro documento y no lo abriste,
     **Hipótesis** si lo deducís y nadie lo confirmó. Una hipótesis siempre apunta a la pregunta o al
     `SUPUESTO:` que la cubre; nunca queda suelta como si fuera un hecho.
   - **Todo ID o rango que cites de otro documento** (un ticket, un requisito de otro spec, una fila)
     se abre en su fuente antes de copiarlo. Si no lo podés abrir, queda como Afirmado.

3. **Lista de huecos** [LATENT]: escribí qué **no** se puede resolver leyendo la fuente. Entran
   solo: decisiones de producto, umbrales de negocio, comportamiento ante el caso raro, qué se dice
   y qué no, y el borde del alcance. **Descartá todo hueco que la fuente ya responde:** una pregunta
   cuyo dato estaba en el repo es un bug de este skill, no una pregunta.

4. **Entrevista por secciones** [LATENT]: las preguntas van en **4 secciones en `codigo` y 3 en
   `entregable`, en este orden**. Antes de cada sección, una línea que diga en cuál estás (`Sección 2
   de 4 · Qué y para quién`), así el usuario sabe cuánto falta.

   | # | Sección | Qué se decide | Dominio |
   |---|---|---|---|
   | 1 | **Contrato de entrega** | la ruta (directo a producción, PR con preview, lote a integración, preparado sin mergear), cómo se verifica y qué profundidad de revisión | solo `codigo` |
   | 2 | **Qué y para quién** | el alcance, para quién es, y qué queda afuera | los dos |
   | 3 | **Comportamiento y casos raros** | qué pasa en el caso borde, umbrales y valores de negocio | los dos |
   | 4 | **Prueba y «listo»** | cómo lo prueba el usuario (dónde y qué mirar), y qué tiene que pasar para darlo por terminado | los dos |

   - **Sección 1:** las opciones y la regla para recomendar la ruta (tamaño del cambio y radio de
     impacto) viven en `construir`, en su pregunta de arranque. **No se copian acá**: si viven en
     dos lados, se desincronizan. Leelas de ahí. Sin el módulo `dev` instalado, ofrecé las cuatro
     rutas de arriba con tu recomendación primera.
   - **Por rondas dentro de cada sección:** cada vez que preguntás (en Claude, una llamada a
     `AskUserQuestion`), van juntas las preguntas que no dependen de otra todavía abierta, hasta 4
     por ronda. Una pregunta que depende de una respuesta pendiente espera a la ronda siguiente. Una
     sección puede tomar varias rondas.
   - **La primera opción es siempre lo que asumís**, marcada `(Recomendado)`, para que se confirme
     con un click.
   - **Tope por nivel:** 3 en `corto`, 10 en `completo`, sin tope en `complejo`. Si en `completo`
     llegás a 10 y quedan decisiones abiertas, decilo y ofrecé seguir como `complejo`. No las
     cierres en silencio.
   - **Piso:** en `completo` y `complejo`, la sección 1 se pregunta siempre en `codigo` (salvo lo que
     el pedido ya dijo), toda decisión de producto es una respuesta del usuario o un `SUPUESTO:`
     visible en el spec, y cada sección con un hueco real lleva al menos una pregunta.
     Cero preguntas solo vale en `corto`, y solo si la fuente responde todo. Ante la duda entre
     preguntar y asumir, se pregunta: cerrar el hueco solo es justo lo que este skill existe para
     evitar.
   - **Lo que el usuario ya dijo en el pedido no se pregunta:** se declara como supuesto en una línea.
   - Si `interactivo: false`, saltá este paso entero y convertí cada hueco en un `SUPUESTO:`. La
     sección 1 toma la ruta recomendada y también queda como `SUPUESTO:`.
   - **Lo reversible e interno sigue sin pedir permiso. Solo cuatro cosas frenan, y van como
     `HARD STOP:`:** mandar algo a un tercero, gastar plata, borrar, y subir a producción. Todo lo
     demás (editar archivos, ramas, un PR, un preview, datos de prueba) va como `SUPUESTO:` y se
     hace. En desatendido, cada `HARD STOP:` queda listo para que el usuario lo apruebe con un
     gesto, y el resto sigue. Si la ruta es producción directa, el trabajo llega hasta el PR listo y
     el merge queda como `HARD STOP:`.

5. **Escritura** [DET]: escribí el spec con el template de abajo. Slug corto en kebab-case.

6. **Gate** [DET]: corré los 6 checks de tu dominio sobre el spec recién escrito. **Si alguno falla,
   no cerrás:** completás y volvés a chequear. Un spec que no pasa el gate no se entrega.

7. **Handoff** [DET]: devolvé el path, los requisitos en una línea cada uno, los supuestos
   abiertos y los `HARD STOP:` si hay.
   - `codigo`: mostrá el contrato de entrega en criollo («directo a producción, revisión con 3
     agentes») y cerrá con una línea: **«Decí *empezar* y arranca.»** Con «empezar», corré
     `/construir` con el path del spec: lee el contrato y no repite su pregunta de arranque.
     `/construir` viene con el módulo dev; si no está, avisá que se instala con `install.sh --dev`.
   - `entregable`: si hay un skill que va a verificar después, pasale este spec: ahí deja de derivar
     criterios propios y chequea contra tus `Rn`.

## Template

```markdown
# <título del cambio>

## Objetivo
Una o dos líneas: qué problema resuelve, para quién.

## Contexto (leído de la fuente)
Cada dato bajo uno de tres rótulos, para que se vea qué se abrió y qué no:
- **Observado:** lo que abrí yo (archivo:línea, query, celda). Lleva la cita.
- **Afirmado:** lo que dijo el usuario u otro documento y no abrí. Lleva quién lo dijo.
- **Hipótesis:** lo que deduzco y nadie confirmó. Apunta a la pregunta o al `SUPUESTO:` que la cubre.
En código: qué encontré en el repo que condiciona la solución. En entregable: quién lo recibe y qué
sabe ya, y de dónde sale cada dato.

## Requisitos
- **R1.** <requisito verificable, uno por línea>
- **R2.** ...

## Fuera de alcance
Qué NO se hace acá, y adónde va si va a algún lado.

## Edge cases
<caso> → <comportamiento esperado>
En entregable: <cómo lo puede leer mal quien lo recibe> → <qué en la pieza lo previene>
(o la línea explícita: "Sin edge cases relevantes: <por qué>")

## Verificación
- **R1** → <qué correr, dónde mirar, contra qué fuente> → **debe dar** <valor o estado concreto>
- **R2** → ...

## Cómo lo probás vos (link + qué probar)
En código: **dónde** lo prueba el usuario (el preview del PR, la URL de producción, la pantalla
exacta con su ruta) y un checklist de 3 a 6 pasos en criollo, del tipo «abrí X → hacé Y → tenés que
ver Z», cada uno apuntando a un `Rn`. Si probar ahí modifica datos reales, el spec dice qué dato de
prueba usar y qué no tocar. Todo dato de prueba que el spec fija (un link, un archivo, una cuenta) se
abre y se confirma contra el `Rn` que debe probar; si no se puede abrir, va marcado «sin verificar».
En entregable: dónde lo ve (link al borrador) y qué chequear antes de mandarlo.
El link se completa al cerrar el trabajo: el spec deja el lugar y quien construye lo llena.

## Contrato de entrega   ← solo `codigo`; lo lee `construir` y no vuelve a preguntar
- **Ruta:** prod | pr | batch | staged, con el motivo en una línea
- **Verificación:** qué agentes verifican y si el usuario prueba el preview antes del merge
- **Revisión:** cuántos revisores y de qué tipo
(cada línea dice si la confirmó el usuario o es un `SUPUESTO:`)

## Guardrails
Qué NO se toca durante la verificación. En entregable: qué no puede salir en la pieza.

## Supuestos abiertos
- SUPUESTO: <lo que asumí sin confirmar>
- HARD STOP: <mandar a un tercero, gastar plata, borrar o subir a producción: lo que espera un OK>
```

**La ruta de entrega vive solo en `Contrato de entrega`.** Los `Rn` describen el feature, no cómo
llega: si un requisito dice «mergear a main», está mal escrito. Así el artefacto del feature no se
ensucia con una mecánica que cambia según la ruta.

**Por qué los requisitos van numerados.** Los planes suelen listar *cambios* ("1. la query, 2. el
service, 3. la tabla"), no *requisitos*. Contra una lista de cambios, quien revisa no puede decir
"falla R3" sin interpretar. Con `Rn`, el review es mecánico: recorre la lista y marca cuál falla.

## El gate: 6 checks

Los tres primeros formalizan lo que se suele hacer bien igual. **G4 y G5 son los que fallan más de
dos tercios de las veces**, y son la razón de ser del gate.

| # | `codigo` | `entregable` |
|---|---|---|
| **G1** | Cada `Rn` tiene su línea en Verificación. Falla si hay un requisito sin cómo chequearlo | igual |
| **G2** | El camino feliz se verifica en el **artefacto real**. Falla si solo hay type-check, lint o build | **Cada dato tiene su fuente citada.** Falla si hay un número que sale de memoria o "de la conversación" |
| **G3** | Guardrail declarado si la verificación toca producción o datos vivos | **Qué no puede salir** de la pieza. Falla si va a un tercero y no lo declara |
| **G4** | Al menos **un valor esperado concreto** si toca datos, cálculo o conteo. Falla con "chequear que funcione" | **Qué dato tiene que aparecer y de dónde sale.** Falla con "que los números estén bien" |
| **G5** | Al menos **un edge case nombrado**, o por qué no hay | **Cómo cae si lo leen mal:** el malentendido probable y qué lo previene |
| **G6** | "Fuera de alcance" declarado. Falla si el build queda libre de inventar scope | igual: qué no se promete en esta pieza |

Los checks son textuales sobre el propio `.md`. Se corren leyéndolo, no hace falta script.

**Tres chequeos extra**, también sobre el `.md`:

- **Prueba del usuario:** la sección `Cómo lo probás vos` existe, con el lugar del link y qué
  probar. **Nunca se cierra un trabajo sin link y sin qué probar.**
- **IDs abiertos:** todo ID o rango de otro documento que el spec cita se abrió en su fuente.
- **Decisión técnica con ancla:** toda decisión técnica (un límite, un header, un esquema) cita el
  archivo y la función que la sostienen (`path:línea`). La que no, queda como «supuesto sin
  verificar».

**G2 y G3 en `entregable` no son adorno.** Salen de dos incidentes reales: inflar la evidencia
cuando no había fuente, y mandar a un tercero material que no le correspondía. Un spec de
entregable que no los declara no está terminado.

## Output esperado

- El spec escrito y pasando los 6 checks.
- En el chat, un cierre corto: el path, los `Rn` en una línea cada uno, y los supuestos si quedaron.
  Nada de repetir el spec entero.
- La sección `Cómo lo probás vos` con el lugar del link y el checklist; al cerrar el trabajo, el
  usuario recibe el link real y qué probar.
- **Cero código escrito y cero entregable escrito.** Ni una línea del mail, ni un commit, ni un
  branch. Este skill define contra qué se va a chequear; escribirlo es de otro.

## Success metrics

- 100% de los specs entregados pasan los 6 checks. El que no pasa, no se entrega.
- ≤3 preguntas en `corto`, ≤10 en `completo`, sin tope en `complejo`, y **cero preguntas cuyo dato
  estuviera en la fuente**.
- En `completo` y `complejo`, **cero decisiones de producto cerradas sin preguntar**: cada una es una
  respuesta del usuario o un `SUPUESTO:` visible. Un spec de `completo` con cero preguntas es una
  señal de falla, no de eficiencia.
- Quien revise después puede decir "falla R3" sin interpretar ni derivar criterios propios.
- En modo no interactivo, todo hueco queda visible como `SUPUESTO:`. Cero decisiones en silencio.
- Los `Rn` no mencionan branch, PR, integrar ni mergear. La ruta aparece solo en `Contrato de
  entrega`.
- En `codigo`, el `Contrato de entrega` está completo y `construir` arranca sin su pregunta propia.
- Cada dato de `Contexto` lleva su rótulo (Observado, Afirmado o Hipótesis), y ninguna hipótesis
  queda sin pregunta o `SUPUESTO:`.
- Solo los cuatro permisos duros quedan como `HARD STOP:`; nada más frena el trabajo.
- En `entregable`: ningún dato sin fuente nombrada.

## Troubleshooting

- **"Hacé lo que te parezca."** No es carta blanca: escribí el `SUPUESTO:` con lo que elegiste y
  seguí. El supuesto visible es el punto.
- **Una verificación no se puede correr** porque falta un acceso o datos que todavía no existen.
  Declarala igual y marcala `[bloqueada: falta X]`. No se borra del spec.
- **El usuario quiere ir más rápido.** Bajá a `corto`, o tomá su «hacé lo que te parezca» como
  `SUPUESTO:`. No cierres decisiones en silencio para ahorrar preguntas.
- **Tentación de meter la ruta de entrega adentro de un `Rn`.** No. La ruta va en `Contrato de
  entrega`, una línea. Si un requisito dice «mergear a main», está mal escrito.
- **El usuario quiere saltear la sección 1 en `codigo`.** Sin contrato, `construir` vuelve a
  preguntar. Mejor una pregunta acá que el ida y vuelta después.
