import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/storage/local_store.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

/// End-term "multi-language": the app speaks English, Russian and Kazakh.
/// The strings live in lib/l10n/app_{en,ru,kk}.arb; `flutter gen-l10n`
/// turns them into [AppLocalizations].

/// The languages offered in Profile → Language, each in its own name.
const appLanguages = [('en', 'English'), ('ru', 'Русский'), ('kk', 'Қазақша')];

/// LocalStore key of the chosen language. A device setting, not account
/// data: it survives a logout (see SessionController.logout).
const languageKey = 'app_language';

AppLocalizations _current = lookupAppLocalizations(const Locale('en'));

/// The strings of the language on screen, for code without a BuildContext
/// (controllers, date formatting). Kept up to date by the app root.
AppLocalizations get currentL10n => _current;

set currentL10n(AppLocalizations value) => _current = value;

extension L10nContext on BuildContext {
  /// The strings of this screen. Falls back to [currentL10n] (English until
  /// the app root sets it) for widgets tested without the app's delegates.
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? currentL10n;
}

/// The language picked in Profile, or null to follow the phone (English when
/// the phone's language is none of the three).
final localeProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() {
    _restore();
    return null;
  }

  Future<void> _restore() async {
    final code = await ref.read(localStoreProvider).read(languageKey);
    if (code != null && ref.mounted && _isSupported(code)) {
      state = Locale(code);
    }
  }

  /// [code] is `en`, `ru`, `kk`, or null for the phone's language.
  Future<void> select(String? code) async {
    final store = ref.read(localStoreProvider);
    if (code == null || !_isSupported(code)) {
      state = null;
      await store.remove(languageKey);
    } else {
      state = Locale(code);
      await store.write(languageKey, code);
    }
  }

  static bool _isSupported(String code) =>
      appLanguages.any((language) => language.$1 == code);
}
