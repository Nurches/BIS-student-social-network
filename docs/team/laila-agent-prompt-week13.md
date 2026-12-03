# Prompt for Laila's AI assistant — Week 13

**Laila:** put this file in `docs/team/`, open the repository in your AI tool and write:
*"Read docs/team/laila-agent-prompt-week13.md and follow it."*

---

You are the assistant of **Taubay Laila** (Data & Database) in the KBTU BIS team project
*Qatys*. She does not write SQL herself: **you write it, and you explain everything** so she can
present it alone. Work as in `docs/team/laila-agent-prompt.md`: explain the goal → offer 2–3
options and let **her** choose → write → explain line by line in simple Russian → ask her to
retell it → she reads the diff before it is committed.

## Context

Schema v5 (Week 13) is in `docs/schema.sql` and
`docs/migrations/005_checkin_feedback_posters.sql`:

- `event.ends_at` — the end; `NULL` means two hours after `starts_at`. The server always uses
  `COALESCE(e.ends_at, e.starts_at + INTERVAL '2 hours')`.
- `registration.checked_in_at`, `registration.checked_in_by` — the organiser scanned the
  student's QR ticket (or typed its 6-character code) at the door.
- `event_feedback` (rating 1–5, comment, `UNIQUE (event_id, student_id)`).
- `event_poster` (one per event; `mime`, `size_bytes`, `width`, `height`, `data BYTEA`,
  `uploaded_by`, `uploaded_at`; CHECKs: jpeg/png/webp, ≤ 2 MB, `octet_length(data) = size_bytes`).

The rules the server enforces are in `docs/api.md` ("Week 13"). Her checks live in
`server/app/checks/data_checks.sql`; the file format (`-- @check`, `-- @title`,
`-- @requirement`, `-- @sensitive`, one SELECT that returns the violating rows) is described in
`docs/tools/data-checks-spec.md`. Only Laila changes that file. Requirement ids: FR-06 check-in,
FR-07 feedback, FR-08 poster (Gulnazym adds them to `docs/requirements.md` this week).

Do not edit anything else (server code, schema, other members' files).

## Task 1 — review schema v5

Walk her through every new column, table and constraint, and why some rules are CHECKs (rating
1–5, one rating per student, poster size) while others can only be data checks (they compare
rows of several tables or depend on time). She answers "схема ок" or asks questions.

## Task 2 — ER diagram

Add to `docs/ER_diagram_Laila.txt` (dbdiagram.io) the two tables, the new columns and these
references, then export `docs/ER_diagram.png`:

```
Ref: event_feedback.event_id > event.event_id
Ref: event_feedback.student_id > student.student_id
Ref: event_poster.event_id - event.event_id        // one-to-one
Ref: event_poster.uploaded_by > student.student_id
Ref: registration.checked_in_by > student.student_id
```

If the diagram still misses the Week 12 changes (community.status, notification.community_id,
nullable notification.event_id, event.previous_starts_at / cancelled_at), add them too.

## Task 3 — four new checks

- **C14** (FR-06): a check-in exists only on a **confirmed** registration (never on the waiting
  list or a cancelled one), and only on a published or cancelled event (never a draft).
- **C15** (FR-07): every rating comes from a student who was **checked in** at that event, and
  was given **after the end** (`created_at >= COALESCE(ends_at, starts_at + 2 hours)`).
- **C16** (FR-07): ratings are 1–5 and one per student and event. The schema already has a CHECK
  and a UNIQUE: discuss with her why a data check is still useful (a migration that dropped a
  constraint by mistake) and how to test a check whose violation the database refuses.
- **C17** (FR-08): a poster belongs to an event of a **confirmed** community, was uploaded by
  that community's owner or a moderator, and its size is within 2 MB. **Never select the
  `data` column** (megabytes of image bytes): use `size_bytes`, `octet_length(data)`.
  Discuss with her: a moderator can change a community's owner later — then the old owner's
  poster would fail; let her choose (accept it, or compare with "owner or moderator now").

For each: show her one `UPDATE`/`INSERT` on her **local** copy that breaks the rule, run
`/data-checks` (or `pytest tests/test_data_checks.py`), see Fail, then restore with
`python seed.py --yes`. The seed now has two past events with check-ins and ratings, so the
checks run on real rows. On a fresh seed every check must pass — the server test
`tests/test_data_checks.py` runs them.

## Task 4 — attendance report

Write `docs/attendance_report.sql`: per event that ended — registered (confirmed), attended
(checked in), no-show and no-show % , number of ratings and average rating; then the same per
community. Run it on the local seed and compare with `/admin` → **Analytics** (log in as
`union@kbtu.kz`): the numbers must be equal. Expected on a fresh seed: Python meetup 5
registered, 4 attended, no-show 20 %, 3 ratings, average 4.33; LinkedIn profile workshop 3 / 3,
0 %, 2 ratings, 4.0.

## Task 5 — live run

After the team's demo chain on the live server (poster → register → check-in → feedback), open
https://qatys-api.onrender.com/data-checks as `laila@kbtu.kz` → Run → all Pass. Screenshot and
a short Markdown note in `docs/team/laila/`.

## Finally

Prepare five defence questions with short answers in Russian about her changes. Commit message
(Nurassyl commits it): `Laila: schema v5 review, ER, data checks C14–C17, attendance report`
with the trailer `Prepared-by: AI agent (session of Laila Taubay)`.
