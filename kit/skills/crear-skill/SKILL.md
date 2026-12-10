---
name: crear-skill
description: >
  Arma un skill nuevo bien hecho siguiendo la anatomía que funciona.
  Usalo cuando el usuario diga "creá un skill", "armame un skill", "quiero un skill para X",
  "convertí esto en skill", "esto lo hago siempre, hagámoslo skill".
---

# crear-skill: armar una receta que funcione

## Qué es
Convertís una tarea que repetís en un skill: un `SKILL.md` que se dispara con una frase. No lo armás de cualquier forma, seguís la anatomía y esquivás los errores típicos. La doctrina completa está en tu Recurso `3. Recursos/arquitectura-skills.md`.

## Qué lee y escribe
- **Lee:** `3. Recursos/arquitectura-skills.md` (la doctrina/anatomía).
- **Escribe:** crea `skills/<nombre>/SKILL.md` y edita la tabla "Mis skills" del `CLAUDE.md` raíz (la fila que lo dispara). Nada más.

## Antes de empezar: la regla de 3
Preguntá: ¿ya hiciste esta tarea 3 veces? Si no, avisá que es prematuro y ofrecé esperar. Un skill para algo que hacés una sola vez es laburo al pedo.

## Arrancá de lo que ya hiciste (no de cero)
Si pasaste la regla de 3, esas 3 veces *son* el material: pedile que traiga los pedidos viejos (lo que le dijo al asistente esas veces) y destilá el proceso de ahí, en vez de inventar desde una hoja en blanco. Sale mejor y más rápido — ya tenés las frases reales y los pasos que de verdad usa. Si no los tiene a mano, seguí con la entrevista normal.

## Flujo
1. **[LAT]** ¿Qué tarea automatiza? Que la describa en términos de su trabajo, no de código.
2. **[LAT]** Las frases reales que lo disparan. No "hace reportes", sino "cargá la factura", "subí el resumen". Esto es lo que hace que se dispare solo cuando hace falta.
3. **[LAT]** Separá los pasos en DET (mecánico, se clava o lo hace un script) y LAT (criterio). Marcá cada uno.
4. **[LAT]** Qué archivos lee y escribe (para no pisar nada por accidente).
5. **[LAT]** Cómo se ve un buen resultado: qué devuelve + 2 o 3 señales de que salió bien.
6. **[LAT] (eval-first, recomendado)** Antes de escribir las instrucciones, anotá 2-3 casos concretos de prueba con su resultado esperado ("si digo X, debería hacer Y"). Es la práctica #1 de la doctrina oficial de skills: te asegura que resolvés un problema real, no uno imaginario, y te deja con qué chequearlo después. Ofrecelo; si dice que no, seguí.
7. **[DET]** Escribí el `SKILL.md` en `skills/<nombre>/SKILL.md` **de la carpeta del usuario** (carpeta a secas y a la vista; la abre y la edita). **Y anotalo en la tabla "Mis skills" del `CLAUDE.md` raíz con su frase gatillo — ese paso es lo que lo hace disparar:** el asistente lo encuentra por la tabla, no por la carpeta. Sin la fila, el archivo está pero no se activa. (Así anda igual en Code, Cowork y Codex.)
8. **[DET] (período de prueba)** Todo skill nuevo nace **a prueba**: nadie sabe todavía si anda hasta que corre de verdad. Poné en su frontmatter `estado: prueba` y `prueba: 0/N`, y agregá una sección `## Período de prueba` (ver más abajo). `N` se fija ahora:
   - **3** si es un worker simple.
   - **4** si tiene un script o lo usan otros skills o procesos programados.
   - **5** si orquesta, o toca algo de afuera (mails, terceros, plata, producción).
9. **[LAT] (verificá el disparo)** Antes de darlo por hecho, preguntá *"¿cuándo usarías el skill `<nombre>`?"*. Si recita algo que no matchea las frases reales con las que lo vas a llamar, afiná la descripción — el problema de un skill que no dispara casi siempre vive ahí, no en los pasos.

## Período de prueba (lo que escribís en el skill nuevo)

La sección `## Período de prueba` del skill nuevo lleva tres cosas:

1. **El paso de cierre:** «al terminar cada corrida real, correr `retro` en modo prueba con `target: <este skill>`». Si el módulo `dev` no está instalado, hacelo a mano: contrastá la corrida con el `SKILL.md`, aplicá lo obvio, preguntá lo simple y anotá lo complejo.
2. **Lo que falta probar:** los casos del paso 6 que todavía no corrieron de verdad.
3. **Una línea por corrida:** fecha, qué se aplicó, qué se preguntó. Arranca vacía.

Cómo se mueve:

- **Qué cuenta como corrida:** un uso real del skill. Las pruebas del día en que lo armaste no cuentan.
- **Cada corrida** sube el contador (`prueba: 1/N`, `2/N`…). Lo obvio se aplica solo, lo simple se le pregunta al usuario, lo complejo se anota para pensarlo después.
- **Sale de prueba** al llegar a `N/N`, siempre que las dos últimas corridas no hayan traído nada no obvio, y con el OK del usuario: `estado: aprobado`. Si siguen apareciendo cosas, sigue a prueba.
- **Si a los 30 días no llegó a 3 corridas**, la prueba falla por falta de uso: el skill no se usa, y un skill que no se usa estorba. Sale de la tabla «Mis skills» del `CLAUDE.md` raíz (deja de dispararse), la carpeta queda, y el usuario decide si lo reintenta o lo borra. Nada se saca sin su visto bueno.

## Checklist del skill que armás (lo que tiene que tener)
Un skill bien hecho declara, como mínimo:
- [ ] **1 regla dura** (qué NUNCA / SIEMPRE hace).
- [ ] **Output con formato** (un ejemplo de cómo se ve lo que devuelve).
- [ ] **2-3 señales de éxito binarias** (verificables, no "parece que anduvo").
- [ ] **Cuándo NO usar** (los bordes).
- [ ] **Qué archivos lee y escribe.**
- [ ] **`estado: prueba`, `prueba: 0/N` y su sección `## Período de prueba`.**

## Errores que le hacés esquivar (de reference, sección 5)
- Clonar un skill cambiando un dato: parametrizá, que tome el dato como entrada.
- Pedirle al modelo cuentas grandes: contar o cruzar muchas filas es script (DET).
- Mega-skill: si una parte sirve para varias cosas, sacala a su propio skill chico y reusala.
- Sin señales de éxito: si al terminar no sabés si salió bien, falta definirlo.

## Cuándo NO usar
- Para algo que hiciste una sola vez (regla de 3).
- Para una tarea de un proyecto puntual que no se repite (eso vive en el proyecto).
- Para retocar un skill que ya está aprobado: eso no es crear, no vuelve a prueba.

## Señales de que lo hiciste bien
- El skill se dispara solo con las frases reales del usuario.
- Los pasos están marcados DET/LAT.
- Tiene señales de éxito claras, no un "parece que anduvo".
- Nace con `estado: prueba` y un `N` elegido a propósito, no por defecto.
