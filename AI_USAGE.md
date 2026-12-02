# AI usage — Qatys (Team 6)

We used AI a lot, and we say so openly. Below: which tools, for what, and how we checked
the result. Each member also describes their own AI use in their individual report.

## Tools

| Tool | Who | Used for |
|---|---|---|
| **Claude Code** (Anthropic, coding agent in VS Code) | Nurassyl (24B032077) | Writing most of the code of `src/qatys` (Flutter) and `src/server` (FastAPI), the admin panel, tests, deploy scripts and most documents in `docs/`; the English / Russian / Kazakh translations; the use-case and architecture diagrams |
| Claude Code (same sessions) | prepared for the members | First drafts of the members' artifacts (SQL checks, test cases, security script, requirements drafts). Commits of these files carry the trailer `Prepared-by: AI agent (session of Nurassyl Turarbek)`; each member reviews, runs and explains their own part |
| TODO: each member adds a row | 24B032051, 24B032120, 24B031933, 24B032093 | the AI tools they used themselves (for example to write SQL or test cases) |

## What we checked or changed

**Every change is tested before it is committed.**

* **Automated tests:** 146 Flutter tests (`flutter test`) and 249 server tests (`pytest`
  on a real PostgreSQL 16), plus `flutter analyze` and `ruff`. AI-written code was not
  accepted until these passed.
* **Real devices:** pushes, QR tickets and registration were run by hand on iPhones through
  TestFlight against the deployed server (test runs of 12 Nov, 19 Nov and 26 Nov, see
  `docs/test_cases_and_rtm.xlsx` and `docs/team/madina/`).
* **Load test:** Locust (`src/server/loadtest/`), 1000 simulated users; we report honestly
  that the free hosting tier does not reach NFR-01 (`docs/project-status.md`).

**Mistakes of the AI that tests or we found, and what we changed:**

| Problem in AI-generated code | How it was found | Fix |
|---|---|---|
| Waiting-list positions used `NOW()` (transaction start), so two students registering at the same time could get the same position | race test `test_race.py` failed | use `clock_timestamp()`, lock the event row (`SELECT … FOR UPDATE`) |
| A database connection opened with `yield` in FastAPI sync endpoints deadlocked the thread pool under load | load test hung | take and return the pooled connection inside the endpoint |
| psycopg pool without `autocommit=True`: `conn.transaction()` became a savepoint, writes were rolled back | server tests | `autocommit=True` on the pool |
| `flutter_launcher_icons` rewrote a build setting in the Xcode project | review of the diff | the line is reverted after every icon change (written in `src/qatys/README.md`) |
| Translations: Russian needs plural forms (1 день / 3 дня / 5 дней), Kazakh does not | test `language_test.dart` checks the forms | ICU plural rules in `app_ru.arb`; the Kazakh texts are to be read by a native speaker before the final |

**Decisions made by people, not by the AI:** the demo platform (iPhone only), the database
host (Neon instead of the expiring free Render database), that the Student Union moderator
confirms communities, what goes into each week's plan, and every commit (the AI never
commits; the owner of the work commits from their own GitHub account).

**Secrets:** the AI was never given a real password or key. The `.env` file, the Firebase
service account and the signing keys stay outside the repository.
