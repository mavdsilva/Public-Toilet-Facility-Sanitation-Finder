# Demo Spring Boot + PostgreSQL

Requirements:
- JDK 17+
- Maven 3.9+ (or use your IDE's Maven integration)
- Docker (optional, for running Postgres)

Setup database (via Docker):
1) In this folder run: `docker compose up -d`

Run the app:
- Option A (env vars):
  - PowerShell:
    - `$env:DB_URL = "jdbc:postgresql://localhost:5432/demo"`
    - `$env:DB_USERNAME = "postgres"`
    - `$env:DB_PASSWORD = "postgres"`
  - Then: `mvn spring-boot:run`
- Option B (edit properties):
  - Update `src/main/resources/application.properties` with your DB creds and run: `mvn spring-boot:run`

Test endpoints:
- List users: `curl http://localhost:8080/api/users`
- Create user: `curl -X POST http://localhost:8080/api/users -H "Content-Type: application/json" -d '{"name":"Alice","email":"alice@example.com"}'`
- Get by id: `curl http://localhost:8080/api/users/1`

Notes:
- JPA `ddl-auto=update` will create the `users` table automatically.
- Default DB creds align with `docker-compose.yml`.
