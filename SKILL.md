---
name: claude-setup
description: Guide conversationnel de préparation d'un environnement Claude Code avec Second Brain, CLIs, MCP, skills et agent personnel.
---

# Claude Setup

Le setup prépare la mémoire locale et un agent personnel, puis guide l’utilisateur dans les étapes tierces à valider séparément. Il ne collecte aucune clé et n’installe aucun logiciel distant automatiquement.

## Procédure

00 — Détecter le système et les commandes disponibles.
01 — Initialiser le Second Brain et le profil, sans écraser les fichiers existants.
02 — Vérifier les CLIs; proposer la documentation officielle d'installation.
03 — Présenter les collections de skills et agents; examiner leurs fichiers avant installation manuelle.
04 — Guider la configuration MCP avec une version choisie et les autorisations normales.
05 — Expliquer l'authentification propre à chaque service sans collecter de secrets.
06 — Créer l'agent personnel et son `soul.md`.
07 — Récapituler le résultat et les étapes restantes.

Les questions concernent le chemin du Second Brain, prénom, rôle, stack, niveau Claude Code, nom et ton de l'agent personnel. Aucune valeur secrète demandée.

Après lecture des fichiers, lancer `bash install.sh` depuis une copie locale du [dépôt](https://github.com/hippovlt/claude-setup). Les étapes facultatives nécessitent un choix de l'utilisateur. Un blocage n'autorise jamais à désactiver les contrôles de permission.

Voir [architecture](docs/ARCHITECTURE.md) et [dépannage](docs/TROUBLESHOOTING.md).
