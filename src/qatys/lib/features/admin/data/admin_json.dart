import '../../../core/network/json_fields.dart';
import '../../community/domain/community.dart';
import '../domain/admin_models.dart';

/// Parsing of the admin panel's JSON (server/app/schemas.py, "admin panel").

DateTime? _optionalDate(Map<String, Object?> json, String key) =>
    json[key] == null ? null : jsonDateTime(json, key);

double? _optionalDouble(Map<String, Object?> json, String key) =>
    (json[key] as num?)?.toDouble();

AdminMe adminMeFromJson(Map<String, Object?> json) => AdminMe(
  studentId: jsonField<int>(json, 'student_id'),
  email: jsonField<String>(json, 'email'),
  fullName: jsonField<String>(json, 'full_name'),
  isModerator: jsonField<bool>(json, 'is_moderator'),
  communities: [
    for (final c in jsonObjects(json['communities'], 'Owned communities'))
      AdminCommunityRef(
        id: jsonField<int>(c, 'community_id'),
        name: jsonField<String>(c, 'name'),
        isConfirmed: jsonField<bool>(c, 'is_confirmed'),
        status: communityStatusFromJson(jsonField<String>(c, 'status')),
      ),
  ],
);

AdminOverview adminOverviewFromJson(Map<String, Object?> json) => AdminOverview(
  communities: jsonField<int>(json, 'communities'),
  unconfirmedCommunities: jsonField<int>(json, 'unconfirmed_communities'),
  pendingRequests: jsonField<int>(json, 'pending_requests'),
  subscribers: jsonField<int>(json, 'subscribers'),
  openEvents: jsonField<int>(json, 'open_events'),
  publishedEvents: jsonField<int>(json, 'published_events'),
  cancelledEvents: jsonField<int>(json, 'cancelled_events'),
  confirmedRegistrations: jsonField<int>(json, 'confirmed_registrations'),
  waitingRegistrations: jsonField<int>(json, 'waiting_registrations'),
  notifications: jsonField<int>(json, 'notifications'),
  notificationsSent: jsonField<int>(json, 'notifications_sent'),
  notificationsUnsent: jsonField<int>(json, 'notifications_unsent'),
  students: jsonField<int?>(json, 'students'),
  devices: jsonField<int?>(json, 'devices'),
);

AdminPerson _person(Map<String, Object?> json) => AdminPerson(
  id: jsonField<int>(json, 'student_id'),
  email: jsonField<String>(json, 'email'),
  fullName: jsonField<String>(json, 'full_name'),
);

AdminCommunity adminCommunityFromJson(Map<String, Object?> json) =>
    AdminCommunity(
      id: jsonField<int>(json, 'community_id'),
      name: jsonField<String>(json, 'name'),
      description: jsonField<String?>(json, 'description'),
      isConfirmed: jsonField<bool>(json, 'is_confirmed'),
      status: communityStatusFromJson(jsonField<String>(json, 'status')),
      rejectReason: jsonField<String?>(json, 'reject_reason'),
      reviewedAt: _optionalDate(json, 'reviewed_at'),
      owner: _person(jsonField<Map<String, Object?>>(json, 'owner')),
      subscriberCount: jsonField<int>(json, 'subscriber_count'),
      publishedEvents: jsonField<int>(json, 'published_events'),
      openEvents: jsonField<int>(json, 'open_events'),
      createdAt: jsonDateTime(json, 'created_at'),
    );

AdminEventState adminEventStateFromJson(String value) => switch (value) {
  'open' => AdminEventState.open,
  'closed' => AdminEventState.closed,
  'live' => AdminEventState.live,
  'finished' => AdminEventState.finished,
  'cancelled' => AdminEventState.cancelled,
  'draft' => AdminEventState.draft,
  _ => throw FormatException('Unknown event state "$value"'),
};

AdminEvent adminEventFromJson(Map<String, Object?> json) => AdminEvent(
  id: jsonField<int>(json, 'event_id'),
  communityId: jsonField<int>(json, 'community_id'),
  communityName: jsonField<String>(json, 'community_name'),
  title: jsonField<String>(json, 'title'),
  description: jsonField<String?>(json, 'description'),
  location: jsonField<String?>(json, 'location'),
  startsAt: jsonDateTime(json, 'starts_at'),
  registrationDeadline: jsonDateTime(json, 'registration_deadline'),
  endsAt: jsonDateTime(json, 'ends_at'),
  participantLimit: jsonField<int>(json, 'participant_limit'),
  state: adminEventStateFromJson(jsonField<String>(json, 'state')),
  previousStartsAt: _optionalDate(json, 'previous_starts_at'),
  cancelledAt: _optionalDate(json, 'cancelled_at'),
  posterUrl: jsonField<String?>(json, 'poster_url'),
  attendedCount: jsonField<int>(json, 'attended_count'),
  feedbackCount: jsonField<int>(json, 'feedback_count'),
  averageRating: _optionalDouble(json, 'average_rating'),
  confirmedCount: jsonField<int>(json, 'confirmed_count'),
  waitingCount: jsonField<int>(json, 'waiting_count'),
  notifiedCount: jsonField<int>(json, 'notified_count'),
  sentCount: jsonField<int>(json, 'sent_count'),
  createdAt: jsonDateTime(json, 'created_at'),
);

AdminRegistrations adminRegistrationsFromJson(Map<String, Object?> json) =>
    AdminRegistrations(
      event: adminEventFromJson(jsonField<Map<String, Object?>>(json, 'event')),
      items: [
        for (final r in jsonObjects(json['items'], 'Registrations'))
          AdminRegistration(
            id: jsonField<int>(r, 'registration_id'),
            student: _person(r),
            status: switch (jsonField<String>(r, 'status')) {
              'confirmed' => AdminRegistrationStatus.confirmed,
              'waiting_list' => AdminRegistrationStatus.waitingList,
              'cancelled' => AdminRegistrationStatus.cancelled,
              final other => throw FormatException('Unknown status "$other"'),
            },
            position: jsonField<int?>(r, 'position'),
            checkedInAt: _optionalDate(r, 'checked_in_at'),
            createdAt: jsonDateTime(r, 'created_at'),
          ),
      ],
    );

AdminFeedback adminFeedbackFromJson(Map<String, Object?> json) => AdminFeedback(
  count: jsonField<int>(json, 'count'),
  averageRating: _optionalDouble(json, 'average_rating'),
  distribution: [
    for (final n in jsonField<List<Object?>>(json, 'distribution')) n! as int,
  ],
  items: [
    for (final f in jsonObjects(json['items'], 'Feedback'))
      AdminFeedbackItem(
        rating: jsonField<int>(f, 'rating'),
        comment: jsonField<String?>(f, 'comment'),
        createdAt: jsonDateTime(f, 'created_at'),
      ),
  ],
);

AnalyticsSummary _summary(Map<String, Object?> json) => AnalyticsSummary(
  events: jsonField<int>(json, 'events'),
  finishedEvents: jsonField<int>(json, 'finished_events'),
  registered: jsonField<int>(json, 'registered'),
  attended: jsonField<int>(json, 'attended'),
  noShow: jsonField<int>(json, 'no_show'),
  noShowRate: _optionalDouble(json, 'no_show_rate'),
  attendanceRate: _optionalDouble(json, 'attendance_rate'),
  feedbackCount: jsonField<int>(json, 'feedback_count'),
  averageRating: _optionalDouble(json, 'average_rating'),
);

Analytics analyticsFromJson(Map<String, Object?> json) => Analytics(
  totals: _summary(jsonField<Map<String, Object?>>(json, 'totals')),
  communities: [
    for (final c in jsonObjects(json['communities'], 'Analytics communities'))
      AnalyticsCommunity(
        communityId: jsonField<int>(c, 'community_id'),
        communityName: jsonField<String>(c, 'community_name'),
        summary: _summary(c),
      ),
  ],
  events: [
    for (final e in jsonObjects(json['events'], 'Analytics events'))
      AnalyticsEvent(
        eventId: jsonField<int>(e, 'event_id'),
        title: jsonField<String>(e, 'title'),
        communityName: jsonField<String>(e, 'community_name'),
        startsAt: jsonDateTime(e, 'starts_at'),
        finished: jsonField<bool>(e, 'finished'),
        registered: jsonField<int>(e, 'registered'),
        attended: jsonField<int>(e, 'attended'),
        noShow: jsonField<int?>(e, 'no_show'),
        noShowRate: _optionalDouble(e, 'no_show_rate'),
        feedbackCount: jsonField<int>(e, 'feedback_count'),
        averageRating: _optionalDouble(e, 'average_rating'),
      ),
  ],
);

AdminNotification adminNotificationFromJson(Map<String, Object?> json) =>
    AdminNotification(
      id: jsonField<int>(json, 'notification_id'),
      kind: jsonField<String>(json, 'kind'),
      eventTitle: jsonField<String?>(json, 'event_title'),
      communityName: jsonField<String>(json, 'community_name'),
      studentName: jsonField<String>(json, 'student_name'),
      studentEmail: jsonField<String>(json, 'student_email'),
      devices: jsonField<int>(json, 'devices'),
      createdAt: jsonDateTime(json, 'created_at'),
      sentAt: _optionalDate(json, 'sent_at'),
      isRead: jsonField<bool>(json, 'is_read'),
    );

AdminStudent adminStudentFromJson(Map<String, Object?> json) => AdminStudent(
  id: jsonField<int>(json, 'student_id'),
  email: jsonField<String>(json, 'email'),
  fullName: jsonField<String>(json, 'full_name'),
  enrolledYear: jsonField<int?>(json, 'enrolled_year'),
  isModerator: jsonField<bool>(json, 'is_moderator'),
  isLocked: jsonField<bool>(json, 'is_locked'),
  subscriptions: jsonField<int>(json, 'subscriptions'),
  activeRegistrations: jsonField<int>(json, 'active_registrations'),
  devices: jsonField<int>(json, 'devices'),
  ownedCommunities: jsonField<int>(json, 'owned_communities'),
);

PushTestResult pushTestFromJson(Map<String, Object?> json) => PushTestResult(
  fcmConfigured: jsonField<bool>(json, 'fcm_configured'),
  devices: jsonField<int>(json, 'devices'),
  sent: jsonField<int>(json, 'sent'),
  failed: jsonField<int>(json, 'failed'),
  removed: jsonField<int>(json, 'removed'),
);

CheckIn checkInFromJson(Map<String, Object?> json) => CheckIn(
  registrationId: jsonField<int>(json, 'registration_id'),
  fullName: jsonField<String>(json, 'full_name'),
  email: jsonField<String>(json, 'email'),
  checkedInAt: jsonDateTime(json, 'checked_in_at'),
  attendedCount: jsonField<int>(json, 'attended_count'),
  confirmedCount: jsonField<int>(json, 'confirmed_count'),
);

/// The body of publishing (POST) and of an edit (PATCH). Times go as UTC with
/// a `Z`: the server refuses a timestamp without an offset.
Map<String, Object?> eventDraftToJson(EventDraft draft) => {
  'title': draft.title,
  'description': draft.description,
  'location': draft.location,
  'starts_at': draft.startsAt.toUtc().toIso8601String(),
  'registration_deadline': draft.registrationDeadline.toUtc().toIso8601String(),
  'ends_at': draft.endsAt?.toUtc().toIso8601String(),
  'participant_limit': draft.participantLimit,
};

/// The PATCH body of an edit: the fields of [draft] that differ from
/// [original]. Empty when nothing changed.
Map<String, Object?> eventChangesToJson(AdminEvent original, EventDraft draft) {
  final all = eventDraftToJson(draft);
  return {
    if (draft.title != original.title) 'title': all['title'],
    if (draft.description != original.description)
      'description': all['description'],
    if (draft.location != original.location) 'location': all['location'],
    if (draft.startsAt != original.startsAt) 'starts_at': all['starts_at'],
    if (draft.registrationDeadline != original.registrationDeadline)
      'registration_deadline': all['registration_deadline'],
    if (draft.endsAt != null && draft.endsAt != original.endsAt)
      'ends_at': all['ends_at'],
    if (draft.participantLimit != original.participantLimit)
      'participant_limit': all['participant_limit'],
  };
}
