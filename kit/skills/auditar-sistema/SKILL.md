---
name: auditar-sistema
description: >
  Revisa la salud de tu Agentic Second Brain y te propone arreglos (no los aplica solo).
  Usalo cuando digas "auditá el sistema", "cómo está mi sistema", "revisión semanal",
  "pasale una revisión", "está todo ordenado?". Buen candidato a rutina (corre los sábados).
---

# auditar-sistema: la revisión de salud

## Qué es
Una pasada que mira si tu sistema sigue ordenado y te deja una lista corta de arreglos. Propone, no toca nada sin tu OK. Liviano: chequea estados, no lee todo el contenido.

## Qué lee y escribe
- **Lee:** estados, no contenido completo: existencia de archivos, si tienen `<...>` sin llenar, conteos de carpetas, fechas de última modificación de los logs, las filas de la tabla "Mis skills" y "Atajos".
- **Escribe:** NADA en tu brain durante la corrida. Solo después de tu OK, en otra pasada, toca lo que aprobaste ítem por ítem. Única excepción: el script de la guía de Anthropic (paso 4) guarda su propio estado fuera de tu brain, en `~/.agentic-second-brain/guia-anthropic/`.

## Flujo
0. **[DET]** ¿Hay sistema todavía? Antes de auditar nada, mirá si hay un brain: un `CLAUDE.md` de proyecto, carpetas PARA (`1. Proyectos`, `2. Áreas`...), skills tuyos. Si lo único que hay es el kit read-only del método (sin proyecto, sin carpetas tuyas), todavía no hay nada que auditar. No audites ni escribas, y NUNCA toques el `kit/brain/` del método. Decílo claro: "todavía no tenés un sistema para auditar; lo armamos con `/brain-coach` y volvemos a correr esto". Frená acá.
1. **[DET]** Chequeos baratos. **El peso del `CLAUDE.md` va primero y es un gate:**
   - Medí el `CLAUDE.md` maestro en **caracteres, no bytes** (`python3 -c "print(len(open('CLAUDE.md',encoding='utf-8').read()))"`) y sumá el desglose por sección: dice dónde cortar. Menos de 30.000: sano, no se reporta. Entre 30.000 y 40.000: 🟡, nombrá las 3 secciones más pesadas con su tamaño y proponé el corte. Más de 40.000: 🔴, va primero en el reporte y el corte es el hallazgo principal (Claude Code avisa a partir de ahí que el archivo degrada el rendimiento).
   - La regla de corte: el maestro dice **qué existe y dónde**; el **cómo funciona** vive en el `CLAUDE.md` o `SKILL.md` de esa cosa. Antes de proponer sacar un párrafo, comprobá que el destino ya lo diga (grepeá 3 palabras distintivas del párrafo en el archivo destino). Si no lo dice, la propuesta es **mover**, nunca borrar.
   - ¿`sobre-mi` / `como-trabajo` siguen con `<...>` o están al día?
   - Proyectos con el log de decisiones viejo (hace mucho que no se tocan).
   - Tabla de atajos: ¿apunta a carpetas que existen? ¿falta algún proyecto nuevo?
   - Tabla "Mis skills": ¿cada skill listado existe en `skills/`? ¿hay skills en `skills/` sin fila (no se disparan)?
   - Proyectos terminados que deberían ir a `4. Archivo/`.
   - ¿`ESTADO.md` refleja la realidad?
2. **[LAT]** Armá el reporte con el formato fijo de abajo (semáforo: verde sano / amarillo conviene tocar / rojo roto o viejo).
3. **[LAT]** Proponé de 3 a 5 arreglos concretos, priorizados, incrementales (1 fila, 1 sección, no reorganización masiva). Esperá el OK para cada uno.
4. **[DET + LAT]** Contra la guía oficial de Anthropic (cada tanto, no en cada corrida). Las otras revisiones miden tu archivo contra tu carpeta; esta lo mide contra lo que Anthropic recomienda hoy. **Corre** si lo pedís ("simplificá mi CLAUDE.md según Anthropic"), si pasaron 30 días o más desde la última revisión, o si el script dice que alguna página cambió. Para saberlo, corré `python3 scripts/guia_anthropic.py` (la ruta es relativa a la carpeta de este SKILL.md; ubicala con `find ~/.claude -name guia_anthropic.py`). Baja la versión `.md` de 5 páginas públicas de Anthropic (memoria, buenas prácticas y skills de Claude Code, buenas prácticas de skills y de prompting), compara el hash con la última vez y guarda la copia anterior para que leas el diff y no la página entera. Si corre el eje: leé el diff y compará tu `CLAUDE.md` maestro y tus instrucciones globales contra lo que pide la guía; proponé cada simplificación citando la línea de la guía y su URL. **Simplificar no es borrar:** lo que sale del maestro se mueve a su destino (regla del paso 1). Lo que choque con una regla tuya explícita (tu forma de trabajar, privacidad, reglas por proyecto) no se corta: va como duda. Al cerrar una corrida en la que el eje sí corrió, `python3 scripts/guia_anthropic.py --marcar-revisada` anota la fecha. Sin red, el script marca esa página como `error` y el reporte lo dice: no se infiere qué cambió.

## Output esperado (formato fijo)
```
## ✅ Sin cambios necesarios     ← obligatoria, aunque sea 1 ítem (lo sano se reporta como sano)
- {qué está bien}

## ⚠️ Cambios propuestos          (por área, con semáforo 🟡/🔴)
- 🟡 {qué + el arreglo concreto}

## ❓ Dudas                        (lo ambiguo va acá, no inventes la respuesta)
- {pregunta}

---
¿Aplico estos cambios? Decime qué sí y qué no.
```

## Reglas duras
1. NUNCA tocás nada sin un OK explícito, ítem por ítem.
2. El reporte SIEMPRE cierra con "¿Aplico estos cambios? Decime qué sí y qué no."
3. Propuestas incrementales por default; nada de reordenar todo de una.

## Cuándo NO usar
- Para crear cosas nuevas o subir de nivel: eso es el coach.
- Como excusa para reordenar todo de una: proponé de a poco.

## Señales de que lo hiciste bien
- [ ] El reporte tiene la sección "✅ Sin cambios necesarios" (lo sano se nombra, no se omite).
- [ ] El peso del `CLAUDE.md` maestro se midió en caracteres y, si pasó de 30.000, el reporte nombra las secciones más pesadas y propone mover (no borrar).
- [ ] Si corrió el eje de la guía de Anthropic, cada cambio propuesto cita la línea de la guía y su URL; lo que choca con una regla tuya quedó como duda.
- [ ] Cada propuesta es concreta e incremental (1 fila / 1 sección), no genérica.
- [ ] Cerró con la pregunta de aprobación.
- [ ] No tocaste nada sin OK.
