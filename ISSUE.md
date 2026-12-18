# ISSUE — Mémo des problèmes rencontrés

Liste des problèmes rencontrés, notamment les erreurs faites par l'IA, pour ne pas les reproduire.

## 1. `node_modules` oublié dans le `.gitignore` et poussé sur le dépôt

- **Problème** : l'IA a oublié d'ajouter `node_modules` au `.gitignore`. Le dossier `node_modules` a donc été commité et poussé avec tous les modules.
- **Conséquences** : dépôt très lourd, historique pollué, conflits inutiles.
- **À faire pour corriger** :
  - Vérifier que `node_modules/` est dans le `.gitignore` (racine et `frontend/`).
  - Retirer les modules du suivi git : `git rm -r --cached frontend/node_modules`, puis commit et push.
  - Si besoin, nettoyer l'historique (ex. `git filter-repo`).
- **Règle** : vérifier le `.gitignore` et `git status` avant tout `git add` / `push`.

## Modèle pour les prochains problèmes

- **Problème** :
- **Conséquences** :
- **Correction** :
- **Règle à retenir** :
