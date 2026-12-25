#!/usr/bin/env bash
set -euo pipefail
umask 077
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
command -v python3 >/dev/null || { echo "Python 3 requis."; exit 1; }
source "$SCRIPT_DIR/scripts/lib/colors.sh"
source "$SCRIPT_DIR/scripts/lib/log.sh"
source "$SCRIPT_DIR/scripts/lib/ask.sh"
if ! ask_yes_no "Initialiser les modèles locaux (sans installation distante) ?" "n"; then exit 0; fi
export CS_BRAIN_PATH="$(ask "Path du Second Brain" "$HOME/brainOS")"
export CS_BRAIN_PATH="${CS_BRAIN_PATH/#\~/$HOME}"
[[ "$CS_BRAIN_PATH" = /* ]] || { echo "Chemin absolu requis."; exit 1; }
for script in 00-detect-system 01-init-second-brain 02-install-clis 03-install-skills 04-setup-mcp 05-collect-keys 06-create-agent; do
  bash "$SCRIPT_DIR/scripts/$script.sh"
done
printf 'Second Brain : %s\n' "$CS_BRAIN_PATH"
echo "Étapes facultatives : voir la checklist précédente."
