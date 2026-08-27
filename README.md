# Centre Médical - Gestion des visites

Application complète de gestion des visites dans un centre médical, avec backend Spring Boot et frontend JSP.

## Architecture

```
centre-medical/
└── backend/          # Spring Boot + Hibernate + PostgreSQL + JSP
```

## Démarrage rapide

### 1. Base de données PostgreSQL

Créer une base de données nommée `centre_medical` :

```sql
CREATE DATABASE centre_medical;
```

### 2. Backend

```powershell
cd backend
.\run.cmd
```

Le backend démarre sur `http://localhost:8082` et sert à la fois l'API REST et les pages JSP.

## Fonctionnalités

- Tableau de bord avec statistiques et graphiques Chart.js
- Gestion des médecins (CRUD)
- Gestion des patients (CRUD + recherche automatique)
- Gestion des visites (CRUD)
- Interface web JSP avec Bootstrap 5
- Notifications et alertes
- Modales pour les formulaires
- Design moderne avec animations CSS

## Technologies

### Backend
- Java 17
- Spring Boot 3.2.5
- Spring Data JPA / Hibernate
- PostgreSQL
- Maven
- JSP / JSTL
- Chart.js

## Ordre de démarrage

1. Démarrer PostgreSQL
2. Démarrer le backend : `cd backend && .\run.cmd`

Le frontend JSP est servi directement par le backend sur `http://localhost:8082`.

## Documentation

- [Backend README](./backend/README.md)
