import 'dart:typed_data';

import 'admin_models.dart';

/// The admin panel API (`/api/v1/admin/*` and publishing). Every refusal of
/// the server is an [AdminException] with its error code; a missing network
/// is a `NetworkException`, as everywhere in the app.
abstract interface class AdminRepository {
  /// Throws [AdminException] `not_an_admin` for a plain student.
  Future<AdminMe> me();

  Future<AdminOverview> overview();

  // ---------- communities ----------

  Future<List<AdminCommunity>> communities();

  /// Moderator only. [ownerEmail] is the account that will publish.
  Future<AdminCommunity> createCommunity({
    required String name,
    String? description,
    required String ownerEmail,
    bool isConfirmed = true,
  });

  /// Moderator only; only the fields given change.
  Future<AdminCommunity> updateCommunity(
    int communityId, {
    String? name,
    String? description,
    String? ownerEmail,
    bool? isConfirmed,
  });

  Future<AdminCommunity> approveCommunity(int communityId);

  Future<AdminCommunity> rejectCommunity(int communityId, {String? reason});

  // ---------- events ----------

  Future<List<AdminEvent>> events({int? communityId});

  /// The owner of a confirmed community publishes; every follower gets a push.
  Future<int> publishEvent(int communityId, EventDraft draft);

  /// Sends only what differs from [original]: the times of an ended event
  /// may not even be repeated.
  Future<EventUpdate> updateEvent(AdminEvent original, EventDraft draft);

  /// Every registered student gets a push. Returns how many.
  Future<({AdminEvent event, int notified})> cancelEvent(int eventId);

  /// Removes an event nobody registered for, for good (with its poster and
  /// notifications). With any registration the server refuses with
  /// `event_has_registrations`: cancel such an event instead.
  Future<void> deleteEvent(int eventId);

  /// "Finish now": the event ends at once and feedback opens.
  Future<AdminEvent> finishEvent(int eventId);

  /// New followers and pushes FCM did not accept yet.
  Future<({int newRecipients, int queued})> notifyAgain(int eventId);

  Future<AdminRegistrations> registrations(int eventId);

  Future<AdminFeedback> feedback(int eventId);

  /// JPEG, PNG or WebP up to 2 MB.
  Future<void> uploadPoster(
    int eventId,
    Uint8List bytes, {
    required String mime,
  });

  Future<void> deletePoster(int eventId);

  /// [ticket] is the scanned QR text or the 6-character code.
  Future<CheckIn> checkIn(int eventId, String ticket);

  // ---------- reports and pushes ----------

  Future<Analytics> analytics();

  Future<List<AdminNotification>> notifications({int? eventId});

  Future<PushTestResult> pushTest();

  // ---------- students (moderator only) ----------

  Future<List<AdminStudent>> students({String? query});

  Future<void> setModerator(int studentId, {required bool isModerator});

  Future<void> unlockStudent(int studentId);
}
