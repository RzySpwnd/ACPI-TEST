# CPISF — Center for Public Intelligence and Strategic Foresight

Full-stack Java web app: **Spring Boot 3 + Thymeleaf + Spring Security (form login, sessions) + MySQL**.

## Run it

1. Create and seed the database:
   `mysql -u root -p < db/cpisf_db.sql`
2. Edit `src/main/resources/application.properties` (or set `DB_USER` / `DB_PASSWORD` environment variables).
3. Create the first administrator by setting these once, before starting:
   `ADMIN_EMAIL=you@example.org ADMIN_PASSWORD=choose-a-strong-one`
4. `mvn spring-boot:run` and open http://localhost:8080

Needs Java 17+ and Maven. Lombok must be enabled in your IDE (annotation processing).

## Pages

| URL | Who | What |
|---|---|---|
| `/` | everyone | Home: vision, mission, purpose, how CPISF works, six domains, divisions (from DB), principles |
| `/departments/{code}` | everyone | One division: description, units, its published work (IAKI, CIID, PRSC, IGDD, SUPP) |
| `/publications`, `/publications/{id}` | everyone | Published reports only |
| `/login` | everyone | Form login (email + password) |
| `/dashboard` | signed in | Personal stats, items awaiting review |
| `/reports`, `/reports/new`, `/reports/{id}` | staff roles | Internal workspace |
| `/admin/users`, `/admin/units`, `/admin/audit` | SUPER_ADMIN | Accounts, units, audit log |

## Report workflow

STAFF writes a draft, submits it for REVIEW, then a DIVISION_HEAD (same division), EXECUTIVE_DIRECTOR or SUPER_ADMIN publishes it. Only PUBLISHED reports appear on public pages.

## Project layout

```
org.cpisf
  config/       SecurityConfig, AdminSeeder, AuthAuditListener
  controller/   Home, Dashboard, Department, Publication, Report, Admin (+ form objects)
  model/        Role, Department, User, Unit, Report, AuditLog
  repository/   Spring Data repositories
  service/      AppUserDetailsService, CurrentUser, AuditService
resources/templates/   Thymeleaf pages (fragments.html = shared header/footer)
resources/static/css/style.css
```

## Notes

- Passwords are stored as BCrypt hashes. Never put real passwords in `application.properties` on GitHub.
- `ddl-auto=update` creates missing tables, but never inserts data, so keep `db/cpisf_db.sql` for the seed rows.
- There is no public sign-up; the SUPER_ADMIN creates accounts at `/admin/users`.
