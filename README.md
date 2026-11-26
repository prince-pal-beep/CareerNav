# CareerNav

CareerNav is a web platform for career guidance and hiring. Candidates discover careers that fit their skills, see exactly what to learn next, build or upload a resume, and apply for jobs. Employers post jobs and review applicants and their resumes. Administrators manage the career and skill data and moderate job posts.

## Features

| Role | What they can do |
|---|---|
| **Candidate** | Skill profile · ranked career matches · skill gap analysis · learning roadmap · **resume builder** (summary, experience, education, projects, certifications) · **resume upload** (PDF/DOC/DOCX) · print-ready resume (save as PDF) · job search with match % · application tracking |
| **Employer** | Post jobs with required skills · review applicants · open applicants' uploaded or built resumes · shortlist / select / reject |
| **Admin** | Dashboard · approve / reject jobs · block or delete users · manage careers and skills · reports |

### How matching works
Career matching is rule-based: 80% skill coverage against the levels a career requires, plus 20% interest match. The skill gap report and learning roadmap are generated from the same data. The logic lives in `service/` so it can be swapped for another model later.

### Resumes
- **Builder:** details and sections are stored in the database; skills come from the candidate's profile. The preview page is print-styled: use *Download PDF* and choose "Save as PDF".
- **Upload:** PDF, DOC or DOCX up to 2 MB. File type is checked by extension and file signature. Files are stored in the database, so they survive restarts on cloud hosts.
- **Privacy:** an employer can open a resume only if the candidate applied to one of that employer's jobs.

## Tech stack
Java 11+ · JSP / Servlets / JSTL · MySQL 8 (JDBC) · Bootstrap 5 · Apache Tomcat 9 · Maven

## Project structure
```
├── pom.xml
├── Dockerfile
├── src/main/
│   ├── java/com/careernav/
│   │   ├── config/        DBConnection, AppConfig (start-up, password hashing)
│   │   ├── controller/    servlets: auth/, candidate/, employer/, admin/
│   │   ├── dao/           User, Career, Skill, Job, Application, Resume, Message
│   │   ├── model/         beans: User, Career, Skill, Job, Application, Resume*, ...
│   │   ├── service/       CareerRecommendationEngine, SkillGapService, ResumeService
│   │   └── filter/        AuthenticationFilter, RoleAccessFilter
│   ├── resources/
│   │   ├── schema.sql                  tables + sample data (safe to re-run)
│   │   ├── resume_tables_update.sql    only the resume tables, for existing databases
│   │   └── db.properties.example
│   └── webapp/
│       ├── index.jsp, about.jsp, contact.jsp
│       ├── assets/ (css, js, images)
│       └── WEB-INF/ (web.xml, views/: common, auth, candidate, employer, admin)
```

## Run locally
Requirements: JDK 17, Maven 3.9+, MySQL 8, Tomcat 9 (not 10+).

1. Run `src/main/resources/schema.sql` in MySQL.
2. Copy `db.properties.example` to `db.properties` (same folder) and set your MySQL password.
3. `mvn clean package`
4. Copy `target/careernav.war` into Tomcat's `webapps/` and start Tomcat.
5. Open `http://localhost:8080/careernav/`

Default admin (created on first start): `admin@careernav.com` / `Admin@123` — change it right away.

## Deploy with Docker (Render, Railway, ...)
The `Dockerfile` builds the WAR and serves it at the site root. Set these environment variables on the host (they override `db.properties`):

- `DB_URL` e.g. `jdbc:mysql://HOST:PORT/DBNAME?useSSL=true&serverTimezone=UTC`
- `DB_USER`
- `DB_PASSWORD`
- `PORT` = `8080`

## Security
Salted PBKDF2 password hashes · prepared statements · session-fixation protection · HTTP-only cookies · role-based URL filters · escaped output · validated uploads served with a fixed content type.


## Added features (report version)
- Employer: company profile (`/employer/profile`), candidate search (`/employer/candidates`), edit/delete own jobs (`/employer/edit-job`).
- Admin: edit careers and skills (Edit button on the Careers and Skills pages).
- All users: Feedback page (`/feedback`).
- Plain-Java unit tests for the business logic: `src/test/java/com/careernav/UnitTests.java`
  (`java -cp target/classes:target/test-classes com.careernav.UnitTests`).
