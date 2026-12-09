import 'dart:typed_data';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/json_fields.dart';
import '../domain/admin_models.dart';
import '../domain/admin_repository.dart';
import 'admin_json.dart';

/// [AdminRepository] backed by the FastAPI server: the same calls as the
/// /admin web page (server/app/routers/admin_panel.py).
class HttpAdminRepository implements AdminRepository {
  HttpAdminRepository(this._api);

  final ApiClient _api;

  @override
  Future<AdminMe> me() async =>
      _parse(_ok(await _api.get('/admin/me')), adminMeFromJson);

  @override
  Future<AdminOverview> overview() async =>
      _parse(_ok(await _api.get('/admin/overview')), adminOverviewFromJson);

  // ---------- communities ----------

  @override
  Future<List<AdminCommunity>> communities() async {
    final response = _ok(await _api.get('/admin/communities'));
    return _list(response, adminCommunityFromJson);
  }

  @override
  Future<AdminCommunity> createCommunity({
    required String name,
    String? description,
    required String ownerEmail,
    bool isConfirmed = true,
  }) async {
    final response = await _api.post(
      '/admin/communities',
      body: {
        'name': name,
        'description': description,
        'owner_email': ownerEmail,
        'is_confirmed': isConfirmed,
      },
    );
    return _parse(_ok(response, 201), adminCommunityFromJson);
  }

  @override
  Future<AdminCommunity> updateCommunity(
    int communityId, {
    String? name,
    String? description,
    String? ownerEmail,
    bool? isConfirmed,
  }) async {
    final response = await _api.patch(
      '/admin/communities/$communityId',
      body: {
        'name': ?name,
        // An empty description clears it.
        if (description != null)
          'description': description.isEmpty ? null : description,
        'owner_email': ?ownerEmail,
        'is_confirmed': ?isConfirmed,
      },
    );
    return _parse(_ok(response), adminCommunityFromJson);
  }

  @override
  Future<AdminCommunity> approveCommunity(int communityId) async {
    final response = await _api.post('/admin/communities/$communityId/approve');
    return _parse(_ok(response), _reviewed);
  }

  @override
  Future<AdminCommunity> rejectCommunity(
    int communityId, {
    String? reason,
  }) async {
    final response = await _api.post(
      '/admin/communities/$communityId/reject',
      body: {'reason': reason},
    );
    return _parse(_ok(response), _reviewed);
  }

  static AdminCommunity _reviewed(Map<String, Object?> json) =>
      adminCommunityFromJson(
        jsonField<Map<String, Object?>>(json, 'community'),
      );

  // ---------- events ----------

  @override
  Future<List<AdminEvent>> events({int? communityId}) async {
    final response = _ok(
      await _api.get(
        '/admin/events',
        query: {'community_id': ?communityId?.toString()},
      ),
    );
    return _parse(response, (json) => _items(json, adminEventFromJson));
  }

  @override
  Future<int> publishEvent(int communityId, EventDraft draft) async {
    final response = await _api.post(
      '/communities/$communityId/events',
      body: eventDraftToJson(draft),
    );
    return _parse(
      _ok(response, 201),
      (json) => jsonField<int>(json, 'event_id'),
    );
  }

  @override
  Future<EventUpdate> updateEvent(AdminEvent original, EventDraft draft) async {
    final response = await _api.patch(
      '/admin/events/${original.id}',
      body: eventChangesToJson(original, draft),
    );
    return _parse(
      _ok(response),
      (json) => EventUpdate(
        event: adminEventFromJson(
          jsonField<Map<String, Object?>>(json, 'event'),
        ),
        promoted: jsonField<int>(json, 'promoted'),
        rescheduledNotified: jsonField<int>(json, 'rescheduled_notified'),
      ),
    );
  }

  @override
  Future<({AdminEvent event, int notified})> cancelEvent(int eventId) async {
    final response = await _api.post('/admin/events/$eventId/cancel');
    return _parse(
      _ok(response),
      (json) => (
        event: adminEventFromJson(
          jsonField<Map<String, Object?>>(json, 'event'),
        ),
        notified: jsonField<int>(json, 'notified'),
      ),
    );
  }

  @override
  Future<AdminEvent> finishEvent(int eventId) async {
    final response = await _api.post('/admin/events/$eventId/finish');
    return _parse(_ok(response), adminEventFromJson);
  }

  @override
  Future<({int newRecipients, int queued})> notifyAgain(int eventId) async {
    final response = await _api.post('/admin/events/$eventId/notify');
    return _parse(
      _ok(response),
      (json) => (
        newRecipients: jsonField<int>(json, 'new_recipients'),
        queued: jsonField<int>(json, 'queued'),
      ),
    );
  }

  @override
  Future<AdminRegistrations> registrations(int eventId) async {
    final response = await _api.get('/admin/events/$eventId/registrations');
    return _parse(_ok(response), adminRegistrationsFromJson);
  }

  @override
  Future<AdminFeedback> feedback(int eventId) async {
    final response = await _api.get('/admin/events/$eventId/feedback');
    return _parse(_ok(response), adminFeedbackFromJson);
  }

  @override
  Future<void> uploadPoster(
    int eventId,
    Uint8List bytes, {
    required String mime,
  }) async {
    final response = await _api.putBytes(
      '/admin/events/$eventId/poster',
      bytes: bytes,
      contentType: mime,
      // Up to 2 MB over a phone network.
      timeout: const Duration(seconds: 60),
    );
    _ok(response);
  }

  @override
  Future<void> deleteEvent(int eventId) async {
    _ok(await _api.delete('/admin/events/$eventId'), 204);
  }

  @override
  Future<void> deletePoster(int eventId) async {
    _ok(await _api.delete('/admin/events/$eventId/poster'), 204);
  }

  @override
  Future<CheckIn> checkIn(int eventId, String ticket) async {
    final response = await _api.post(
      '/admin/events/$eventId/check-in',
      body: {'ticket': ticket},
    );
    return _parse(_ok(response), checkInFromJson);
  }

  // ---------- reports and pushes ----------

  @override
  Future<Analytics> analytics() async =>
      _parse(_ok(await _api.get('/admin/analytics')), analyticsFromJson);

  @override
  Future<List<AdminNotification>> notifications({int? eventId}) async {
    final response = _ok(
      await _api.get(
        '/admin/notifications',
        query: {'event_id': ?eventId?.toString()},
      ),
    );
    return _parse(response, (json) => _items(json, adminNotificationFromJson));
  }

  @override
  Future<PushTestResult> pushTest() async =>
      _parse(_ok(await _api.post('/admin/push-test')), pushTestFromJson);

  // ---------- students ----------

  @override
  Future<List<AdminStudent>> students({String? query}) async {
    final q = query?.trim() ?? '';
    final response = _ok(
      await _api.get('/admin/students', query: {if (q.isNotEmpty) 'q': q}),
    );
    return _parse(response, (json) => _items(json, adminStudentFromJson));
  }

  @override
  Future<void> setModerator(int studentId, {required bool isModerator}) async {
    _ok(
      await _api.put(
        '/admin/students/$studentId/moderator',
        body: {'is_moderator': isModerator},
      ),
      204,
    );
  }

  @override
  Future<void> unlockStudent(int studentId) async {
    _ok(await _api.post('/admin/students/$studentId/unlock'), 204);
  }

  // ---------- helpers ----------

  /// Any status but [expected] is the server's refusal: its error code
  /// becomes an [AdminException].
  ApiResponse _ok(ApiResponse response, [int expected = 200]) {
    if (response.statusCode == expected) return response;
    final body = response.body;
    final json = body is Map<String, Object?>
        ? body
        : const <String, Object?>{};
    final code = json['error'];
    if (code is! String) {
      throw UnexpectedResponseException(
        'Unexpected status ${response.statusCode}: $body',
        statusCode: response.statusCode,
      );
    }
    DateTime? date(String key) =>
        json[key] is String ? DateTime.tryParse(json[key]! as String) : null;
    throw AdminException(
      code,
      statusCode: response.statusCode,
      studentName: json['student_name'] as String?,
      checkedInAt: date('checked_in_at')?.toLocal(),
      opensAt: date('opens_at')?.toLocal(),
    );
  }

  static List<T> _items<T>(
    Map<String, Object?> json,
    T Function(Map<String, Object?>) item,
  ) => [for (final i in jsonObjects(json['items'], 'Items')) item(i)];

  List<T> _list<T>(
    ApiResponse response,
    T Function(Map<String, Object?>) item,
  ) {
    try {
      return [for (final i in jsonObjects(response.body, 'List')) item(i)];
    } on FormatException catch (e) {
      throw UnexpectedResponseException('Malformed response: ${e.message}');
    }
  }

  T _parse<T>(ApiResponse response, T Function(Map<String, Object?>) parse) {
    try {
      return parse(response.json);
    } on FormatException catch (e) {
      throw UnexpectedResponseException('Malformed response: ${e.message}');
    }
  }
}
