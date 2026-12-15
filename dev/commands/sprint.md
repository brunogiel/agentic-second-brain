---
description: Corre un sprint del módulo dev. Toma varios specs aprobados y abre un frente por spec, cada uno con su `construir`, con tablero, integración y OK de subida. Usalo con "corré el sprint", "largá estos frentes", "construí estos specs en paralelo". No es para un solo spec: eso es `construir`.
---

Corré un sprint con los specs que te den ($ARGUMENTS). Si no hay ninguno, preguntá cuáles.

1. Leé `~/.claude/skills/brain-coach/dev/skills/sprint/SKILL.md` y seguí su flujo. Ese archivo
   es la fuente de verdad.
2. Cada frente corre `construir`, que está en
   `~/.claude/skills/brain-coach/dev/skills/construir/SKILL.md`. Poné ese path en el brief de cada
   frente: la sesión nueva no sabe dónde está.
3. `auditar-spec`, `preflight`, `aceptar` y `retro` están en la misma carpeta,
   `~/.claude/skills/brain-coach/dev/skills/`.

<!-- agentic-second-brain:dev-sprint (el instalador busca esta marca para no pisar un /sprint propio) -->
