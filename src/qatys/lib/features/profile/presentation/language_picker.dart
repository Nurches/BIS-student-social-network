import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';

/// The name of the language on screen, e.g. `Қазақша`.
String languageName(BuildContext context) {
  final code = Localizations.localeOf(context).languageCode;
  return appLanguages
      .firstWhere(
        (language) => language.$1 == code,
        orElse: () => appLanguages.first,
      )
      .$2;
}

/// End-term "multi-language": English, Russian or Kazakh, or the phone's
/// language. The choice is kept on the phone and applied at once.
Future<void> showLanguagePicker(BuildContext context, WidgetRef ref) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => const _LanguageSheet(),
    );

class _LanguageSheet extends ConsumerWidget {
  const _LanguageSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(localeProvider)?.languageCode;
    final controller = ref.read(localeProvider.notifier);
    final t = context.l10n;

    Widget option(String? code, String label) => ListTile(
      key: ValueKey('language-${code ?? 'system'}'),
      title: Text(label),
      trailing: selected == code
          ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
          : null,
      selected: selected == code,
      onTap: () async {
        Navigator.of(context).pop();
        await controller.select(code);
      },
    );

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(
              t.language,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          for (final (code, name) in appLanguages) option(code, name),
          option(null, t.languageSystem),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// A small "🌐 English" button for the login screen: the language can be
/// changed before signing in.
class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => TextButton.icon(
    key: const ValueKey('language-button'),
    onPressed: () => showLanguagePicker(context, ref),
    icon: const Icon(Icons.translate, size: 18),
    label: Text(languageName(context)),
  );
}
