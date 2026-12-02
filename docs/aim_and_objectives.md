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

Give every KBTU student one mobile feed of the events of the communities they follow, with a
push notification at the moment of publication and a fair registration with a waiting list,
so that no student misses a deadline or a free place.

## Objectives

Each objective can be checked; the last column says how it was checked.

| # | Objective | Measure | How it is checked |
|---|---|---|---|
| O1 | Notify every follower when a community publishes an event (FR-01) | push on the phone; the tap opens the event | TC-01 on a real iPhone (12 Nov run, Pass); `src/qatys/test/features/push/push_test.dart` |
| O2 | Never publish an event whose registration deadline has passed (FR-02) | `422 deadline_in_the_past`, form data kept | TC-02; `src/server/tests/test_publish.py` |
| O3 | Never overbook an event: registration over the limit goes to the waiting list, and a freed place goes to the first in the queue (FR-03) | 0 extra registrations when 2 (and 8) students tap the last place at the same moment | `src/server/tests/test_race.py`; TC-03, TC-04 |
| O4 | Load the feed fast (NFR-01) | 95 % of feed requests < 2 s at 1000 concurrent users | Locust load test, `src/server/loadtest/` (laptop: p95 = 30 ms; free Render tier: limit about 20 req/s, see [`project-status.md`](project-status.md)) |
| O5 | Protect accounts (NFR-02, BR-01) | only `@kbtu.kz` emails; bcrypt cost 12; lock for 15 min after 5 wrong passwords | `src/server/tests/test_auth.py`; TC-06; `docs/team/akbota/run_checks.sh` |
| O6 | Serve students in their language | whole app in English, Russian and Kazakh, switched in Profile | `src/qatys/test/features/profile/language_test.dart` |
