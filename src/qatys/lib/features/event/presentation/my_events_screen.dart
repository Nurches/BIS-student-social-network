import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../../feed/presentation/feed_controller.dart';
import '../../home/presentation/home_tab_controller.dart';
import '../data/event_repository_provider.dart';
import '../domain/event.dart';
import 'event_card.dart';
import 'feedback_sheet.dart';
import 'my_events_controller.dart';
import 'ticket_screen.dart';

/// My events tab: where the student is registered or waiting, upcoming first.
class MyEventsScreen extends ConsumerWidget {
  const MyEventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(myEventsProvider);
    final now = ref.watch(clockProvider)();
    Future<void> reload() => ref.refresh(myEventsProvider.future);
    final t = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.tabMyEvents),
        actions: [
          IconButton(
            tooltip: t.refreshMyEvents,
            icon: const Icon(Icons.refresh),
            onPressed: reload,
          ),
        ],
      ),
      body: switch (events) {
        AsyncData(:final value) => RefreshIndicator(
          onRefresh: reload,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              if (value.isEmpty)
                EmptyState(
                  icon: Icons.confirmation_number_outlined,
                  title: t.noRegistrations,
                  message: t.noRegistrationsText,
                  actionLabel: t.browseFeed,
                  onAction: () =>
                      ref.read(homeTabProvider.notifier).select(HomeTab.feed),
                )
              else ...[
                for (final (title, list) in [
                  // Week 13: an event stays "Upcoming" until it ends, so
                  // the ticket is at hand at the door.
                  (
                    t.sectionUpcoming,
                    value
                        .where((e) => !e.isCancelled && !e.hasEnded(now))
                        .toList(),
                  ),
                  // Week 12: kept, so the student sees why an event is gone.
                  (
                    t.sectionCancelled,
                    value.where((e) => e.isCancelled).toList(),
                  ),
                  (
                    t.sectionPast,
                    value
                        .where((e) => !e.isCancelled && e.hasEnded(now))
                        .toList(),
                  ),
                ])
                  if (list.isNotEmpty) ...[
                    SectionTitle('$title (${list.length})'),
                    for (final event in list)
                      EventCard(
                        event: event,
                        now: now,
                        onReturn: () => ref.invalidate(myEventsProvider),
                        footer: _footer(context, ref, event, now),
                      ),
                  ],
              ],
            ],
          ),
        ),
        AsyncError(:final error) => LoadFailure(
          message: error is NetworkException ? t.errNoConnection : t.errServer,
          onRetry: () => ref.invalidate(myEventsProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

/// Week 13: the ticket of a confirmed upcoming place, the rating button of
/// an attended event, the rating already given.
Widget? _footer(
  BuildContext context,
  WidgetRef ref,
  Event event,
  DateTime now,
) {
  if (event.isCancelled || event.myState != RegistrationState.registered) {
    return null;
  }
  if (event.feedbackOpen) {
    return FilledButton.tonalIcon(
      key: ValueKey('rate-${event.id}'),
      onPressed: () async {
        final result = await showFeedbackSheet(
          context,
          eventTitle: event.title,
          send: (rating, comment) => ref
              .read(eventRepositoryProvider)
              .sendFeedback(event.id, rating: rating, comment: comment),
        );
        if (result == null || !context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(feedbackMessage(result))));
        ref.invalidate(myEventsProvider);
      },
      icon: const Icon(Icons.star_rounded),
      label: Text(context.l10n.rateEvent),
    );
  }
  if (event.myRating case final rating?) {
    return Row(
      key: ValueKey('rated-${event.id}'),
      children: [
        Text(
          '${context.l10n.yourRating} ',
          style: const TextStyle(
            color: Color(0xFFB45309),
            fontWeight: FontWeight.w700,
          ),
        ),
        StarRow(rating: rating),
      ],
    );
  }
  if (event.isCheckedIn) {
    return Row(
      children: [
        const Icon(Icons.verified, size: 18, color: Color(0xFF14532D)),
        const SizedBox(width: 6),
        Text(
          context.l10n.checkedIn,
          style: const TextStyle(
            color: Color(0xFF14532D),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
  if (event.hasEnded(now)) return null;
  return OutlinedButton.icon(
    key: ValueKey('ticket-${event.id}'),
    onPressed: () => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => TicketScreen(event: event))),
    icon: const Icon(Icons.qr_code_2),
    label: Text(context.l10n.showTicket),
  );
}
