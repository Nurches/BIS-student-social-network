# SWOT analysis — Qatys

| | Helpful | Harmful |
|---|---|---|
| **Internal** | **Strengths** | **Weaknesses** |
| | • One feed + a push at the moment of publication (FR-01) | • Shown on iPhone only; the Android build is configured but never tested |
| | • Fair registration: row lock on the last place, automatic waiting list and promotion push (FR-03, tested by `test_race.py`) | • Free hosting (Render + Neon): slow first request after sleep; about 20 req/s, so NFR-01 at 1000 users is met only on a paid plan |
| | • Organiser tools in one admin panel: publish, reschedule, cancel, QR check-in, analytics | • Sign-up does not confirm the email with a code yet (security finding A-01) |
| | • Works offline: saved feed, saved ticket, a queue of taps sent later | • Most code was written by one member with an AI agent (bus factor 1) |
| | • Three languages (English, Russian, Kazakh); 146 app tests + 249 server tests | • Push uses FCM device tokens of the older API; migration planned after Week 15 |
| **External** | **Opportunities** | **Threats** |
| | • The Student Union adopts it as the official channel for club events | • Network effect: students and clubs stay in Telegram chats |
| | • Sign-in with the university account (SSO) and a link from the KBTU portal | • The university buys or builds its own platform |
| | • Other universities in Kazakhstan with the same problem | • Law of the Republic of Kazakhstan on personal data: student data may need to be stored on servers in Kazakhstan (today: Frankfurt) |
| | • Attendance data helps clubs plan rooms and budgets | • Free tiers of Render, Neon or Firebase change their limits; Apple / Google change push rules |
