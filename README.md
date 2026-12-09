# Qatys — Student Social Network (BIS End-term)

| | |
|---|---|
| **Lecture** | Thursday, 8:00–11:00 |
| **Group** | TODO: group number and name |
| **Team** | 6 |
| **Project** | Qatys — Student Social Network (all KBTU events in one feed) |
| **Course** | Basics of Information Systems, KBTU, Fall 2026 |

## Team

| Student ID | GitHub username | My contribution |
|---|---|---|
| 24B032077 | [Nurches](https://github.com/Nurches) | Application & Development: Flutter app (`src/qatys`), FastAPI server (`src/server`), admin panel, deploy (Render, Neon, Firebase, TestFlight), multi-language |
| 24B032051 | [Laila0410](https://github.com/Laila0410) | Data & Database: database schema and ER diagram (`docs/schema.sql`, `docs/ER_diagram.png`), data-integrity checks (`src/server/app/checks/data_checks.sql`) |
| 24B032120 | [shpanova22](https://github.com/shpanova22) | Testing, Analytics & Integration: test cases and traceability matrix (`docs/test_cases_and_rtm.xlsx`), test runs on the live system (`docs/team/madina/`) |
| 24B031933 | [Nurkasymova](https://github.com/Nurkasymova) | Architecture & Security: role matrix and architecture (`docs/roles_and_architecture.xlsx`), security checks (`docs/team/akbota/run_checks.sh`) |
| 24B032093 | [Gulnazym-lab](https://github.com/Gulnazym-lab) | Systems Analysis & Requirements / UX: requirements (`docs/requirements.md`), user flow and usability test (`docs/team/gulnazym/`) |

## What the system does

KBTU has no fixed academic groups, so event announcements are spread over many chats and
students miss deadlines. **Qatys** gives every student one mobile feed of the communities
they follow:

* a confirmed community owner publishes an event with a registration deadline and a place limit;
* every follower gets a **push notification** at once and sees the event in the feed;
* a student registers in one tap; when the event is full they join the **waiting list** and get
  the place (and a push) when someone cancels;
* at the door the student shows a **QR ticket**; the organiser scans it with the phone's camera
  in the app's admin panel (or from `/admin`), and after the event the student can **rate** it;
* the Student Union moderates communities and students in the **admin panel**: in the app
  (Profile → Admin panel) or on the web (`/admin`).

Aim, objectives and analysis: [`docs/`](#documents).

## Demo components (End-term)

| Component | Status | What is done | Code |
|---|---|---|---|
| **5+ functions** | Works | 1) sign-up / login with a `@kbtu.kz` email and lockout; 2) follow communities → personal feed; 3) register / waiting list with automatic promotion; 4) push notifications (publish, place freed, cancel, reschedule); 5) QR ticket and check-in; 6) rating after the event; 7) request a new community; 8) offline feed, ticket and queued taps | [`src/qatys/lib/features/`](src/qatys/lib/features), [`src/server/app/services/`](src/server/app/services) |
| **Multi-language** | Works (mobile app) | The whole app in **English, Russian and Kazakh**: Profile → Language (also on the login screen), saved on the phone; dates and plurals per language. The in-app admin panel too; the `/admin` web page is in English only. | [`src/qatys/lib/l10n/`](src/qatys/lib/l10n), [`language_picker.dart`](src/qatys/lib/features/profile/presentation/language_picker.dart) |
| **Search** | Works | App: the search icon on the Feed and Explore opens one search over **communities** (name, description) and **events** (title, description, room, community), every word in any letter case, filter chips All / Communities / Events; server `GET /api/v1/search?q=` (`ILIKE` per word). Admin panel: **students** by name or email, events by title. | [`search_screen.dart`](src/qatys/lib/features/search/presentation/search_screen.dart), [`search.py`](src/server/app/services/search.py), [`admin.html`](src/server/app/static/admin.html) |
| **Admin panel** | Works | `/admin` (web): publish, edit, reschedule, cancel events; participants (CSV); QR check-in; analytics (attendance, no-show, ratings); communities and requests; students (unlock, moderator role); test push and delivery log. **In the app** (Profile → Admin panel, for moderators and community owners): the same on the phone, with a **camera QR scanner** at the door and a poster from the photo library | [`admin.html`](src/server/app/static/admin.html), [`routers/admin_panel.py`](src/server/app/routers/admin_panel.py), [`services/admin_panel.py`](src/server/app/services/admin_panel.py), [`features/admin/`](src/qatys/lib/features/admin) |

Deployed: API and admin panel at https://qatys-api.onrender.com/admin (free tier: the first
request after a pause can take about a minute). The app is installed on iPhones through TestFlight.

## How to run

**Tools:** Git; Python 3.12; Docker (for PostgreSQL 16); Flutter 3.41 (Dart 3.11); Xcode 26
only for an iPhone build. No real password or key is needed: the demo uses local values.

```bash
git clone https://github.com/Nurches/BIS-student-social-network.git
cd BIS-student-social-network

# 1. Database + server
cd src/server
docker compose up -d db                        # PostgreSQL 16 on localhost:5432
python3.12 -m venv .venv && source .venv/bin/activate
pip install -r requirements-dev.txt
cp ../../.env.example .env                     # local example values
cd ../.. && seed/run_seed.sh                   # tables + demo data (seed/README.md)
cd src/server && uvicorn app.main:app --reload # http://localhost:8000/docs, /admin

# 2. Mobile app (another terminal)
cd src/qatys
flutter pub get
flutter run --dart-define=API_BASE_URL=http://localhost:8000/api/v1
# or simply `flutter run`: mock mode with built-in demo data, no server needed
```

| Demo login | Email | Password |
|---|---|---|
| Student (app) | `nurassyl@kbtu.kz` (also `laila@`, `madina@`, `akbota@`, `gulnazym@`) | `qatys2026` |
| Admin / moderator (`/admin`) | `union@kbtu.kz` | `qatys2026` |

These are demo accounts of the seed only. Push notifications need the team's Firebase files,
which are not in git (see [`docs/deployment.md`](docs/deployment.md)); without them everything
else works.

**Tests:** `cd src/qatys && flutter analyze && flutter test` (178 tests);
`cd src/server && ruff check . && pytest` (265 tests, needs the `qatys_test` database of
docker compose).

## Repository structure

```
README.md          this file
AI_USAGE.md        which AI tools we used, for what, and what we checked
.env.example       every setting, example values only (copy to src/server/.env)
docs/              aim, objectives, competitors, SWOT, use-case and ER diagrams, API, tests
src/qatys/         Flutter mobile app (iOS; Android configured)
src/server/        FastAPI server, admin panel, tests, Dockerfile
seed/              demo data: run_seed.sh + description of every demo account and event
render.yaml        deploy of the server (Render, Docker)
```

## Documents

| Topic | File |
|---|---|
| Aim and objectives | [`docs/aim_and_objectives.md`](docs/aim_and_objectives.md) |
| Competitor analysis | [`docs/competitor_analysis.md`](docs/competitor_analysis.md) |
| SWOT | [`docs/swot.md`](docs/swot.md) |
| Use-case diagram | [`docs/use_case_diagram.png`](docs/use_case_diagram.png) (source `.svg`) |
| ER diagram | [`docs/ER_diagram.png`](docs/ER_diagram.png), schema [`docs/schema.sql`](docs/schema.sql) |
| Architecture | [`docs/architecture_diagram.png`](docs/architecture_diagram.png), [`docs/network-map.md`](docs/network-map.md) |
| Requirements (FR / NFR / BR) | [`docs/requirements.md`](docs/requirements.md) |
| API | [`docs/api.md`](docs/api.md) |
| Test cases and traceability | [`docs/test_cases_and_rtm.xlsx`](docs/test_cases_and_rtm.xlsx) |
| Deploy, TestFlight, demo | [`docs/deployment.md`](docs/deployment.md), [`docs/testflight.md`](docs/testflight.md), [`docs/demo-runbook.md`](docs/demo-runbook.md) |
| Project status | [`docs/project-status.md`](docs/project-status.md) |

## Security

No passwords or keys are in the repository: production secrets (`DATABASE_URL`, `JWT_SECRET`,
`FCM_SERVICE_ACCOUNT_JSON`) are environment variables on Render; `.env`, signing keys and the
Firebase app files are in `.gitignore`. Passwords are stored as bcrypt hashes (cost 12).
