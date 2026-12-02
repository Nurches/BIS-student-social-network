# Seed — demo data

The demo data is created by [`src/server/seed.py`](../src/server/seed.py). The script is
code, not a fixed dump, because the dates are **relative to today** (an event "in 3 days"
stays in 3 days), so the demo never goes stale. Run it from the repository root:

```bash
seed/run_seed.sh            # local database (see README.md, "How to run")
seed/run_seed.sh --live     # the deployed database: also asks for the database name
```

It **deletes every table** and creates them again (schema v5, `src/server/app/schema.sql`),
then adds the data below. Before the defence: [`docs/demo-runbook.md`](../docs/demo-runbook.md).

## Demo accounts

Every account uses the demo password from `SEED_PASSWORD` (default `qatys2026`; demo only,
it protects no real data).

| Account | Role |
|---|---|
| `union@kbtu.kz` | Student Union moderator; owner of IT Club, Career Center, Sports Club, Volunteer Hub (use it in `/admin`) |
| `nurassyl@`, `laila@`, `madina@`, `akbota@`, `gulnazym@kbtu.kz` | team demo students; follow IT Club and Career Center |
| `aru@`, `dias@`, `alikhan@`, `zhanel@kbtu.kz` | extra students for tests (waiting list, lockout) |

## Communities

| Community | Status | Owner |
|---|---|---|
| IT Club | confirmed | union@ |
| Career Center | confirmed | union@ |
| Debate Society | **pending** request of akbota@ (Week 12 demo: approve it in `/admin`) | akbota@ |
| Sports Club | confirmed | union@ |
| Volunteer Hub | confirmed | union@ |

## Events (10)

Autumn Hackathon 2026, IT Job Fair, Flutter workshop (1 free place — the race demo),
CV clinic (full — the waiting-list demo), Git workshop for first-years, Futsal cup,
Campus clean-up day, Debate tournament, and two events that already took place
(Python meetup, LinkedIn profile workshop) with check-ins and ratings, so
`/admin → Analytics` has numbers. Three open events have a generated poster.
