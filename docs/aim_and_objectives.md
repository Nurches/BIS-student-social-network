# Aim and objectives — Qatys

## Problem and users

**Who:** first-year bachelor students of KBTU (and every student who follows clubs and offices),
plus the organisers: student clubs, the Career Center and the Student Union.

**Problem:** KBTU has no fixed academic groups, so each student sits in a different set of
chats every semester. Event announcements (clubs, olympiads, career days) are spread over
WhatsApp, Telegram, Instagram and paper noticeboards. A student often sees an announcement
after the registration deadline, or registers when no places are left. Organisers count
participants by hand in Google Forms and chats. Details: [`requirements.md`](requirements.md).

## Aim

By the final defence (Week 15, December 2026), give KBTU students one mobile app in English,
Russian and Kazakh where **every** follower of a community gets a push about its new event,
and registration admits **0 students over the limit**, passing every freed place to the
waiting list automatically.

What makes it measurable: a deadline (Week 15), a coverage figure (every follower, three
languages) and a hard number (0 overbookings), each checked by the tests named below.

## Objectives

Five steps that lead to the aim. Each one can be checked; the last column says whether it is met.

| # | Objective | Measure | How it is checked | Result |
|---|---|---|---|---|
| O1 | Build the student app: follow communities, one personal feed, search over communities and events, whole interface in English, Russian and Kazakh | a student finds a club, follows it and sees its events in the feed; 3 languages switched in Profile | `src/qatys/test/features/profile/language_test.dart`; `src/qatys/test/features/search/search_test.dart`; `src/server/tests/test_search.py` | Met |
| O2 | Notify every follower when a community publishes an event (FR-01) | a push on the phone of each follower; the tap opens the event | TC-01 on a real iPhone (12 Nov run, Pass); `src/qatys/test/features/push/push_test.dart` | Met |
| O3 | Make registration fair (FR-02, FR-03): no event published or joined after its deadline, no student over the limit, the first in the queue gets a freed place | 0 extra registrations when 2 (and 8) students tap the last place at the same moment; `422 deadline_in_the_past` | `src/server/tests/test_race.py`; `src/server/tests/test_publish.py`; TC-02…TC-04 | Met |
| O4 | Give organisers an admin panel with roles: publish, edit, reschedule and cancel events, QR check-in, attendance; only a community owner or a Student Union moderator gets in | a plain student gets `403 not_an_admin`; moderator-only pages give `403 moderator_only` to an owner | `src/server/tests/test_admin_panel.py` (`test_plain_student_is_not_an_admin`); `src/server/tests/test_week13.py` (`test_check_in_only_by_the_owner_or_a_moderator`); `src/qatys/test/features/admin/admin_panel_test.dart` | Met |
| O5 | Keep accounts safe and the feed fast (NFR-01, NFR-02, BR-01) | only `@kbtu.kz` emails; bcrypt cost 12; 15-minute lock after 5 wrong passwords; 95 % of feed loads under 2 s at 1000 users | `src/server/tests/test_auth.py`; TC-06; `docs/team/akbota/run_checks.sh`; Locust, `src/server/loadtest/` | Security met. Speed: met by the code (laptop, 1000 users, p95 30 ms); on the free Render tier only up to about 60 users (p95 1.1 s), see [`project-status.md`](project-status.md) |
