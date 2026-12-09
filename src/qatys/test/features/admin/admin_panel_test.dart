// The admin panel in the app: the HTTP contract of /admin/*, the rules of
// the mock server, and the organiser's path Profile → Admin panel → scanner.
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:qatys/app.dart';
import 'package:qatys/core/network/api_client.dart';
import 'package:qatys/features/admin/data/http_admin_repository.dart';
import 'package:qatys/features/admin/data/mock_admin_repository.dart';
import 'package:qatys/features/admin/domain/admin_models.dart';
import 'package:qatys/features/admin/presentation/admin_event_screen.dart';
import 'package:qatys/features/admin/presentation/admin_providers.dart';
import 'package:qatys/features/admin/presentation/check_in_screen.dart';
import 'package:qatys/features/auth/domain/session.dart';
import 'package:qatys/features/auth/domain/student.dart';

import '../../helpers/fakes.dart';
import '../../helpers/test_app.dart';

const _baseUrl = 'https://qatys-api.test/api/v1';

Map<String, Object?> _event({
  int id = 7,
  String state = 'open',
  String startsAt = '2026-12-20T18:00:00+05:00',
  String endsAt = '2026-12-20T20:00:00+05:00',
  int limit = 40,
}) => {
  'event_id': id,
  'community_id': 1,
  'community_name': 'IT Club',
  'title': 'Hackathon',
  'description': null,
  'location': 'Block C',
  'starts_at': startsAt,
  'registration_deadline': '2026-12-18T18:00:00+05:00',
  'participant_limit': limit,
  'status': 'published',
  'state': state,
  'previous_starts_at': null,
  'cancelled_at': null,
  'ends_at': endsAt,
  'poster_url': null,
  'attended_count': 0,
  'feedback_count': 0,
  'average_rating': null,
  'confirmed_count': 3,
  'waiting_count': 0,
  'notified_count': 5,
  'sent_count': 4,
  'created_at': '2026-12-01T10:00:00+05:00',
};

HttpAdminRepository _answering(
  List<http.Request> requests,
  int status,
  Object? body,
) => HttpAdminRepository(
  ApiClient(
    baseUrl: _baseUrl,
    readToken: () async => 'jwt',
    httpClient: MockClient((request) async {
      requests.add(request);
      return http.Response(
        body == null ? '' : jsonEncode(body),
        status,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    }),
  ),
);

void main() {
  group('HTTP contract', () {
    test('/admin/me parses the role and the owned communities', () async {
      final requests = <http.Request>[];
      final me = await _answering(requests, 200, {
        'student_id': 10,
        'email': 'union@kbtu.kz',
        'full_name': 'Student Union Staff',
        'is_moderator': true,
        'communities': [
          {
            'community_id': 1,
            'name': 'IT Club',
            'is_confirmed': true,
            'status': 'confirmed',
          },
          {
            'community_id': 3,
            'name': 'Debate',
            'is_confirmed': false,
            'status': 'pending',
          },
        ],
      }).me();
      expect(requests.single.url.path, '/api/v1/admin/me');
      expect(requests.single.headers['Authorization'], 'Bearer jwt');
      expect(me.isModerator, isTrue);
      expect(me.publishable.map((c) => c.name), ['IT Club']);
    });

    test('a plain student is refused with not_an_admin', () async {
      final call = _answering([], 403, {'error': 'not_an_admin'}).me();
      await expectLater(
        call,
        throwsA(
          isA<AdminException>()
              .having((e) => e.code, 'code', 'not_an_admin')
              .having((e) => e.statusCode, 'status', 403),
        ),
      );
    });

    test('check-in posts the scanned text and reads the answer', () async {
      final requests = <http.Request>[];
      final result = await _answering(requests, 200, {
        'registration_id': 31,
        'student_id': 2,
        'full_name': 'Nurkasymova Akbota',
        'email': 'akbota@kbtu.kz',
        'checked_in_at': '2026-12-20T17:55:00+05:00',
        'attended_count': 12,
        'confirmed_count': 30,
      }).checkIn(7, 'QATYS-T1.31.abcdef');
      expect(requests.single.method, 'POST');
      expect(requests.single.url.path, '/api/v1/admin/events/7/check-in');
      expect(jsonDecode(requests.single.body), {
        'ticket': 'QATYS-T1.31.abcdef',
      });
      expect(result.fullName, 'Nurkasymova Akbota');
      expect(result.attendedCount, 12);
    });

    test('a used ticket says whose it is and when it was used', () async {
      final call = _answering([], 409, {
        'error': 'already_checked_in',
        'student_name': 'Taubay Laila',
        'checked_in_at': '2026-12-20T17:40:00+05:00',
      }).checkIn(7, 'K7Q2XM');
      await expectLater(
        call,
        throwsA(
          isA<AdminException>()
              .having((e) => e.code, 'code', 'already_checked_in')
              .having((e) => e.studentName, 'name', 'Taubay Laila')
              .having(
                (e) => e.checkedInAt?.toUtc(),
                'at',
                DateTime.utc(2026, 12, 20, 12, 40),
              ),
        ),
      );
    });

    test('an edit sends only the fields that changed', () async {
      final requests = <http.Request>[];
      final repository = _answering(requests, 200, {
        'event': _event(limit: 50),
        'promoted': 2,
        'rescheduled_notified': 0,
      });
      final original = (await _answering([], 200, {
        'items': [_event()],
      }).events()).single;
      final update = await repository.updateEvent(
        original,
        EventDraft(
          title: original.title,
          description: original.description,
          location: original.location,
          startsAt: original.startsAt,
          registrationDeadline: original.registrationDeadline,
          endsAt: original.endsAt,
          participantLimit: 50,
        ),
      );
      expect(requests.single.method, 'PATCH');
      expect(jsonDecode(requests.single.body), {'participant_limit': 50});
      expect(update.promoted, 2);
    });

    test('delete: only an event nobody registered for', () async {
      final requests = <http.Request>[];
      await _answering(requests, 204, null).deleteEvent(7);
      expect(requests.single.method, 'DELETE');
      expect(requests.single.url.path, '/api/v1/admin/events/7');

      await expectLater(
        _answering(requests, 409, {
          'error': 'event_has_registrations',
        }).deleteEvent(7),
        throwsA(
          isA<AdminException>().having(
            (e) => e.code,
            'code',
            'event_has_registrations',
          ),
        ),
      );
    });

    test('publishing sends times in UTC with an offset', () async {
      final requests = <http.Request>[];
      final id =
          await _answering(requests, 201, {
            'event_id': 42,
            'status': 'published',
          }).publishEvent(
            1,
            EventDraft(
              title: 'Meetup',
              description: null,
              location: null,
              startsAt: DateTime.utc(2026, 12, 20, 13),
              registrationDeadline: DateTime.utc(2026, 12, 19, 13),
              endsAt: null,
              participantLimit: 20,
            ),
          );
      final body = jsonDecode(requests.single.body) as Map<String, Object?>;
      expect(requests.single.url.path, '/api/v1/communities/1/events');
      expect(body['starts_at'], '2026-12-20T13:00:00.000Z');
      expect(body['ends_at'], isNull);
      expect(id, 42);
    });

    test('a poster goes as the raw image with its type', () async {
      final requests = <http.Request>[];
      final jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 1, 2, 3]);
      await _answering(requests, 200, {
        'event_id': 7,
        'mime': 'image/jpeg',
        'size_bytes': 7,
        'width': 1,
        'height': 1,
        'uploaded_at': '2026-12-03T10:00:00+05:00',
        'poster_url': '/api/v1/events/7/poster?v=1',
      }).uploadPoster(7, jpeg, mime: posterMime(jpeg)!);
      expect(requests.single.method, 'PUT');
      expect(requests.single.headers['Content-Type'], 'image/jpeg');
      expect(requests.single.bodyBytes, jpeg);
    });
  });

  group('mock server', () {
    late MockAdminRepository mock;
    setUp(
      () => mock = MockAdminRepository(
        currentStudentId: () => MockAdminRepository.moderatorId,
        latency: Duration.zero,
      ),
    );

    test('the door accepts a ticket once', () async {
      final live = (await mock.events()).firstWhere(
        (e) => e.state == AdminEventState.live,
      );
      final first = await mock.checkIn(live.id, 'qts009');
      expect(first.fullName, 'Turarbek Nurassyl');
      expect(first.attendedCount, 2);
      await expectLater(
        mock.checkIn(live.id, 'QTS009'),
        throwsA(
          isA<AdminException>()
              .having((e) => e.code, 'code', 'already_checked_in')
              .having((e) => e.studentName, 'name', 'Turarbek Nurassyl'),
        ),
      );
      await expectLater(
        mock.checkIn(live.id, 'QTS001'),
        throwsA(
          isA<AdminException>().having(
            (e) => e.code,
            'code',
            'ticket_other_event',
          ),
        ),
      );
      await expectLater(
        mock.checkIn(live.id, 'NOPE00'),
        throwsA(
          isA<AdminException>().having((e) => e.code, 'code', 'invalid_ticket'),
        ),
      );
    });

    test('the mock deletes like the server', () async {
      final hackathon = (await mock.events()).firstWhere(
        (e) => e.title == 'Autumn Hackathon 2026',
      );
      await expectLater(
        mock.deleteEvent(hackathon.id),
        throwsA(
          isA<AdminException>().having(
            (e) => e.code,
            'code',
            'event_has_registrations',
          ),
        ),
      );
      final now = DateTime.now();
      final id = await mock.publishEvent(
        1,
        EventDraft(
          title: 'Typo',
          description: null,
          location: null,
          startsAt: now.add(const Duration(days: 3)),
          registrationDeadline: now.add(const Duration(days: 2)),
          endsAt: null,
          participantLimit: 5,
        ),
      );
      await mock.deleteEvent(id);
      expect((await mock.events()).map((e) => e.id), isNot(contains(id)));
      await expectLater(
        mock.deleteEvent(id),
        throwsA(
          isA<AdminException>().having(
            (e) => e.code,
            'code',
            'event_not_found',
          ),
        ),
      );
    });

    test('a plain student is not an admin', () async {
      final student = MockAdminRepository(
        currentStudentId: () => 1,
        latency: Duration.zero,
      );
      await expectLater(
        student.me(),
        throwsA(
          isA<AdminException>().having((e) => e.code, 'code', 'not_an_admin'),
        ),
      );
    });

    test('the moderator approves a request and cannot drop own role', () async {
      final pending = (await mock.communities()).firstWhere(
        (c) => c.name == 'Debate Society',
      );
      final approved = await mock.approveCommunity(pending.id);
      expect(approved.isConfirmed, isTrue);
      await expectLater(
        mock.setModerator(MockAdminRepository.moderatorId, isModerator: false),
        throwsA(
          isA<AdminException>().having(
            (e) => e.code,
            'code',
            'cannot_change_own_role',
          ),
        ),
      );
    });
  });

  group('in the app', () {
    Future<TestApp> pumpAs(
      WidgetTester tester, {
      required int studentId,
      required String email,
      required String name,
      bool small = false,
      String? language,
      MockAdminRepository? admin,
    }) async {
      small ? useSmallPhone(tester) : useTallPhone(tester);
      final app = TestApp();
      if (language != null) await app.store.write('app_language', language);
      app.sessions.session = Session(
        token: jwtExpiringAt(DateTime.now().add(const Duration(hours: 12))),
        student: Student(id: studentId, email: email, fullName: name),
      );
      admin ??= MockAdminRepository(
        currentStudentId: () => studentId,
        latency: Duration.zero,
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...app.overrides,
            adminRepositoryProvider.overrideWithValue(admin),
            // No camera in tests: each button "shows" one QR code.
            scannerViewProvider.overrideWithValue(
              (context, onCode) => Column(
                children: [
                  for (final code in ['QTS009', 'QTS010'])
                    TextButton(
                      key: ValueKey('fake-qr-$code'),
                      onPressed: () => onCode(code),
                      child: Text(code),
                    ),
                ],
              ),
            ),
          ],
          child: const QatysApp(),
        ),
      );
      await tester.pumpAndSettle();
      return app;
    }

    testWidgets('a plain student has no admin panel in Profile', (
      tester,
    ) async {
      await pumpAs(
        tester,
        studentId: 1,
        email: 'nurassyl@kbtu.kz',
        name: 'Turarbek Nurassyl',
      );
      await openTab(tester, 'Profile');
      expect(find.byKey(const ValueKey('admin-panel-tile')), findsNothing);
    });

    testWidgets('the organiser scans tickets at the door from the phone', (
      tester,
    ) async {
      await pumpAs(
        tester,
        studentId: MockAdminRepository.moderatorId,
        email: 'union@kbtu.kz',
        name: 'Student Union Staff',
      );
      await openTab(tester, 'Profile');
      await tester.tap(find.byKey(const ValueKey('admin-panel-tile')));
      await tester.pumpAndSettle();

      expect(find.text('Admin panel'), findsOneWidget);
      // The moderator-only tab.
      expect(find.widgetWithText(Tab, 'Students'), findsOneWidget);
      expect(find.byKey(const ValueKey('admin-pending-banner')), findsOne);

      // One event is live: the scanner opens straight on it.
      await tester.tap(find.byKey(const ValueKey('admin-overview-scan')));
      await tester.pumpAndSettle();
      expect(find.text('Check-in at the door'), findsOneWidget);
      expect(find.text('Futsal cup'), findsOneWidget);
      expect(find.text('1 of 5 came'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('fake-qr-QTS009')));
      await tester.pumpAndSettle();
      expect(find.text('Turarbek Nurassyl'), findsOneWidget);
      expect(find.text('2 of 5 came'), findsOneWidget);

      // Akbota's ticket was used before the doors opened in the seed.
      await tester.tap(find.byKey(const ValueKey('fake-qr-QTS010')));
      await tester.pumpAndSettle();
      expect(find.text('Ticket already used'), findsOneWidget);
      expect(find.textContaining('Nurkasymova Akbota'), findsOneWidget);

      // A phone without a camera: the 6-character code.
      await tester.enterText(
        find.byKey(const ValueKey('check-in-code')),
        'QTS001',
      );
      await tester.tap(find.byKey(const ValueKey('check-in-submit')));
      await tester.pumpAndSettle();
      expect(find.text('Ticket for another event'), findsOneWidget);
    });

    testWidgets('the moderator approves a community request', (tester) async {
      await pumpAs(
        tester,
        studentId: MockAdminRepository.moderatorId,
        email: 'union@kbtu.kz',
        name: 'Student Union Staff',
      );
      await openTab(tester, 'Profile');
      await tester.tap(find.byKey(const ValueKey('admin-panel-tile')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('admin-pending-banner')));
      await tester.pumpAndSettle();

      expect(find.text('Debate Society'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('approve-3')));
      await tester.pumpAndSettle();
      expect(find.text('Approved. The owner gets a push.'), findsOneWidget);
      expect(find.text('Requests'), findsNothing);
    });

    testWidgets('an edit of the limit is saved from the phone', (tester) async {
      await pumpAs(
        tester,
        studentId: MockAdminRepository.moderatorId,
        email: 'union@kbtu.kz',
        name: 'Student Union Staff',
      );
      await openTab(tester, 'Profile');
      await tester.tap(find.byKey(const ValueKey('admin-panel-tile')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Events'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Autumn Hackathon 2026'));
      await tester.pumpAndSettle();
      expect(find.text('3 / 30'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('admin-edit')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('event-form-limit')),
        '45',
      );
      await tester.tap(find.byKey(const ValueKey('event-form-save')));
      await tester.pumpAndSettle();

      expect(find.text('Saved.'), findsOneWidget);
      expect(find.text('3 / 45'), findsOneWidget);
    });

    testWidgets('an event with registrations is not deleted', (tester) async {
      await pumpAs(
        tester,
        studentId: MockAdminRepository.moderatorId,
        email: 'union@kbtu.kz',
        name: 'Student Union Staff',
      );
      await openTab(tester, 'Profile');
      await tester.tap(find.byKey(const ValueKey('admin-panel-tile')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Events'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Autumn Hackathon 2026'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.byKey(const ValueKey('admin-delete-event')),
      );
      await tester.tap(find.byKey(const ValueKey('admin-delete-event')));
      await tester.pumpAndSettle();
      expect(find.text('Delete this event?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Delete event'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Students registered for this event. '
          'Cancel it instead: they will get a push.',
        ),
        findsOneWidget,
      );
      expect(find.byType(AdminEventScreen), findsOneWidget);
    });

    testWidgets('an event nobody registered for is deleted from the phone', (
      tester,
    ) async {
      final admin = MockAdminRepository(
        currentStudentId: () => MockAdminRepository.moderatorId,
        latency: Duration.zero,
      );
      final now = DateTime.now();
      // Real time: the mock's delay is a timer the fake test clock would hold.
      await tester.runAsync(
        () => admin.publishEvent(
          1,
          EventDraft(
            title: 'Meetup with a typo',
            description: null,
            location: null,
            startsAt: now.add(const Duration(days: 3)),
            registrationDeadline: now.add(const Duration(days: 2)),
            endsAt: null,
            participantLimit: 10,
          ),
        ),
      );
      await pumpAs(
        tester,
        studentId: MockAdminRepository.moderatorId,
        email: 'union@kbtu.kz',
        name: 'Student Union Staff',
        admin: admin,
      );
      await openTab(tester, 'Profile');
      await tester.tap(find.byKey(const ValueKey('admin-panel-tile')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Events'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Meetup with a typo'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.byKey(const ValueKey('admin-delete-event')),
      );
      await tester.tap(find.byKey(const ValueKey('admin-delete-event')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete event'));
      await tester.pumpAndSettle();

      expect(find.byType(AdminEventScreen), findsNothing);
      expect(find.text('Event deleted.'), findsOneWidget);
      expect(find.text('Meetup with a typo'), findsNothing);
      expect(find.text('Autumn Hackathon 2026'), findsOneWidget);
    });

    for (final (lang, profile, tabs, used) in [
      (
        'ru',
        'Профиль',
        ['События', 'Сообщества', 'Студенты', 'Аналитика'],
        'Билет уже использован',
      ),
      (
        'kk',
        'Профиль',
        ['Іс-шаралар', 'Қауымдастықтар', 'Студенттер', 'Талдау'],
        'Билет қолданылған',
      ),
    ]) {
      testWidgets('every admin screen fits a 320 dp phone ($lang)', (
        tester,
      ) async {
        await pumpAs(
          tester,
          studentId: MockAdminRepository.moderatorId,
          email: 'union@kbtu.kz',
          name: 'Student Union Staff',
          small: true,
          language: lang,
        );
        await openTab(tester, profile);
        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('admin-panel-tile')),
          100,
        );
        await tester.tap(find.byKey(const ValueKey('admin-panel-tile')));
        await tester.pumpAndSettle();
        for (final tab in tabs) {
          await tester.tap(find.widgetWithText(Tab, tab));
          await tester.pumpAndSettle();
        }
        await tester.tap(find.widgetWithText(Tab, tabs.first));
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text('Futsal cup'),
          200,
          scrollable: find
              .byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              )
              .last,
        );
        // Above the "New event" button that floats over the list bottom.
        await tester.drag(find.text('Futsal cup'), const Offset(0, -150));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Futsal cup'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('admin-scan')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('fake-qr-QTS010')));
        await tester.pumpAndSettle();
        expect(find.text(used), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
