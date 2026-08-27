# Centre Médical - Backend

Application web Spring Boot pour la gestion des visites dans un centre médical.

## Technologies

- Java 17
- Spring Boot 3.2.5
- Spring Web
- Spring Data JPA / Hibernate
- PostgreSQL
- Maven
- Bean Validation
- JSP / JSTL
- Chart.js

## Structure du projet

```
backend/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/centremedical/
│   │   │       ├── CentreMedicalApplication.java
│   │   │       ├── config/
│   │   │       ├── controller/
│   │   │       │   ├── WebController.java
│   │   │       │   ├── MedecinController.java
│   │   │       │   ├── PatientController.java
│   │   │       │   └── VisiteController.java
│   │   │       ├── dto/
│   │   │       ├── entity/
│   │   │       ├── exception/
│   │   │       ├── mapper/
│   │   │       ├── repository/
│   │   │       └── service/
│   │   └── resources/
│   │       └── application.properties
│   └── main/
│       └── webapp/
│           └── WEB-INF/
│               └── views/
│                   ├── layout/
│                   │   ├── header.jsp
│                   │   └── footer.jsp
│                   ├── dashboard.jsp
│                   ├── patients.jsp
│                   ├── medecins.jsp
│                   └── visites.jsp
├── pom.xml
└── README.md
```

## Prérequis

- Java 17+
- Maven 3.8+
- PostgreSQL 12+
- PostgreSQL doit avoir une base de données nommée `centre_medical`

## Configuration

Modifier `src/main/resources/application.properties` si nécessaire :

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/centre_medical
spring.datasource.username=postgres
spring.datasource.password=postgres
```

## Lancer le backend

```bash
cd backend
./run.cmd
```

Le serveur démarre sur `http://localhost:8080`.

## URLs

- `http://localhost:8080/dashboard` - Tableau de bord
- `http://localhost:8080/patients` - Gestion des patients
- `http://localhost:8080/medecins` - Gestion des médecins
- `http://localhost:8080/visites` - Gestion des visites

## API REST

- `GET    /api/medecins`
- `GET    /api/medecins/{code}`
- `POST   /api/medecins`
- `PUT    /api/medecins/{code}`
- `DELETE /api/medecins/{code}`

- `GET    /api/patients`
- `POST   /api/patients/search`
- `GET    /api/patients/{code}`
- `POST   /api/patients`
- `PUT    /api/patients/{code}`
- `DELETE /api/patients/{code}`

- `GET    /api/visites`
- `GET    /api/visites/medecin/{codemed}`
- `GET    /api/visites/patient/{codepat}`
- `GET    /api/visites/date/{date}`
- `GET    /api/visites/{codemed}/{codepat}/{date}`
- `POST   /api/visites`
- `PUT    /api/visites/{codemed}/{codepat}/{date}`
- `DELETE /api/visites/{codemed}/{codepat}/{date}`
