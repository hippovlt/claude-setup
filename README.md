# Claude Setup — Autonomous Dev Setup

*Pack intégré à ma bibliothèque de skills.*

Un bootstrap conversationnel pour organiser Claude Code : Second Brain local, CLIs, skills, sous-agents, MCP et agent personnel.

Cette adaptation privilégie un setup local vérifiable, sans scripts téléchargés exécutés automatiquement, sans collecte ni stockage de clés d'API et sans désactivation des permissions Claude Code.

## Démarrage

1. Cloner le dépôt : `git clone https://github.com/hippovlt/claude-setup.git`.
2. Examiner les fichiers et les scripts.
3. Depuis le répertoire `claude-setup`, lancer `bash install.sh` (macOS/Linux/WSL, Bash et Python 3).
4. Suivre la checklist affichée pour les installations tierces et les intégrations facultatives.

Le script initialise les modèles locaux de mémoire et d'agent, préserve les fichiers existants, puis présente les étapes facultatives plutôt que d'installer automatiquement des dépendances non vérifiées.

## Composants
- `~/brainOS/` : profil, environnement, objectifs, projets, apprentissage et agents.
- CLIs : Claude Code, GitHub CLI, Vercel, Playwright et jq, à installer manuellement si souhaité.
- Skills officiels : [anthropics/skills](https://github.com/anthropics/skills).
- Sous-agents : [msitarzewski/agency-agents](https://github.com/msitarzewski/agency-agents). Examiner et sélectionner les profils à la main.
- MCP : Playwright, à configurer après validation d'une version et des permissions.
- Clés API : gérer directement dans le gestionnaire de secrets approprié ou via l'authentification officielle; ne jamais les saisir dans le setup, ni les lire dans le contexte de l'agent.

Voir [le skill](SKILL.md), [l'architecture](docs/ARCHITECTURE.md) et [le dépannage](docs/TROUBLESHOOTING.md).

Les dépendances externes ne sont pas redistribuées ici; leurs conditions de licence propres restent applicables.

## Licence

[Licence MIT](LICENSE) pour les contributions originales de ce dépôt et les éléments expressément autorisés sous MIT. Les éléments tiers conservent, le cas échéant, leurs propres conditions.
