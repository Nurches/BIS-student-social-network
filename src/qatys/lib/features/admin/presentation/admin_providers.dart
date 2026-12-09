import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/network/api_exception.dart';
import '../../../l10n/l10n.dart';
import '../../auth/presentation/session_controller.dart';
import '../data/http_admin_repository.dart';
import '../data/mock_admin_repository.dart';
import '../domain/admin_models.dart';
import '../domain/admin_repository.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.useMockApi) {
    return MockAdminRepository(
      currentStudentId: () =>
          ref.read(sessionControllerProvider).value?.student.id,
    );
  }
  return HttpAdminRepository(ref.watch(apiClientProvider));
});

/// The signed-in account as the panel sees it; null for a plain student, who
/// gets no "Admin panel" entry in Profile.
final adminMeProvider = FutureProvider<AdminMe?>((ref) async {
  final studentId = ref.watch(
    sessionControllerProvider.select((s) => s.value?.student.id),
  );
  if (studentId == null) return null;
  try {
    return await ref.read(adminRepositoryProvider).me();
  } on AdminException catch (e) {
    if (e.code == 'not_an_admin') return null;
    rethrow;
  }
}, retry: (_, _) => null);

final adminOverviewProvider = FutureProvider.autoDispose<AdminOverview>(
  (ref) => ref.read(adminRepositoryProvider).overview(),
  retry: (_, _) => null,
);

final adminEventsProvider = FutureProvider.autoDispose<List<AdminEvent>>(
  (ref) => ref.read(adminRepositoryProvider).events(),
  retry: (_, _) => null,
);

final adminCommunitiesProvider =
    FutureProvider.autoDispose<List<AdminCommunity>>(
      (ref) => ref.read(adminRepositoryProvider).communities(),
      retry: (_, _) => null,
    );

final adminRegistrationsProvider = FutureProvider.autoDispose
    .family<AdminRegistrations, int>(
      (ref, eventId) =>
          ref.read(adminRepositoryProvider).registrations(eventId),
      retry: (_, _) => null,
    );

final adminFeedbackProvider = FutureProvider.autoDispose
    .family<AdminFeedback, int>(
      (ref, eventId) => ref.read(adminRepositoryProvider).feedback(eventId),
      retry: (_, _) => null,
    );

final adminAnalyticsProvider = FutureProvider.autoDispose<Analytics>(
  (ref) => ref.read(adminRepositoryProvider).analytics(),
  retry: (_, _) => null,
);

final adminNotificationsProvider =
    FutureProvider.autoDispose<List<AdminNotification>>(
      (ref) => ref.read(adminRepositoryProvider).notifications(),
      retry: (_, _) => null,
    );

final adminStudentsProvider = FutureProvider.autoDispose
    .family<List<AdminStudent>, String>(
      (ref, query) => ref.read(adminRepositoryProvider).students(query: query),
      retry: (_, _) => null,
    );

/// After a change: every list and count of the panel is fetched again.
void refreshAdmin(WidgetRef ref, {int? eventId}) {
  ref
    ..invalidate(adminOverviewProvider)
    ..invalidate(adminEventsProvider)
    ..invalidate(adminCommunitiesProvider)
    ..invalidate(adminAnalyticsProvider)
    ..invalidate(adminMeProvider);
  if (eventId != null) {
    ref
      ..invalidate(adminRegistrationsProvider(eventId))
      ..invalidate(adminFeedbackProvider(eventId));
  }
}

/// A sentence for a failure of the panel, in the language on screen.
String adminErrorText(AppLocalizations t, Object error) => switch (error) {
  NetworkException() => t.errNoConnection,
  AdminException(:final code) => switch (code) {
    'not_an_admin' => t.admErrNotAdmin,
    'moderator_only' => t.admErrModeratorOnly,
    'not_your_community' => t.admErrNotYourCommunity,
    'not_a_confirmed_admin' => t.admErrNotConfirmedAdmin,
    'community_not_confirmed' => t.admErrNotConfirmedAdmin,
    'cannot_review_own_request' => t.admErrOwnRequest,
    'community_not_pending' => t.admErrNotPending,
    'community_name_taken' => t.admErrNameTaken,
    'student_not_found' => t.admErrStudentNotFound,
    'event_not_found' || 'community_not_found' => t.admErrNotFound,
    'event_cancelled' => t.admErrEventCancelled,
    'event_has_registrations' => t.admErrHasRegistrations,
    'event_started' => t.admErrEventStarted,
    'event_not_started' => t.admErrEventNotStarted,
    'event_already_finished' => t.admErrEventFinished,
    'limit_below_confirmed' => t.admErrLimitBelow,
    'deadline_in_the_past' => t.admErrDeadlinePast,
    'deadline_after_event_start' => t.admErrDeadlineAfterStart,
    'start_in_the_past' => t.admErrStartPast,
    'end_before_start' => t.admErrEndBeforeStart,
    'cannot_change_own_role' => t.admErrOwnRole,
    'poster_too_large' => t.admErrPosterTooLarge,
    'unsupported_poster_type' || 'poster_unreadable' => t.admErrPosterType,
    'poster_not_found' => t.admErrNotFound,
    'too_many_requests' => t.admErrTooMany,
    'validation_failed' || 'payload_too_large' => t.admErrInvalid,
    final other => t.admErrCode(other),
  },
  _ => t.errServerRetry,
};
