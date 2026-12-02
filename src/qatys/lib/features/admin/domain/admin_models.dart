/// The admin panel in the app: the same data as the /admin web page
/// (docs/api.md, "Admin panel"), for moderators and community owners.
library;

import '../../community/domain/community.dart';

/// Who is signed in to the panel. A plain student gets `not_an_admin` and
/// never sees the panel's entry in Profile.
class AdminMe {
  const AdminMe({
    required this.studentId,
    required this.email,
    required this.fullName,
    required this.isModerator,
    required this.communities,
  });

  final int studentId;
  final String email;
  final String fullName;

  /// Student Union moderator: sees and manages every community.
  final bool isModerator;

  /// The communities this account owns.
  final List<AdminCommunityRef> communities;

  /// Owned and confirmed: events can be published there (BR-01).
  List<AdminCommunityRef> get publishable => [
    for (final c in communities)
      if (c.isConfirmed) c,
  ];
}

class AdminCommunityRef {
  const AdminCommunityRef({
    required this.id,
    required this.name,
    required this.isConfirmed,
    required this.status,
  });

  final int id;
  final String name;
  final bool isConfirmed;
  final CommunityStatus status;
}

/// Dashboard counts over the caller's scope; [students] and [devices] are
/// moderator-only (null for an owner).
class AdminOverview {
  const AdminOverview({
    required this.communities,
    required this.unconfirmedCommunities,
    required this.pendingRequests,
    required this.subscribers,
    required this.openEvents,
    required this.publishedEvents,
    required this.cancelledEvents,
    required this.confirmedRegistrations,
    required this.waitingRegistrations,
    required this.notifications,
    required this.notificationsSent,
    required this.notificationsUnsent,
    this.students,
    this.devices,
  });

  final int communities;
  final int unconfirmedCommunities;
  final int pendingRequests;
  final int subscribers;
  final int openEvents;
  final int publishedEvents;
  final int cancelledEvents;
  final int confirmedRegistrations;
  final int waitingRegistrations;
  final int notifications;
  final int notificationsSent;
  final int notificationsUnsent;
  final int? students;
  final int? devices;
}

class AdminPerson {
  const AdminPerson({
    required this.id,
    required this.email,
    required this.fullName,
  });

  final int id;
  final String email;
  final String fullName;
}

class AdminCommunity {
  const AdminCommunity({
    required this.id,
    required this.name,
    required this.description,
    required this.isConfirmed,
    required this.status,
    required this.rejectReason,
    required this.reviewedAt,
    required this.owner,
    required this.subscriberCount,
    required this.publishedEvents,
    required this.openEvents,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String? description;
  final bool isConfirmed;
  final CommunityStatus status;
  final String? rejectReason;
  final DateTime? reviewedAt;
  final AdminPerson owner;
  final int subscriberCount;
  final int publishedEvents;
  final int openEvents;
  final DateTime createdAt;
}

/// Where an event is in its life, as the server works it out.
enum AdminEventState {
  /// Registration open.
  open,

  /// Deadline passed, not started.
  closed,

  /// Started, not ended: check-in at the door.
  live,
  finished,
  cancelled,
  draft,
}

class AdminEvent {
  const AdminEvent({
    required this.id,
    required this.communityId,
    required this.communityName,
    required this.title,
    required this.description,
    required this.location,
    required this.startsAt,
    required this.registrationDeadline,
    required this.endsAt,
    required this.participantLimit,
    required this.state,
    required this.previousStartsAt,
    required this.cancelledAt,
    required this.posterUrl,
    required this.attendedCount,
    required this.feedbackCount,
    required this.averageRating,
    required this.confirmedCount,
    required this.waitingCount,
    required this.notifiedCount,
    required this.sentCount,
    required this.createdAt,
  });

  final int id;
  final int communityId;
  final String communityName;
  final String title;
  final String? description;
  final String? location;
  final DateTime startsAt;
  final DateTime registrationDeadline;
  final DateTime endsAt;
  final int participantLimit;
  final AdminEventState state;
  final DateTime? previousStartsAt;
  final DateTime? cancelledAt;
  final String? posterUrl;
  final int attendedCount;
  final int feedbackCount;
  final double? averageRating;
  final int confirmedCount;
  final int waitingCount;
  final int notifiedCount;
  final int sentCount;
  final DateTime createdAt;

  bool get isCancelled => state == AdminEventState.cancelled;

  /// The server accepts tickets from 3 hours before the start until 2 hours
  /// after the end (FR-06).
  DateTime get checkInOpensAt => startsAt.subtract(const Duration(hours: 3));
  DateTime get checkInClosesAt => endsAt.add(const Duration(hours: 2));

  bool checkInOpenAt(DateTime now) =>
      !isCancelled &&
      !now.isBefore(checkInOpensAt) &&
      now.isBefore(checkInClosesAt);

  /// Times can still be changed: not cancelled and not ended.
  bool get isEditable =>
      state != AdminEventState.cancelled && state != AdminEventState.finished;
}

enum AdminRegistrationStatus { confirmed, waitingList, cancelled }

class AdminRegistration {
  const AdminRegistration({
    required this.id,
    required this.student,
    required this.status,
    required this.position,
    required this.checkedInAt,
    required this.createdAt,
  });

  final int id;
  final AdminPerson student;
  final AdminRegistrationStatus status;

  /// Place on the waiting list, 1 = next.
  final int? position;
  final DateTime? checkedInAt;
  final DateTime createdAt;
}

class AdminRegistrations {
  const AdminRegistrations({required this.event, required this.items});

  final AdminEvent event;
  final List<AdminRegistration> items;
}

class AdminFeedbackItem {
  const AdminFeedbackItem({
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final int rating;
  final String? comment;
  final DateTime createdAt;
}

/// Anonymous ratings (FR-07): what was said, not who said it.
class AdminFeedback {
  const AdminFeedback({
    required this.count,
    required this.averageRating,
    required this.distribution,
    required this.items,
  });

  final int count;
  final double? averageRating;

  /// How many 1s, 2s, 3s, 4s and 5s.
  final List<int> distribution;
  final List<AdminFeedbackItem> items;
}

class AnalyticsSummary {
  const AnalyticsSummary({
    required this.events,
    required this.finishedEvents,
    required this.registered,
    required this.attended,
    required this.noShow,
    required this.noShowRate,
    required this.attendanceRate,
    required this.feedbackCount,
    required this.averageRating,
  });

  final int events;
  final int finishedEvents;
  final int registered;
  final int attended;
  final int noShow;
  final double? noShowRate;
  final double? attendanceRate;
  final int feedbackCount;
  final double? averageRating;
}

class AnalyticsCommunity {
  const AnalyticsCommunity({
    required this.communityId,
    required this.communityName,
    required this.summary,
  });

  final int communityId;
  final String communityName;
  final AnalyticsSummary summary;
}

class AnalyticsEvent {
  const AnalyticsEvent({
    required this.eventId,
    required this.title,
    required this.communityName,
    required this.startsAt,
    required this.finished,
    required this.registered,
    required this.attended,
    required this.noShow,
    required this.noShowRate,
    required this.feedbackCount,
    required this.averageRating,
  });

  final int eventId;
  final String title;
  final String communityName;
  final DateTime startsAt;
  final bool finished;
  final int registered;
  final int attended;

  /// Null while the event is still live.
  final int? noShow;
  final double? noShowRate;
  final int feedbackCount;
  final double? averageRating;
}

class Analytics {
  const Analytics({
    required this.totals,
    required this.communities,
    required this.events,
  });

  final AnalyticsSummary totals;
  final List<AnalyticsCommunity> communities;
  final List<AnalyticsEvent> events;
}

class AdminNotification {
  const AdminNotification({
    required this.id,
    required this.kind,
    required this.eventTitle,
    required this.communityName,
    required this.studentName,
    required this.studentEmail,
    required this.devices,
    required this.createdAt,
    required this.sentAt,
    required this.isRead,
  });

  final int id;

  /// `event_published`, `waiting_list_promoted`, `event_cancelled`,
  /// `event_rescheduled` or `community_approved`.
  final String kind;
  final String? eventTitle;
  final String communityName;
  final String studentName;
  final String studentEmail;
  final int devices;
  final DateTime createdAt;

  /// Accepted by FCM; null = not delivered yet.
  final DateTime? sentAt;
  final bool isRead;
}

class AdminStudent {
  const AdminStudent({
    required this.id,
    required this.email,
    required this.fullName,
    required this.enrolledYear,
    required this.isModerator,
    required this.isLocked,
    required this.subscriptions,
    required this.activeRegistrations,
    required this.devices,
    required this.ownedCommunities,
  });

  final int id;
  final String email;
  final String fullName;
  final int? enrolledYear;
  final bool isModerator;

  /// NFR-02 lockout after 5 wrong passwords.
  final bool isLocked;
  final int subscriptions;
  final int activeRegistrations;
  final int devices;
  final int ownedCommunities;
}

class PushTestResult {
  const PushTestResult({
    required this.fcmConfigured,
    required this.devices,
    required this.sent,
    required this.failed,
    required this.removed,
  });

  final bool fcmConfigured;
  final int devices;
  final int sent;
  final int failed;
  final int removed;
}

/// One ticket accepted at the door.
class CheckIn {
  const CheckIn({
    required this.registrationId,
    required this.fullName,
    required this.email,
    required this.checkedInAt,
    required this.attendedCount,
    required this.confirmedCount,
  });

  final int registrationId;
  final String fullName;
  final String email;
  final DateTime checkedInAt;
  final int attendedCount;
  final int confirmedCount;
}

/// A new event (POST /communities/{id}/events) or the fields of an edit.
class EventDraft {
  const EventDraft({
    required this.title,
    required this.description,
    required this.location,
    required this.startsAt,
    required this.registrationDeadline,
    required this.endsAt,
    required this.participantLimit,
  });

  final String title;
  final String? description;
  final String? location;
  final DateTime startsAt;
  final DateTime registrationDeadline;

  /// Null: two hours after the start.
  final DateTime? endsAt;
  final int participantLimit;
}

/// What an event edit did besides saving.
class EventUpdate {
  const EventUpdate({
    required this.event,
    required this.promoted,
    required this.rescheduledNotified,
  });

  final AdminEvent event;

  /// Moved up from the waiting list by a larger limit.
  final int promoted;

  /// Registered students told the event moved.
  final int rescheduledNotified;
}

/// The server said no: `{ "error": "<code>" }` (docs/api.md). Screens turn
/// [code] into a sentence with `adminErrorText`.
class AdminException implements Exception {
  const AdminException(
    this.code, {
    this.statusCode,
    this.studentName,
    this.checkedInAt,
    this.opensAt,
  });

  final String code;
  final int? statusCode;

  /// `already_checked_in`: whose ticket it is and when it was used.
  final String? studentName;
  final DateTime? checkedInAt;

  /// `check_in_not_open`: when check-in opens.
  final DateTime? opensAt;

  @override
  String toString() => 'AdminException($code, $statusCode)';
}
