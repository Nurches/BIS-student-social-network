import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../l10n/l10n.dart';
import '../../feed/presentation/feed_controller.dart';
import '../../sync/domain/pending_action.dart';
import '../../sync/presentation/pending_actions_controller.dart';
import '../data/event_repository_provider.dart';
import '../domain/event.dart';
import '../domain/feedback_result.dart';
import '../domain/registration_result.dart';
import 'feedback_sheet.dart';

class EventDetailState {
  const EventDetailState({
    required this.event,
    this.busy = false,
    this.message,
    this.offline = false,
  });

  /// Always the latest answer of `GET /events/{id}` (brief §9, "Stale list").
  final Event event;

  /// A request is in flight: the button shows progress and ignores taps.
  final bool busy;

  /// One-off text for a snackbar after an action.
  final String? message;

  /// The last request did not reach the server.
  final bool offline;

  EventDetailState copyWith({
    Event? event,
    bool? busy,
    String? message,
    bool? offline,
  }) => EventDetailState(
    event: event ?? this.event,
    busy: busy ?? this.busy,
    message: message,
    offline: offline ?? this.offline,
  );
}

final eventDetailProvider = AsyncNotifierProvider.autoDispose
    .family<EventDetailController, EventDetailState, int>(
      EventDetailController.new,
      retry: (_, _) => null,
    );

/// The detail screen of one event. The client never decides whether a
/// registration succeeds: it sends the tap and shows the server's answer.
class EventDetailController extends AsyncNotifier<EventDetailState> {
  EventDetailController(this.eventId);

  final int eventId;

  @override
  Future<EventDetailState> build() async =>
      EventDetailState(event: await _fetch());

  Future<void> refresh() async {
    final current = state.value;
    if (current == null) {
      ref.invalidateSelf();
      return;
    }
    try {
      await ref.read(pendingActionsProvider.notifier).flush();
      final event = await _fetch();
      if (ref.mounted) {
        state = AsyncData(current.copyWith(event: event, offline: false));
      }
    } on NetworkException {
      if (ref.mounted) state = AsyncData(current.copyWith(offline: true));
    }
  }

  Future<void> register() => _act(PendingKind.register);

  /// Week 13 (FR-07): sends the rating, then shows the fresh event with the
  /// server's answer. A missing connection is thrown to the sheet, which
  /// keeps the stars and the comment so the student can try again.
  Future<FeedbackResult> sendFeedback(int rating, String? comment) async {
    final result = await ref
        .read(eventRepositoryProvider)
        .sendFeedback(eventId, rating: rating, comment: comment);
    Event? event;
    try {
      event = await _fetch();
    } on ApiException {
      // The message below still says what happened.
    }
    final current = state.value;
    if (ref.mounted && current != null) {
      state = AsyncData(
        EventDetailState(
          event: event ?? current.event,
          message: feedbackMessage(result),
        ),
      );
    }
    return result;
  }

  Future<void> cancel() => _act(PendingKind.cancel);

  /// Drops a tap that is still waiting in the offline queue.
  Future<void> undoPending() async {
    await ref.read(pendingActionsProvider.notifier).remove(eventId);
    final current = state.value;
    if (current != null && ref.mounted) {
      state = AsyncData(current.copyWith(message: currentL10n.msgSavedRemoved));
    }
  }

  Future<void> _act(PendingKind kind) async {
    final current = state.value;
    if (current == null || current.busy) return;
    state = AsyncData(current.copyWith(busy: true));

    final repository = ref.read(eventRepositoryProvider);
    String message;
    try {
      message = switch (kind) {
        PendingKind.register => _registrationMessage(
          await repository.register(eventId),
        ),
        PendingKind.cancel => _cancelMessage(
          await repository.cancelRegistration(eventId),
        ),
      };
    } on NetworkException {
      // Brief §9, "Low battery / app killed": keep the tap and send it later.
      await ref
          .read(pendingActionsProvider.notifier)
          .enqueue(
            PendingAction(
              eventId: eventId,
              kind: kind,
              eventTitle: current.event.title,
              queuedAt: DateTime.now(),
            ),
          );
      if (ref.mounted) {
        state = AsyncData(
          current.copyWith(
            busy: false,
            offline: true,
            message: currentL10n.msgSavedOffline,
          ),
        );
      }
      return;
    } on NotFoundException {
      if (ref.mounted) {
        state = AsyncError(currentL10n.eventGone, StackTrace.current);
      }
      return;
    } on ApiException {
      if (ref.mounted) {
        state = AsyncData(
          current.copyWith(busy: false, message: currentL10n.errServerRetry),
        );
      }
      return;
    }

    // The server is right about free places: show its numbers, not ours.
    Event event = current.event;
    try {
      event = await _fetch();
    } on ApiException {
      // Keep the old numbers; the message already says what happened.
    }
    if (ref.mounted) {
      state = AsyncData(EventDetailState(event: event, message: message));
    }
  }

  Future<Event> _fetch() async {
    final event = await ref.read(eventRepositoryProvider).fetchEvent(eventId);
    // Keep the feed card in step, without loading the feed just for this.
    if (ref.mounted && ref.exists(feedControllerProvider)) {
      ref.read(feedControllerProvider.notifier).replaceEvent(event);
    }
    return event;
  }

  static String _registrationMessage(RegistrationResult result) {
    final t = currentL10n;
    return switch (result) {
      RegistrationConfirmed() => t.msgRegistered,
      // Brief §9, "Race on the last place": a calm, normal outcome.
      RegistrationWaitListed(:final position) => t.msgWaitListed(position),
      RegistrationAlreadyExists() => t.msgAlreadyRegistered,
      RegistrationClosed() => t.msgRegClosed,
      RegistrationEventCancelled() => t.msgRegEventCancelled,
    };
  }

  static String _cancelMessage(CancelResult result) {
    final t = currentL10n;
    return switch (result) {
      CancelSucceeded() => t.msgCancelled,
      CancelNotRegistered() => t.msgNotRegistered,
      CancelEventStarted() => t.msgEventStarted,
      CancelEventCancelled() => t.msgEventCancelledReleased,
      CancelAlreadyCheckedIn() => t.msgAlreadyCheckedIn,
    };
  }
}
