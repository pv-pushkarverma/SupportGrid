# Contributing to SupportGrid

Read this once. After that you should not need to ask how things work.

## Branches
- `main`: stable, demo-ready. Only the owner merges into it, at milestones.
- `dev`: where finished work comes together. Default branch. Never push directly.
- Your work: one branch per task, created from `dev`, named `feat/<task>`, `fix/<task>` or `chore/<task>`
  (examples: `feat/tickets-create`, `feat/java-categories`, `fix/login-401`).

## Your daily flow
```
git checkout dev && git pull
git checkout -b feat/your-task
# ...write code...
git add .
git commit -m "feat: short description of what you did"
git pull origin dev            # catches conflicts early
git push -u origin feat/your-task
```
Then open a Pull Request into `dev` on GitHub. The owner merges it with "Squash and merge".

## Pull requests
- One task per PR, small and focused.
- Say in two lines what you built and how you tested it.
- Make sure the project still starts before you open it.

## Commit messages
Start with `feat:` (new thing), `fix:` (bug), `docs:` (documentation) or `chore:` (setup, config).

## Where code lives
```
client/               React app (Vite)
services/dotnet-api/  ASP.NET Core API: auth, users, tickets, comments, SLA
services/java-api/    Spring Boot API: categories, attachments, history, email, analytics
db/migrations/        SQL files. The ONLY way the database structure changes.
docs/                 Notes and diagrams
```
Inside a service, group code by feature (one folder per feature: Auth, Tickets, ...), not by type.

## Project rules (these keep two backends from breaking each other)
1. **Database changes:** add a new numbered file in `db/migrations/` (`V2__what_it_does.sql`). Never edit a file that has already been applied. Never use EF Core migrations or `ddl-auto=update`.
2. **One writer per table.** Each table is written by one service only; the other may read it. Check the table list before adding writes.
3. **Same response shape everywhere:** `{ "success": true, "data": ... }` or `{ "success": false, "message": "..." }`.
4. **Login token:** the .NET API issues the JWT, the Java API only verifies it. Claims: `sub`, `email`, `name`, `role`.
5. **Never commit secrets.** `.env` stays on your machine; share only `.env.example`.

## Run it locally
```
cp .env.example .env           # then edit the password
docker compose up -d           # Postgres + applies db/migrations
```
Then start the service you are working on (`dotnet run`, `mvn spring-boot:run` or `npm run dev`).
Each person has their own local database. Pull `dev` and run `docker compose run --rm flyway` to get new tables.