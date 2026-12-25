# Architecture — Claude Setup

## Les quatre piliers
| Pilier | Localisation | Rôle |
|---|---|---|
| Second Brain | ~/brainOS/ | Profil, environnement, objectifs, agents, projets, apprentissages |
| Skills | ~/brainOS/skills/ | Procédures réutilisables, à sélectionner et contrôler |
| Sous-agents | ~/.claude/agents/ | Profils facultatifs à copier manuellement après examen |
| MCP | Configuration Claude Code | Outils et permissions à valider explicitement |

Au démarrage, lire les fichiers pertinents du Second Brain, choisir une procédure, déléguer si nécessaire avec les permissions normales, puis enregistrer les apprentissages utiles. Ne pas lire ou exposer de secrets. L'installation locale crée uniquement les fichiers manquants; les dépendances sont des étapes manuelles.
