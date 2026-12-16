#!/usr/bin/env bash
#
# Agentic Second Brain uninstaller
# https://github.com/brunogiel/agentic-second-brain
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/brunogiel/agentic-second-brain/main/uninstall.sh | SB_YES=1 bash
#   (o, si clonaste el repo:  bash uninstall.sh)
#
# Saca SOLO el motor global del método (~/.claude/skills/: el coach + actualizar + migrar).
# NUNCA toca tu carpeta/brain: tu CLAUDE.md, tu identidad, tus proyectos, tu 0. Inbox,
# tus Recursos y tus skills de uso quedan intactos. El método se instala como una app;
# esto desinstala la app, no borra tus datos.
set -euo pipefail

SKILLS_DIR="${HOME}/.claude/skills"
COMMANDS_DIR="${HOME}/.claude/commands"
# Comandos sin prefijo del módulo dev: pueden ser de la persona. Se sacan SOLO si traen la marca
# agentic-second-brain:dev-<nombre>, la misma regla con la que el instalador decide no pisarlos.
MARKED_COMMANDS=("sprint" "construir")
# Incluye los nombres viejos de TODAS las generaciones (sabe-* y asb-*) además de los
# nuevos (brain-*) para que una sola corrida limpie cualquier instalación previa.
METHOD_SKILLS=("brain-coach" "coach" "sabe-coach" "agentic-second-brain-coach" "actualizar")   # migrar ya no es skill (es doc del coach); actualizar es Code-only
METHOD_COMMANDS=("brain" "brain-coach" "brain-slop" "brain-write" "brain-panel" "brain-council" "brain-prompt" "brain-deck" "brain-audit" "brain-doc" "brain-simple" "brain-recap" "brain-lesson" "brain-triage" "brain-verify" "brain-ship" "brain-newskill" "brain-evalskill" "brain-spec" "brain-transcribe" "brain-tidy" "brain-declutter" "brain-dreaming" "brain-decide" "brain-messirve" "brain-lastcheck" "dev-branch" "dev-listo" "dev-integrar" "dev-mergear" "dev-subir" "dev-limpiar" "dev-guardar" "dev-sync" "dev-construir" "sabe" "sabe-coach" "sabe-slop" "sabe-write" "sabe-panel" "sabe-council" "sabe-prompt" "sabe-deck" "sabe-audit" "sabe-doc" "sabe-simple" "sabe-triage" "sabe-verify" "asb" "asb-coach" "asb-slop" "asb-write" "asb-panel" "asb-council" "asb-prompt" "asb-deck" "asb-audit" "asb-doc" "asb-simple" "asb-triage")   # toolkit nuevo /brain-* + viejos /sabe-* + más viejos /asb-* (Code: ~/.claude/commands/)

echo ""
echo "🧠  Agentic Second Brain: desinstalar el motor global"
echo ""

# --- qué hay para sacar ---
present=0
echo "Esto saca SOLO el método (instalado como app):"
for s in "${METHOD_SKILLS[@]}"; do
  if [ -d "${SKILLS_DIR}/${s}" ]; then
    echo "  • ${SKILLS_DIR}/${s}"
    present=$((present + 1))
  fi
done

for c in "${MARKED_COMMANDS[@]}"; do
  if [ -f "${COMMANDS_DIR}/${c}.md" ] && grep -q "agentic-second-brain:dev-${c}" "${COMMANDS_DIR}/${c}.md"; then
    echo "  • ${COMMANDS_DIR}/${c}.md (el /${c} del kit)"
    present=$((present + 1))
  fi
done

if [ "$present" -eq 0 ]; then
  echo "  (no encontré el motor global en ${SKILLS_DIR}; quizás ya lo sacaste,"
  echo "   o está bundled dentro de tu carpeta para Cowork. En ese caso borrás la carpeta vos.)"
  echo ""
  echo "Tu carpeta/brain no se toca en ningún caso."
  exit 0
fi

echo ""
echo "❗ Lo que NO se toca (tu contenido, queda intacto):"
echo "  • tu carpeta del brain entera: CLAUDE.md, ESTADO.md, AGENTS.md"
echo "  • tu identidad (2. Áreas/yo/), tus proyectos, tu 0. Inbox/, tus Recursos"
echo "  • tus skills de uso (la carpeta visible skills/ de tu brain)"
echo ""

# --- confirmación (segura tanto en pipe como interactivo) ---
if [ "${1:-}" = "-y" ] || [ "${SB_YES:-}" = "1" ]; then
  reply="s"
elif [ -t 0 ]; then
  printf "¿Saco el motor global? [s/N] "
  read -r reply
else
  echo "En modo pipe necesito confirmación explícita. Volvé a correr con SB_YES=1:"
  echo "  curl -fsSL https://raw.githubusercontent.com/brunogiel/agentic-second-brain/main/uninstall.sh | SB_YES=1 bash"
  exit 0
fi

case "$reply" in
  s | S | si | Si | SI | y | Y) ;;
  *) echo "Cancelado. No toqué nada."; exit 0 ;;
esac

# --- sacar solo el motor ---
for s in "${METHOD_SKILLS[@]}"; do
  if [ -d "${SKILLS_DIR}/${s}" ]; then
    rm -rf "${SKILLS_DIR}/${s}"
    echo "  ✓ saqué ${s}"
  fi
done
# --- sacar los comandos slash del toolkit (Code: ~/.claude/commands/) ---
for c in "${METHOD_COMMANDS[@]}"; do
  if [ -f "${COMMANDS_DIR}/${c}.md" ]; then
    rm -f "${COMMANDS_DIR}/${c}.md"
    echo "  ✓ saqué /${c}"
  fi
done
# /sprint y /construir: solo si traen la marca del kit. Uno propio, sin marca, no se toca.
for c in "${MARKED_COMMANDS[@]}"; do
  if [ -f "${COMMANDS_DIR}/${c}.md" ] && grep -q "agentic-second-brain:dev-${c}" "${COMMANDS_DIR}/${c}.md"; then
    rm -f "${COMMANDS_DIR}/${c}.md"
    echo "  ✓ saqué /${c}"
  fi
done

echo ""
echo "✅ Listo. El motor global salió. Tu carpeta/brain quedó intacta."
echo "   Si además querés borrar tu contenido, borrá la carpeta a mano: es tuya, vos decidís."
echo ""
