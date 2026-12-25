#!/usr/bin/env bash
set -euo pipefail
umask 077
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/colors.sh"
source "$SCRIPT_DIR/lib/ask.sh"
if ! ask_yes_no "Créer un agent personnel ?" "n"; then exit 0; fi
export CS_BRAIN_PATH="${CS_BRAIN_PATH:-$HOME/brainOS}"
export CS_AGENT_ID="$(ask "Nom court de l'agent" "bro")"
[[ "$CS_AGENT_ID" =~ ^[a-zA-Z0-9_-]+$ ]] || { echo "Identifiant invalide"; exit 1; }
export CS_USER_NAME="$(ask "Ton prénom (ou alias)" "Dev")"
export CS_AGENT_TONE="$(ask "Ton de l'agent (formel, direct, cool)" "direct")"
python3 - "$SCRIPT_DIR/../templates" <<'PY'
import os,pathlib,re,sys
root=pathlib.Path(os.environ["CS_BRAIN_PATH"]).expanduser()
if not root.is_absolute(): raise SystemExit("Chemin absolu requis")
agent=root/"agents"/os.environ["CS_AGENT_ID"]
agent.mkdir(parents=True,exist_ok=True)
values={"AGENT_ID":os.environ["CS_AGENT_ID"],"USER_NAME":os.environ["CS_USER_NAME"],"TONE":os.environ["CS_AGENT_TONE"],"TONE_DESC":"S'adapter aux préférences exprimées, rester concis et clair.","BRAIN_PATH":str(root)}
templates=pathlib.Path(sys.argv[1])
for path,src in [(agent/"soul.md","soul.md"),(root/"CLAUDE.md","CLAUDE.md")]:
 t=re.sub(r'\{\{([A-Z_]+)\}\}',lambda m:values.get(m[1],m[0]),(templates/src).read_text())
 try:
  with path.open("x",encoding="utf-8") as out:out.write(t)
 except FileExistsError:print("Préservé :",path)
PY
