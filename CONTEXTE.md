# Contexte IA — PronoLeague

## C'est quoi ?
Application web de pronostics de football entre amis. Chaque joueur saisit le score qu'il prévoit pour un match. Quand le résultat final est enregistré, l'application calcule les points et affiche le classement.

## Architecture
```text
Utilisateur ↔ Frontend Angular (TypeScript) ↔ API REST (JSON) ↔ Backend FastAPI (Python) ↔ MariaDB
```
- **Frontend (Angular)** : pages, matchs, formulaire de pronostics, classement. Parle au backend via des services HTTP.
- **Backend (FastAPI)** : API, validation des données, règles métier (pronostics, points, classement). Les contrôles importants sont faits ici.
- **MariaDB** : utilisateurs, matchs, scores finaux, pronostics. Le frontend n'accède à la base que via l'API.
- Relations : un utilisateur a plusieurs pronostics ; un match reçoit les pronostics de plusieurs utilisateurs.

## Structure prévue (à vérifier dans le dépôt réel)
```text
frontend/   Angular (src/app/ : pages, composants, services)
backend/    FastAPI (app/, tests/, db/)
docs/       Documentation et schémas
CONTEXTE.md, README.md, .env.example
```

## Qualité
- Frontend : Jest (tests), ESLint (lint)
- Backend : pytest (tests), Ruff (lint)

## Consignes pour l'IA
- Séparer interface, logique métier et stockage.
- Lire le code et la doc existants avant toute modification.
- Distinguer décisions validées et propositions ; noter les décisions importantes ici.

## À préciser (non défini, ne pas supposer)
- Barème des points
- Source des résultats des matchs
- Date limite de saisie des pronostics
- Authentification
