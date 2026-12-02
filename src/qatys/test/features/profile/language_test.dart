// End-term "multi-language": English, Russian and Kazakh, switched in
// Profile → Language (and on the login screen), kept on the phone.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qatys/core/format/date_format.dart';
import 'package:qatys/l10n/l10n.dart';

import '../../helpers/test_app.dart';

Finder tab(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

Future<void> pickLanguage(WidgetTester tester, String code) async {
  await tester.tap(find.byKey(ValueKey('language-$code')));
  await tester.pumpAndSettle();
}

void main() {
  // Other tests expect English from code without a BuildContext.
  tearDown(() => currentL10n = lookupAppLocalizations(const Locale('en')));

  testWidgets('Profile → Language switches the app to Russian and Kazakh', (
    tester,
  ) async {
    useTallPhone(tester);
    final app = TestApp();
    await app.pump(tester);
    expect(tab('Feed'), findsOneWidget);

    await openTab(tester, 'Profile');
    await tester.tap(find.byKey(const ValueKey('language-tile')));
    await tester.pumpAndSettle();
    await pickLanguage(tester, 'ru');

    for (final label in ['Лента', 'Обзор', 'Мои события', 'Профиль']) {
      expect(tab(label), findsOneWidget);
    }
    expect(find.text('Язык'), findsOneWidget);
    expect(app.store.values[languageKey], 'ru');

    await tester.tap(find.byKey(const ValueKey('language-tile')));
    await tester.pumpAndSettle();
    await pickLanguage(tester, 'kk');
    expect(tab('Таспа'), findsOneWidget);
    expect(find.text('Қазақша'), findsOneWidget);

    // Back to the phone's language (English in tests).
    await tester.tap(find.byKey(const ValueKey('language-tile')));
    await tester.pumpAndSettle();
    await pickLanguage(tester, 'system');
    expect(tab('Feed'), findsOneWidget);
    expect(app.store.values.containsKey(languageKey), isFalse);
  });

  testWidgets('the chosen language is restored on launch and kept on logout', (
    tester,
  ) async {
    useTallPhone(tester);
    final app = TestApp();
    app.store.values[languageKey] = 'kk';
    await app.pump(tester);
    expect(tab('Профиль'), findsOneWidget);

    await openTab(tester, 'Профиль');
    await tester.tap(find.byTooltip('Шығу'));
    await tester.pumpAndSettle();

    // The login screen, still in Kazakh: the language is the phone's.
    expect(find.text('Кіру'), findsOneWidget);
    expect(app.store.values[languageKey], 'kk');
  });

  testWidgets('the language can be changed on the login screen', (
    tester,
  ) async {
    useTallPhone(tester);
    await TestApp(signedIn: false).pump(tester);
    expect(find.text('Sign in'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('language-button')));
    await tester.pumpAndSettle();
    await pickLanguage(tester, 'ru');
    expect(find.text('Войти'), findsOneWidget);
    expect(find.text('Русский'), findsOneWidget);
  });

  test('dates and plurals follow the language', () {
    final date = DateTime(2026, 12, 4, 16);
    final now = DateTime(2026, 12, 1, 16);

    currentL10n = lookupAppLocalizations(const Locale('en'));
    expect(formatDateTime(date), 'Fri 4 Dec, 16:00');
    expect(timeLeft(date, now), 'in 3 days');

    currentL10n = lookupAppLocalizations(const Locale('ru'));
    expect(formatDateTime(date), 'Пт 4 дек, 16:00');
    expect(timeLeft(date, now), 'через 3 дня');
    expect(currentL10n.leftDays(5), 'через 5 дней');
    expect(currentL10n.leftDays(21), 'через 21 день');

    currentL10n = lookupAppLocalizations(const Locale('kk'));
    expect(formatDateTime(date), 'Жм 4 жел, 16:00');
    expect(timeLeft(date, now), '3 күннен кейін');
  });
}
