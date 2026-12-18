# PronoLeague

Application web de **pronostics sportifs en ligues privées**, développée dans le cadre du projet B3 EPSI.

## Objectif

PronoLeague permet aux utilisateurs de créer ou rejoindre des ligues privées, de consulter les matchs à venir, de pronostiquer les scores avant le coup d’envoi et de suivre un classement calculé à partir des résultats saisis par un administrateur.

> **État du projet :** structure technique en cours de mise en place. Les fonctionnalités décrites ci-dessus constituent le périmètre prévu et ne sont pas nécessairement encore implémentées.

## Stack technique

| Couche | Technologies |
| --- | --- |
| Frontend | Angular, TypeScript, SCSS |
| Tests frontend | Jest (`jest-preset-angular`) |
| Qualité frontend | ESLint, Prettier |
| Backend / API REST | Python 3.13, FastAPI |
| Tests backend | Pytest, HTTPX |
| Qualité backend | Ruff |
| Base de données | MariaDB (XAMPP en local) |
| Accès aux données | SQLAlchemy, PyMySQL |
| Migrations | Alembic |

**Architecture :** navigateur → Angular → requêtes HTTP/JSON → FastAPI → SQLAlchemy/PyMySQL → MariaDB.

## Prérequis

- Git
- Node.js et npm compatibles avec la version d’Angular utilisée
- Python 3.13 (ou version compatible avec les dépendances)
- XAMPP avec MariaDB/MySQL et, pour phpMyAdmin, Apache
- Un terminal PowerShell sous Windows (commandes ci-dessous)

## Structure du dépôt

```text
prono-league/
├── frontend/               # Application Angular
├── backend/
│   ├── app/
│   │   ├── main.py         # Point d’entrée FastAPI
│   │   ├── database.py     # Connexion à MariaDB
│   │   ├── routers/        # Endpoints de l’API
│   │   ├── models/         # Modèles SQLAlchemy
│   │   ├── schemas/        # Schémas de validation
│   │   ├── services/       # Logique métier
│   │   └── core/           # Configuration partagée
│   ├── tests/              # Tests Pytest
│   └── requirements.txt
├── database/               # Scripts et migrations SQL
├── docs/                   # Documentation du projet
└── README.md
```

Certains dossiers peuvent être créés progressivement selon l’avancement du projet.

## Installation locale

### 1. Récupérer le dépôt

```powershell
git clone <URL_DU_DEPOT>
cd <DOSSIER_DU_DEPOT>
```

Si le dépôt est déjà ouvert dans IntelliJ, reste à sa racine.

### 2. Installer le backend

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

Si `requirements.txt` n’existe pas encore, installer les dépendances de départ :

```powershell
python -m pip install "fastapi[standard]" sqlalchemy pymysql alembic pytest httpx ruff
python -m pip freeze > requirements.txt
```

Si PowerShell empêche l’activation du venv :

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

Vérifier l’interpréteur utilisé :

```powershell
python -c "import sys; print(sys.executable)"
```

Le chemin doit pointer vers `backend\.venv\Scripts\python.exe`.

### 3. Préparer MariaDB

1. Démarrer **MySQL** dans XAMPP (et **Apache** si vous utilisez phpMyAdmin).
2. Ouvrir phpMyAdmin et exécuter :

```sql
CREATE DATABASE IF NOT EXISTS prono_league
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
```

La configuration locale initiale de `backend/app/database.py` peut utiliser :

```python
DATABASE_URL = "mysql+pymysql://root@localhost:3306/prono_league"
```

**Attention :** cette URL suppose un compte `root` sans mot de passe, uniquement pour un environnement XAMPP local. Adapter le port et les identifiants à votre installation. Ne jamais versionner de mots de passe. À terme, privilégier un utilisateur MariaDB dédié et une variable d’environnement `DATABASE_URL`.

La création de la base **ne crée pas automatiquement les tables** : elles seront ajoutées via les modèles et migrations.

### 4. Démarrer l’API

Depuis `backend`, avec `.venv` activé :

```powershell
python -m uvicorn app.main:app --reload
```

Si le point d’entrée `/health` est présent dans `app/main.py` :

- API : http://localhost:8000
- Santé : http://localhost:8000/health
- Documentation interactive : http://localhost:8000/docs

Exemple minimal de `app/main.py` :

```python
from fastapi import FastAPI

app = FastAPI(title="PronoLeague API", version="1.0.0")

@app.get("/health")
def health():
    return {"status": "ok"}
```

### 5. Installer et démarrer le frontend

Dans **un deuxième terminal**, depuis la racine du dépôt :

```powershell
cd frontend
npm install
npm start
```

Application Angular : http://localhost:4200

Si le dossier `frontend` n’existe pas encore, depuis la racine :

```powershell
npx @angular/cli new frontend --routing --style=scss --skip-git
```

## Tests et qualité

### Backend

Depuis `backend`, avec l’environnement virtuel activé :

```powershell
python -m pytest
python -m ruff check .
```

Exemple de test à placer dans `backend/tests/test_health.py` :

```python
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_health():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok"}
```

Si `python -m pytest` affiche `No module named pytest`, vérifier que `.venv` est activé, puis exécuter `python -m pip install pytest httpx`.

### Frontend

Depuis `frontend` :

```powershell
npx ng lint
npx prettier --check .
```

Pour formater :

```powershell
npx prettier --write .
```

**Jest :** si ce n’est pas encore fait, installer les dépendances :

```powershell
npm install --save-dev jest jest-preset-angular @types/jest jest-environment-jsdom jsdom
```

Il faut ensuite configurer Jest (fichier de configuration, initialisation de l’environnement Angular, adaptation de `tsconfig.spec.json` et script `test` dans `package.json`). **`npx jest` ne doit être lancé qu’une fois cette configuration terminée.**

Si ESLint ou Prettier ne sont pas encore installés :

```powershell
ng add angular-eslint
npm install --save-dev prettier
```

## Fonctionnalités prévues

- Inscription et connexion des utilisateurs
- Création de ligues privées avec code d’invitation unique
- Rejoindre une ligue via son code
- Consultation des matchs à venir
- Saisie et modification des pronostics jusqu’au coup d’envoi
- Saisie des résultats finaux par un administrateur
- Attribution automatique des points et classement des participants

Les règles détaillées, notamment le barème des points et les droits des membres, doivent être suivies dans `docs/specification.md` lorsqu’il est disponible.

## Git et sécurité

Vérifier que le `.gitignore` à la racine exclut notamment :

```gitignore
backend/.venv/
frontend/node_modules/
frontend/dist/
frontend/.angular/
__pycache__/
.pytest_cache/
.ruff_cache/
.env
.env.*
!.env.example
.idea/
```

Ne pas committer de secrets, de mots de passe, ni de fichiers d’environnement locaux.

## Dépannage rapide

| Problème | Vérification / solution |
| --- | --- |
| `No module named pytest` | Activer `backend/.venv`, puis installer `pytest` et `httpx`. |
| `uvicorn` introuvable | Installer `fastapi[standard]` dans le venv. |
| Port 8000 occupé | Arrêter l’autre serveur ou utiliser `--port 8001`. |
| Angular ne démarre pas | Vérifier Node.js, puis exécuter `npm install` dans `frontend`. |
| Connexion MariaDB refusée | Vérifier XAMPP, le port, l’utilisateur et le mot de passe. |

## Équipe

Projet de groupe **PronoLeague**, B3 EPSI.
