#!/usr/bin/env sh
# Instala la skill planfirst para Claude Code, Codex y OpenCode (nivel usuario).
# Uso: ./install.sh            -> instala en el perfil del usuario
#      ./install.sh --project  -> instala en el directorio actual (.claude/.agents/.opencode)
set -eu
SRC="$(cd "$(dirname "$0")" && pwd)/skills/planfirst"
if [ "${1:-}" = "--project" ]; then
  DESTS=".claude/skills .agents/skills .opencode/skills"
else
  DESTS="$HOME/.claude/skills $HOME/.codex/skills $HOME/.agents/skills $HOME/.config/opencode/skills"
fi
for d in $DESTS; do
  mkdir -p "$d"
  rm -rf "$d/planfirst"
  rm -rf "$d/don-dependencio"  # nombre anterior de esta skill
  cp -R "$SRC" "$d/planfirst"
  echo "instalada: $d/planfirst"
done
echo "Herramientas obligatorias: ver skills/planfirst/references/herramientas.md"
