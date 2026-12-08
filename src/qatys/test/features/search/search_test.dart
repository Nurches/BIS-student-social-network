// Final defence: one search over communities and events (GET /search).
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:qatys/core/network/api_client.dart';
import 'package:qatys/core/network/api_exception.dart';
import 'package:qatys/features/community/presentation/explore_screen.dart';
import 'package:qatys/features/event/data/mock_event_repository.dart';
import 'package:qatys/features/search/data/http_search_repository.dart';
import 'package:qatys/features/search/presentation/search_controller.dart';
import 'package:qatys/features/search/presentation/search_screen.dart';
import 'package:qatys/l10n/l10n.dart';

import '../../helpers/test_app.dart';

const _event = {
  'event_id': 7,
  'community_id': 4,
  'community_name': 'Sports Club',
  'title': 'Futsal cup',
  'description': null,
  'location': 'Sports hall',
  'starts_at': '2026-11-20T17:00:00+05:00',
  'registration_deadline': '2026-11-18T18:00:00+05:00',
  'participant_limit': 40,
  'free_places': 36,
  'my_status': null,
  'waiting_position': null,
};

const _community = {
  'community_id': 4,
  'name': 'Sports Club',
  'description': 'Futsal, volleyball',
  'is_confirmed': true,
  'status': 'confirmed',
  'is_mine': false,
  'subscriber_count': 2,
  'upcoming_events': 1,
  'is_subscribed': false,
};

Future<void> _openSearch(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey('open-search')));
  await tester.pumpAndSettle();
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(
    find.byKey(const ValueKey('global-search-field')),
    text,
  );
  await tester.pump(SearchScreen.debounce);
  await tester.pumpAndSettle();
}

Finder _inCard(String text) => find.descendant(
  of: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'EventCard'),
  matching: find.text(text),
);

void main() {
  group('HTTP', () {
    test('GET /search sends the query and parses both lists', () async {
      final requests = <http.Request>[];
      final repo = HttpSearchRepository(
        ApiClient(
          baseUrl: 'https://api.test/api/v1',
          readToken: () async => 'token',
          httpClient: MockClient((request) async {
            requests.add(request);
            return http.Response(
              jsonEncode({
                'communities': [_community],
                'events': [_event],
              }),
              200,
            );
          }),
        ),
      );

      final results = await repo.search('futsal cup');

      expect(requests.single.url.path, '/api/v1/search');
      expect(requests.single.url.queryParameters, {'q': 'futsal cup'});
      expect(results.communities.single.name, 'Sports Club');
      expect(results.events.single.title, 'Futsal cup');
    });

    test('a broken body is an UnexpectedResponseException', () async {
      final repo = HttpSearchRepository(
        ApiClient(
          baseUrl: 'https://api.test/api/v1',
          readToken: () async => 'token',
          httpClient: MockClient(
            (_) async =>
                http.Response(jsonEncode({'events': <Object?>[]}), 200),
          ),
        ),
      );
      expect(
        repo.search('futsal'),
        throwsA(isA<UnexpectedResponseException>()),
      );
    });
  });

  group('mock server', () {
    final server = MockEventRepository(latency: Duration.zero);

    test('one query finds a community and an event', () async {
      final results = await server.search('HACKATHON');
      // "hackathons" is in IT Club's description.
      expect(results.communities.map((c) => c.name), ['IT Club']);
      expect(
        results.events.map((e) => e.title),
        contains('Autumn Hackathon 2026'),
      );
    });

    test('every word must match, in title, place or community', () async {
      final byPlace = await server.search('room 204');
      expect(byPlace.events.map((e) => e.title), ['Flutter workshop']);
      final both = await server.search('workshop room 204');
      expect(both.events.map((e) => e.title), ['Flutter workshop']);
      expect((await server.search('flutter zzz')).isEmpty, isTrue);
    });

    test('another student\'s pending community is not found', () async {
      final results = await server.search('debate');
      expect(results.communities, isEmpty);
    });
  });

  test('the query is trimmed and cut to the server limit', () {
    expect(normaliseSearchQuery('  career   day '), 'career day');
    expect(normaliseSearchQuery('x' * 100).length, 80);
  });

  group('screen', () {
    testWidgets('search from the feed shows communities and events', (
      tester,
    ) async {
      useTallPhone(tester);
      await TestApp().pump(tester);
      await _openSearch(tester);

      expect(find.text('Find clubs and events'), findsOneWidget);

      await _type(tester, 'career');

      expect(find.text('Communities (1)'), findsWidgets);
      expect(find.byType(CommunityTile), findsOneWidget);
      // Found by the community's name and by the title.
      expect(_inCard('IT Career Day'), findsOneWidget);
      expect(_inCard('CV clinic'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('search-filter-events')));
      await tester.pumpAndSettle();
      expect(find.byType(ChoiceChip), findsNWidgets(3));
      expect(find.byType(CommunityTile), findsNothing);
      expect(find.text('Communities (1)'), findsOneWidget); // only the chip
      expect(_inCard('IT Career Day'), findsOneWidget);
    });

    testWidgets('nothing found, then clear', (tester) async {
      await TestApp().pump(tester);
      await _openSearch(tester);

      await _type(tester, 'qwertyuiop');
      expect(find.text('Nothing found'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle();
      expect(find.text('Find clubs and events'), findsOneWidget);
    });

    testWidgets('one letter is not sent', (tester) async {
      await TestApp().pump(tester);
      await _openSearch(tester);

      await _type(tester, 'c');
      expect(find.text('Find clubs and events'), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);
    });

    testWidgets('Explore opens the same search', (tester) async {
      await TestApp().pump(tester);
      await openTab(tester, 'Explore');
      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      expect(find.byType(SearchScreen), findsOneWidget);
    });

    for (final (code, prompt) in [
      ('ru', 'Найдите клубы и события'),
      ('kk', 'Клубтар мен іс-шараларды табыңыз'),
    ]) {
      testWidgets('in $code on a 320 dp phone', (tester) async {
        useSmallPhone(tester);
        final app = TestApp();
        app.store.values[languageKey] = code;
        await app.pump(tester);
        await tester.tap(find.byKey(const ValueKey('open-search')));
        await tester.pumpAndSettle();
        expect(find.text(prompt), findsOneWidget);

        await _type(tester, 'career');
        final t = lookupAppLocalizations(Locale(code));
        expect(find.text('${t.searchCommunities} (1)'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
