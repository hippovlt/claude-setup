#!/usr/bin/env bash
set -euo pipefail
umask 077
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/colors.sh"
source "$SCRIPT_DIR/lib/ask.sh"
export CS_BRAIN_PATH="${CS_BRAIN_PATH:-$HOME/brainOS}"
export CS_USER_NAME="$(ask "Ton prénom (ou alias)" "Dev")"
export CS_USER_ROLE="$(ask "Ton rôle" "dev")"
export CS_USER_STACK="$(ask "Stack principal" "ts")"
export CS_USER_LEVEL="$(ask "Niveau Claude Code" "intermédiaire")"
python3 - "$SCRIPT_DIR/../templates" <<'PY'
import os,pathlib,platform,sys,shutil,re
root=pathlib.Path(os.environ["CS_BRAIN_PATH"]).expanduser()
if not root.is_absolute(): raise SystemExit("Chemin absolu requis")
templates=pathlib.Path(sys.argv[1])
root.mkdir(parents=True,exist_ok=True)
for name in ["agents","skills","Projects","learning","subagent","Large Memory","dashboard","rules"]:
 (root/name).mkdir(exist_ok=True)
values={"NAME":os.environ["CS_USER_NAME"],"ROLE":os.environ["CS_USER_ROLE"],"STACK":os.environ["CS_USER_STACK"],"LEVEL":os.environ["CS_USER_LEVEL"],"OS":platform.system(),"ARCH":platform.machine(),"SHELL":os.getenv("SHELL","unknown"),"NODE":shutil.which("node") or "non installé","PYTHON":platform.python_version(),"BRAIN_PATH":str(root)}
for name in ["user.md","environment.md","goals.md"]:
 t=(templates/name).read_text()
 t=re.sub(r'\{\{([A-Z_]+)\}\}', lambda m: values.get(m[1],m[0]),t)
 try:
  with (root/name).open("x",encoding="utf-8") as file: file.write(t)
 except FileExistsError: print("Préservé :",name)
PY
