# SWOT analysis — Qatys

| | Helpful | Harmful |
|---|---|---|
| **Internal** | **Strengths** | **Weaknesses** |
| | • One feed + a push at the moment of publication (FR-01) | • Shown on iPhone only; the Android build is configured but never tested |
| | • Fair registration: row lock on the last place, automatic waiting list and promotion push (FR-03, tested by `test_race.py`) | • Free hosting (Render + Neon): slow first request after sleep; about 20 req/s, so NFR-01 at 1000 users is met only on a paid plan |
| | • Organiser tools in one admin panel: publish, reschedule, cancel, QR check-in, analytics | • Sign-up does not confirm the email with a code yet (security finding A-01) |
| | • Works offline: saved feed, saved ticket, a queue of taps sent later | • Most code was written by one member with an AI agent (bus factor 1) |
| | • Three languages (English, Russian, Kazakh), search over communities and events; 178 app tests + 265 server tests | • Push uses FCM device tokens of the older API; migration planned after Week 15 |
| **External** | **Opportunities** | **Threats** |
| | • The Student Union adopts it as the official channel for club events | • Network effect: students and clubs stay in Telegram chats |
| | • Sign-in with the university account (SSO) and a link from the KBTU portal | • The university buys or builds its own platform |
| | • Other universities in Kazakhstan with the same problem | • Law of the Republic of Kazakhstan on personal data: student data may need to be stored on servers in Kazakhstan (today: Frankfurt) |
| | • Attendance data helps clubs plan rooms and budgets | • Free tiers of Render, Neon or Firebase change their limits; Apple / Google change push rules |

## What we do with it (strategies)

| | Opportunities | Threats |
|---|---|---|
| **Strengths** | **S + O:** offer the Student Union Qatys as the official channel for club events: the feed, pushes and fair registration are what chats cannot do | **S + T:** beat the network effect with what chats lack: each club keeps its Telegram post but links to the Qatys event, where registration, the waiting list and the QR ticket live |
| **Weaknesses** | **W + O:** fix the gaps a pilot needs: email confirmation code (A-01), a tested Android build, a second member who can deploy and reseed (bus factor) | **W + T:** move to paid hosting before more than about 60 students use it at once, and check where personal data must be stored before a university-wide launch |

The biggest risk is the **network effect** (students stay in Telegram). It is handled by not
competing with Telegram for attention: Telegram announces, Qatys registers. A link in the
club's post opens the event; the limit, the waiting list and the check-in work only in Qatys.

## Decision

**Go, as a pilot.** Launch in the Spring 2027 semester with the Student Union and two
communities (IT Club and Career Center), on the free hosting, for at most about 60 students
at once (what the free tier holds, [`project-status.md`](project-status.md)).

Grow to the whole university only when three conditions are met:

1. sign-up confirms the email with a code (A-01 closed);
2. the server runs on a paid instance that passes the load test at 1000 users;
3. the Student Union confirms where student data may be stored.

Why not stop: the strengths answer the exact problem (missed deadlines, overbooked events,
counting by hand) and no competitor covers it for KBTU ([`competitor_analysis.md`](competitor_analysis.md),
9 of 9 criteria). Why not a full launch now: two weaknesses (hosting limit, no email code) would
hurt at the scale of the whole university.
