import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_config.dart';
import 'core/config/demo_data_banner.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/domain/session.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/session_controller.dart';
import 'features/community/presentation/communities_controller.dart';
import 'features/community/presentation/community_request_screen.dart';
import 'features/event/presentation/event_detail_screen.dart';
import 'features/event/presentation/my_events_controller.dart';
import 'features/feed/presentation/announcements.dart';
import 'features/home/presentation/home_shell.dart';
import 'features/inbox/presentation/inbox_controller.dart';
import 'features/push/domain/push_service.dart';
import 'features/push/presentation/notification_permission_prompt.dart';
import 'features/push/presentation/push_controller.dart';
import 'l10n/l10n.dart';

class QatysApp extends ConsumerStatefulWidget {
  const QatysApp({super.key});

  @override
  ConsumerState<QatysApp> createState() => _QatysAppState();
}

class _QatysAppState extends ConsumerState<QatysApp> {
  final _navigator = GlobalKey<NavigatorState>();
  final _messenger = GlobalKey<ScaffoldMessengerState>();
  final _subscriptions = <StreamSubscription<Object>>[];

  /// A notification tapped before anyone was signed in: opened after login.
  int? _pendingEventId;

  @override
  void initState() {
    super.initState();
    final push = ref.read(pushServiceProvider);

    // TC-01: a tap on a notification opens that event's detail screen,
    // from the background and from a cold start.
    _subscriptions
      ..add(push.openedEventIds.listen(_openEvent))
      ..add(push.foregroundNotices.listen(_showNotice));
    unawaited(
      push.initialEventId().then((id) => id == null ? null : _openEvent(id)),
    );

    ref.listenManual<AsyncValue<Session?>>(sessionControllerProvider, (
      previous,
      next,
    ) {
      final wasSignedIn = previous?.value != null;
      final isSignedIn = next.value != null;
      if (isSignedIn && !wasSignedIn) _onSignedIn();
    }, fireImmediately: true);

    ref.listenManual<bool>(pushControllerProvider, (_, ask) {
      if (ask) unawaited(_askPermission());
    });
  }

  @override
  void dispose() {
    for (final s in _subscriptions) {
      unawaited(s.cancel());
    }
    super.dispose();
  }

  void _onSignedIn() {
    unawaited(ref.read(pushControllerProvider.notifier).onSignedIn());
    if (_pendingEventId case final id?) {
      _pendingEventId = null;
      // After the feed has replaced the login screen.
      WidgetsBinding.instance.addPostFrameCallback((_) => _openEvent(id));
    }
  }

  void _openEvent(int eventId) {
    final navigator = _navigator.currentState;
    if (ref.read(sessionControllerProvider).value == null ||
        navigator == null) {
      _pendingEventId = eventId;
      return;
    }
    navigator
      ..popUntil((route) => route.isFirst)
      ..push(
        MaterialPageRoute<void>(
          builder: (_) => EventDetailScreen(eventId: eventId),
        ),
      );
  }

  void _showNotice(PushNotice notice) {
    // The bell on the feed counts the new notification too.
    ref.invalidate(inboxProvider);
    // Week 12: the change behind the push shows at once on the open screens.
    switch (notice.type) {
      case 'community_approved':
        ref
          ..invalidate(myCommunityRequestsProvider)
          ..invalidate(communitiesProvider);
      case 'event_cancelled' || 'event_rescheduled':
        ref
          ..invalidate(myEventsProvider)
          ..invalidate(announcementsProvider);
    }
    _messenger.currentState?.showSnackBar(
      SnackBar(
        content: Text(notice.text),
        duration: const Duration(seconds: 8),
        action: switch (notice.eventId) {
          final int id => SnackBarAction(
            label: currentL10n.open,
            onPressed: () => _openEvent(id),
          ),
          // community_approved: the inbox (bell) has it; nothing to open.
          null => null,
        },
      ),
    );
  }

  Future<void> _askPermission() async {
    final context = _navigator.currentContext;
    if (context == null) return;
    final allow = await showNotificationPermissionPrompt(context);
    await ref.read(pushControllerProvider.notifier).answerPrompt(allow: allow);
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider);
    final demoDataWarning = ref.watch(appConfigProvider).showsDemoDataWarning;

    return MaterialApp(
      // End-term: English, Russian, Kazakh. Null follows the phone.
      locale: ref.watch(localeProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        // Controllers and date formatting speak the language on screen too.
        currentL10n = AppLocalizations.of(context);
        final app = child ?? const SizedBox.shrink();
        return demoDataWarning ? DemoDataBanner(child: app) : app;
      },
      title: 'Qatys',
      navigatorKey: _navigator,
      scaffoldMessengerKey: _messenger,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      debugShowCheckedModeBanner: false,
      home: switch (session) {
        AsyncData(value: _?) => const HomeShell(),
        AsyncData() || AsyncError() => const LoginScreen(),
        AsyncLoading() => const _Splash(),
      },
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}
