import 'dart:typed_data';

import '../../auth/data/mock_auth_repository.dart';
import '../../community/domain/community.dart';
import '../domain/admin_models.dart';
import '../domain/admin_repository.dart';

/// The admin panel of mock mode: an in-memory copy of the server's rules,
/// with data like server/seed.py. As on the server, `union@kbtu.kz` (student
/// 6) is the Student Union moderator and owns four communities; Akbota owns
/// the pending Debate Society; everyone else is refused with `not_an_admin`.
///
/// Tickets: a 6-character code of a registration, or a QR text
/// `QATYS-T1.<registration id>.<anything>` (the mock signs nothing).
class MockAdminRepository implements AdminRepository {
  MockAdminRepository({
    required int? Function() currentStudentId,
    DateTime Function()? clock,
    this.latency = const Duration(milliseconds: 300),
  }) : _currentStudentId = currentStudentId,
       _now = clock ?? DateTime.now {
    _seed();
  }

  static const moderatorId = 6;

  final int? Function() _currentStudentId;
  final DateTime Function() _now;
  final Duration latency;

  final Map<int, _Student> _students = {};
  final Map<int, _Community> _communities = {};
  final Map<int, _Event> _events = {};
  final List<_Registration> _registrations = [];
  final List<AdminNotification> _log = [];
  int _nextId = 500;

  // ---------- access ----------

  _Student get _me {
    final me = _students[_currentStudentId()];
    if (me == null) throw const AdminException('unauthorized');
    if (!me.isModerator &&
        !_communities.values.any((c) => c.ownerId == me.id)) {
      throw const AdminException('not_an_admin', statusCode: 403);
    }
    return me;
  }

  bool _manages(_Student me, int communityId) =>
      me.isModerator || _communities[communityId]?.ownerId == me.id;

  _Student _moderator() {
    final me = _me;
    if (!me.isModerator) {
      throw const AdminException('moderator_only', statusCode: 403);
    }
    return me;
  }

  _Event _event(int id) {
    final me = _me;
    final event = _events[id];
    if (event == null) {
      throw const AdminException('event_not_found', statusCode: 404);
    }
    if (!_manages(me, event.communityId)) {
      throw const AdminException('not_your_community', statusCode: 403);
    }
    return event;
  }

  Future<void> _delay() => Future<void>.delayed(latency);

  // ---------- who am I, overview ----------

  @override
  Future<AdminMe> me() async {
    await _delay();
    final me = _me;
    return AdminMe(
      studentId: me.id,
      email: me.email,
      fullName: me.fullName,
      isModerator: me.isModerator,
      communities: [
        for (final c in _communities.values)
          if (c.ownerId == me.id)
            AdminCommunityRef(
              id: c.id,
              name: c.name,
              isConfirmed: c.status == CommunityStatus.confirmed,
              status: c.status,
            ),
      ],
    );
  }

  @override
  Future<AdminOverview> overview() async {
    await _delay();
    final me = _me;
    final communities = [
      for (final c in _communities.values)
        if (_manages(me, c.id)) c,
    ];
    final ids = {for (final c in communities) c.id};
    final events = [
      for (final e in _events.values)
        if (ids.contains(e.communityId)) _out(e),
    ];
    final registrations = _registrations.where(
      (r) => ids.contains(_events[r.eventId]!.communityId),
    );
    final log = _log.where(
      (n) => ids.any((id) => _communities[id]!.name == n.communityName),
    );
    return AdminOverview(
      communities: communities.length,
      unconfirmedCommunities: communities
          .where((c) => c.status != CommunityStatus.confirmed)
          .length,
      pendingRequests: communities
          .where((c) => c.status == CommunityStatus.pending)
          .length,
      subscribers: communities.fold(0, (n, c) => n + c.subscribers),
      openEvents: events.where((e) => e.state == AdminEventState.open).length,
      publishedEvents: events.where((e) => !e.isCancelled).length,
      cancelledEvents: events.where((e) => e.isCancelled).length,
      confirmedRegistrations: registrations
          .where((r) => r.status == AdminRegistrationStatus.confirmed)
          .length,
      waitingRegistrations: registrations
          .where((r) => r.status == AdminRegistrationStatus.waitingList)
          .length,
      notifications: log.length,
      notificationsSent: log.where((n) => n.sentAt != null).length,
      notificationsUnsent: log.where((n) => n.sentAt == null).length,
      students: me.isModerator ? _students.length : null,
      devices: me.isModerator ? 3 : null,
    );
  }

  // ---------- communities ----------

  @override
  Future<List<AdminCommunity>> communities() async {
    await _delay();
    final me = _me;
    return [
      for (final c in _communities.values)
        if (_manages(me, c.id)) _communityOut(c),
    ]..sort((a, b) => a.name.compareTo(b.name));
  }

  @override
  Future<AdminCommunity> createCommunity({
    required String name,
    String? description,
    required String ownerEmail,
    bool isConfirmed = true,
  }) async {
    await _delay();
    _moderator();
    final owner = _studentByEmail(ownerEmail);
    _checkName(name);
    final id = _nextId++;
    _communities[id] = _Community(
      id,
      name.trim(),
      description,
      owner.id,
      isConfirmed ? CommunityStatus.confirmed : CommunityStatus.pending,
      createdAt: _now(),
    );
    return _communityOut(_communities[id]!);
  }

  @override
  Future<AdminCommunity> updateCommunity(
    int communityId, {
    String? name,
    String? description,
    String? ownerEmail,
    bool? isConfirmed,
  }) async {
    await _delay();
    _moderator();
    final c = _community(communityId);
    if (name != null && name.trim() != c.name) {
      _checkName(name);
      c.name = name.trim();
    }
    if (description != null) {
      c.description = description.isEmpty ? null : description;
    }
    if (ownerEmail != null) c.ownerId = _studentByEmail(ownerEmail).id;
    if (isConfirmed != null) {
      c.status = isConfirmed
          ? CommunityStatus.confirmed
          : CommunityStatus.pending;
    }
    return _communityOut(c);
  }

  @override
  Future<AdminCommunity> approveCommunity(int communityId) async {
    await _delay();
    final me = _moderator();
    final c = _pending(communityId, me);
    c
      ..status = CommunityStatus.confirmed
      ..reviewedAt = _now();
    return _communityOut(c);
  }

  @override
  Future<AdminCommunity> rejectCommunity(
    int communityId, {
    String? reason,
  }) async {
    await _delay();
    final me = _moderator();
    final c = _pending(communityId, me);
    c
      ..status = CommunityStatus.rejected
      ..rejectReason = reason
      ..reviewedAt = _now();
    return _communityOut(c);
  }

  _Community _pending(int communityId, _Student me) {
    final c = _community(communityId);
    if (c.ownerId == me.id) {
      throw const AdminException('cannot_review_own_request', statusCode: 403);
    }
    if (c.status != CommunityStatus.pending) {
      throw const AdminException('community_not_pending', statusCode: 409);
    }
    return c;
  }

  _Community _community(int id) =>
      _communities[id] ??
      (throw const AdminException('community_not_found', statusCode: 404));

  _Student _studentByEmail(String email) {
    final key = email.trim().toLowerCase();
    return _students.values.firstWhere(
      (s) => s.email == key,
      orElse: () =>
          throw const AdminException('student_not_found', statusCode: 404),
    );
  }

  void _checkName(String name) {
    final clean = name.trim().toLowerCase();
    if (_communities.values.any((c) => c.name.toLowerCase() == clean)) {
      throw const AdminException('community_name_taken', statusCode: 409);
    }
  }

  // ---------- events ----------

  @override
  Future<List<AdminEvent>> events({int? communityId}) async {
    await _delay();
    final me = _me;
    return [
      for (final e in _events.values)
        if (_manages(me, e.communityId) &&
            (communityId == null || e.communityId == communityId))
          _out(e),
    ]..sort((a, b) => b.startsAt.compareTo(a.startsAt));
  }

  @override
  Future<int> publishEvent(int communityId, EventDraft draft) async {
    await _delay();
    final me = _me;
    final c = _communities[communityId];
    if (c == null) {
      throw const AdminException('community_not_found', statusCode: 404);
    }
    if (c.ownerId != me.id || c.status != CommunityStatus.confirmed) {
      throw const AdminException('not_a_confirmed_admin', statusCode: 403);
    }
    _checkTimes(draft, deadlineMoved: true, startMoved: false);
    final id = _nextId++;
    _events[id] = _Event(id, communityId)..apply(draft, _now());
    for (var i = 0; i < c.subscribers; i++) {
      _push('event_published', _events[id]!, _students[1 + i % 5]!);
    }
    return id;
  }

  @override
  Future<EventUpdate> updateEvent(AdminEvent original, EventDraft draft) async {
    await _delay();
    final e = _event(original.id);
    if (e.cancelled) {
      throw const AdminException('event_cancelled', statusCode: 409);
    }
    final now = _now();
    final startMoved = draft.startsAt != e.startsAt;
    final endMoved = draft.endsAt != null && draft.endsAt != e.endsAt;
    if (!now.isBefore(e.endsAt) && (startMoved || endMoved)) {
      throw const AdminException('event_already_finished', statusCode: 409);
    }
    _checkTimes(
      draft,
      deadlineMoved: draft.registrationDeadline != e.registrationDeadline,
      startMoved: startMoved,
    );
    final confirmed = _of(e.id, AdminRegistrationStatus.confirmed);
    if (draft.participantLimit < confirmed.length) {
      throw const AdminException('limit_below_confirmed', statusCode: 409);
    }
    final duration = e.endsAt.difference(e.startsAt);
    if (startMoved) e.previousStartsAt = e.startsAt;
    e.apply(
      draft,
      e.createdAt,
      endsAt:
          draft.endsAt ??
          (startMoved ? draft.startsAt.add(duration) : e.endsAt),
    );
    var promoted = 0;
    final waiting = _of(e.id, AdminRegistrationStatus.waitingList);
    for (final r in waiting.take(e.limit - confirmed.length)) {
      r.status = AdminRegistrationStatus.confirmed;
      promoted++;
    }
    final registered = _registrations
        .where(
          (r) =>
              r.eventId == e.id &&
              r.status != AdminRegistrationStatus.cancelled,
        )
        .length;
    return EventUpdate(
      event: _out(e),
      promoted: promoted,
      rescheduledNotified: startMoved ? registered : 0,
    );
  }

  void _checkTimes(
    EventDraft draft, {
    required bool deadlineMoved,
    required bool startMoved,
  }) {
    final now = _now();
    if (deadlineMoved && !draft.registrationDeadline.isAfter(now)) {
      throw const AdminException('deadline_in_the_past', statusCode: 422);
    }
    if (startMoved && !draft.startsAt.isAfter(now)) {
      throw const AdminException('start_in_the_past', statusCode: 422);
    }
    if (draft.registrationDeadline.isAfter(draft.startsAt)) {
      throw const AdminException('deadline_after_event_start', statusCode: 422);
    }
    if (draft.endsAt case final end? when !end.isAfter(draft.startsAt)) {
      throw const AdminException('end_before_start', statusCode: 422);
    }
  }

  @override
  Future<({AdminEvent event, int notified})> cancelEvent(int eventId) async {
    await _delay();
    final e = _event(eventId);
    if (e.cancelled) {
      throw const AdminException('event_cancelled', statusCode: 409);
    }
    if (!_now().isBefore(e.startsAt)) {
      throw const AdminException('event_started', statusCode: 410);
    }
    e.cancelledAt = _now();
    final notified = _registrations
        .where(
          (r) =>
              r.eventId == eventId &&
              r.status != AdminRegistrationStatus.cancelled,
        )
        .length;
    return (event: _out(e), notified: notified);
  }

  @override
  Future<void> deleteEvent(int eventId) async {
    await _delay();
    _event(eventId);
    // Like the server: a registration in any status blocks the delete.
    if (_registrations.any((r) => r.eventId == eventId)) {
      throw const AdminException('event_has_registrations', statusCode: 409);
    }
    _events.remove(eventId);
  }

  @override
  Future<AdminEvent> finishEvent(int eventId) async {
    await _delay();
    final e = _event(eventId);
    final now = _now();
    if (e.cancelled) {
      throw const AdminException('event_cancelled', statusCode: 409);
    }
    if (now.isBefore(e.startsAt)) {
      throw const AdminException('event_not_started', statusCode: 409);
    }
    if (!now.isBefore(e.endsAt)) {
      throw const AdminException('event_already_finished', statusCode: 409);
    }
    e.endsAt = now;
    return _out(e);
  }

  @override
  Future<({int newRecipients, int queued})> notifyAgain(int eventId) async {
    await _delay();
    final e = _event(eventId);
    if (e.cancelled) {
      throw const AdminException('event_cancelled', statusCode: 409);
    }
    return (newRecipients: 0, queued: 0);
  }

  @override
  Future<AdminRegistrations> registrations(int eventId) async {
    await _delay();
    final e = _event(eventId);
    return AdminRegistrations(
      event: _out(e),
      items: [
        for (final r in _registrations)
          if (r.eventId == eventId) _registrationOut(r),
      ],
    );
  }

  @override
  Future<AdminFeedback> feedback(int eventId) async {
    await _delay();
    final e = _event(eventId);
    final distribution = List.filled(5, 0);
    for (final f in e.feedback) {
      distribution[f.rating - 1]++;
    }
    return AdminFeedback(
      count: e.feedback.length,
      averageRating: _average(e),
      distribution: distribution,
      items: e.feedback.reversed.toList(),
    );
  }

  @override
  Future<void> uploadPoster(
    int eventId,
    Uint8List bytes, {
    required String mime,
  }) async {
    await _delay();
    final e = _event(eventId);
    if (bytes.length > 2 * 1024 * 1024) {
      throw const AdminException('poster_too_large', statusCode: 413);
    }
    // Mock mode has no image host: the event keeps a marker only.
    e.hasPoster = true;
  }

  @override
  Future<void> deletePoster(int eventId) async {
    await _delay();
    final e = _event(eventId);
    if (!e.hasPoster) {
      throw const AdminException('poster_not_found', statusCode: 404);
    }
    e.hasPoster = false;
  }

  @override
  Future<CheckIn> checkIn(int eventId, String ticket) async {
    await _delay();
    final e = _event(eventId);
    final now = _now();
    if (e.cancelled) {
      throw const AdminException('event_cancelled', statusCode: 409);
    }
    final r = _ticket(ticket.trim());
    if (r == null) {
      throw const AdminException('invalid_ticket', statusCode: 422);
    }
    if (r.eventId != eventId) {
      throw const AdminException('ticket_other_event', statusCode: 409);
    }
    final opens = e.startsAt.subtract(const Duration(hours: 3));
    if (now.isBefore(opens)) {
      throw AdminException(
        'check_in_not_open',
        statusCode: 409,
        opensAt: opens,
      );
    }
    if (!now.isBefore(e.endsAt.add(const Duration(hours: 2)))) {
      throw const AdminException('check_in_closed', statusCode: 410);
    }
    final student = _students[r.studentId]!;
    if (r.status != AdminRegistrationStatus.confirmed) {
      throw const AdminException('ticket_not_confirmed', statusCode: 409);
    }
    if (r.checkedInAt case final at?) {
      throw AdminException(
        'already_checked_in',
        statusCode: 409,
        studentName: student.fullName,
        checkedInAt: at,
      );
    }
    r.checkedInAt = now;
    return CheckIn(
      registrationId: r.id,
      fullName: student.fullName,
      email: student.email,
      checkedInAt: now,
      attendedCount: _attended(e.id),
      confirmedCount: _of(e.id, AdminRegistrationStatus.confirmed).length,
    );
  }

  _Registration? _ticket(String ticket) {
    final qr = RegExp(r'^QATYS-T1\.(\d+)\.').firstMatch(ticket);
    if (qr != null) {
      final id = int.parse(qr.group(1)!);
      return _registrations.where((r) => r.id == id).firstOrNull;
    }
    final code = ticket.toUpperCase();
    return _registrations.where((r) => r.code == code).firstOrNull;
  }

  // ---------- reports and pushes ----------

  @override
  Future<Analytics> analytics() async {
    await _delay();
    final me = _me;
    final now = _now();
    final started = [
      for (final e in _events.values)
        if (_manages(me, e.communityId) &&
            !e.cancelled &&
            !now.isBefore(e.startsAt))
          e,
    ]..sort((a, b) => b.startsAt.compareTo(a.startsAt));

    AnalyticsSummary summary(List<_Event> events) {
      final finished = events.where((e) => !now.isBefore(e.endsAt)).toList();
      final registered = finished.fold(
        0,
        (n, e) => n + _of(e.id, AdminRegistrationStatus.confirmed).length,
      );
      final attended = finished.fold(0, (n, e) => n + _attended(e.id));
      final ratings = [
        for (final e in events)
          for (final f in e.feedback) f.rating,
      ];
      return AnalyticsSummary(
        events: events.length,
        finishedEvents: finished.length,
        registered: registered,
        attended: attended,
        noShow: registered - attended,
        noShowRate: registered == 0
            ? null
            : (registered - attended) * 100 / registered,
        attendanceRate: registered == 0 ? null : attended * 100 / registered,
        feedbackCount: ratings.length,
        averageRating: ratings.isEmpty
            ? null
            : ratings.reduce((a, b) => a + b) / ratings.length,
      );
    }

    final byCommunity = <int, List<_Event>>{};
    for (final e in started) {
      byCommunity.putIfAbsent(e.communityId, () => []).add(e);
    }
    return Analytics(
      totals: summary(started),
      communities: [
        for (final MapEntry(:key, :value) in byCommunity.entries)
          AnalyticsCommunity(
            communityId: key,
            communityName: _communities[key]!.name,
            summary: summary(value),
          ),
      ],
      events: [
        for (final e in started)
          () {
            final finished = !now.isBefore(e.endsAt);
            final registered = _of(
              e.id,
              AdminRegistrationStatus.confirmed,
            ).length;
            final attended = _attended(e.id);
            return AnalyticsEvent(
              eventId: e.id,
              title: e.title,
              communityName: _communities[e.communityId]!.name,
              startsAt: e.startsAt,
              finished: finished,
              registered: registered,
              attended: attended,
              noShow: finished ? registered - attended : null,
              noShowRate: finished && registered > 0
                  ? (registered - attended) * 100 / registered
                  : null,
              feedbackCount: e.feedback.length,
              averageRating: _average(e),
            );
          }(),
      ],
    );
  }

  @override
  Future<List<AdminNotification>> notifications({int? eventId}) async {
    await _delay();
    _me;
    return _log.reversed.toList();
  }

  @override
  Future<PushTestResult> pushTest() async {
    await _delay();
    _me;
    return const PushTestResult(
      fcmConfigured: false,
      devices: 0,
      sent: 0,
      failed: 0,
      removed: 0,
    );
  }

  // ---------- students ----------

  @override
  Future<List<AdminStudent>> students({String? query}) async {
    await _delay();
    _moderator();
    final q = query?.trim().toLowerCase() ?? '';
    return [
      for (final s in _students.values)
        if (q.isEmpty ||
            s.email.contains(q) ||
            s.fullName.toLowerCase().contains(q))
          AdminStudent(
            id: s.id,
            email: s.email,
            fullName: s.fullName,
            enrolledYear: s.id == moderatorId ? 2020 : 2024,
            isModerator: s.isModerator,
            isLocked: s.isLocked,
            subscriptions: s.id == moderatorId ? 0 : 2,
            activeRegistrations: _registrations
                .where(
                  (r) =>
                      r.studentId == s.id &&
                      r.status != AdminRegistrationStatus.cancelled,
                )
                .length,
            devices: s.id == 1 ? 1 : 0,
            ownedCommunities: _communities.values
                .where((c) => c.ownerId == s.id)
                .length,
          ),
    ];
  }

  @override
  Future<void> setModerator(int studentId, {required bool isModerator}) async {
    await _delay();
    final me = _moderator();
    final student =
        _students[studentId] ??
        (throw const AdminException('student_not_found', statusCode: 404));
    if (student.id == me.id && !isModerator) {
      throw const AdminException('cannot_change_own_role', statusCode: 409);
    }
    student.isModerator = isModerator;
  }

  @override
  Future<void> unlockStudent(int studentId) async {
    await _delay();
    _moderator();
    final student =
        _students[studentId] ??
        (throw const AdminException('student_not_found', statusCode: 404));
    student.isLocked = false;
  }

  // ---------- output ----------

  List<_Registration> _of(int eventId, AdminRegistrationStatus status) => [
    for (final r in _registrations)
      if (r.eventId == eventId && r.status == status) r,
  ];

  int _attended(int eventId) => _registrations
      .where(
        (r) =>
            r.eventId == eventId &&
            r.status == AdminRegistrationStatus.confirmed &&
            r.checkedInAt != null,
      )
      .length;

  double? _average(_Event e) => e.feedback.isEmpty
      ? null
      : e.feedback.fold(0, (n, f) => n + f.rating) / e.feedback.length;

  AdminCommunity _communityOut(_Community c) {
    final owner = _students[c.ownerId]!;
    final now = _now();
    final events = _events.values.where((e) => e.communityId == c.id);
    return AdminCommunity(
      id: c.id,
      name: c.name,
      description: c.description,
      isConfirmed: c.status == CommunityStatus.confirmed,
      status: c.status,
      rejectReason: c.rejectReason,
      reviewedAt: c.reviewedAt,
      owner: AdminPerson(
        id: owner.id,
        email: owner.email,
        fullName: owner.fullName,
      ),
      subscriberCount: c.subscribers,
      publishedEvents: events.where((e) => !e.cancelled).length,
      openEvents: events
          .where((e) => !e.cancelled && now.isBefore(e.registrationDeadline))
          .length,
      createdAt: c.createdAt,
    );
  }

  AdminEvent _out(_Event e) {
    final now = _now();
    final state = e.cancelled
        ? AdminEventState.cancelled
        : !now.isBefore(e.endsAt)
        ? AdminEventState.finished
        : !now.isBefore(e.startsAt)
        ? AdminEventState.live
        : !now.isBefore(e.registrationDeadline)
        ? AdminEventState.closed
        : AdminEventState.open;
    return AdminEvent(
      id: e.id,
      communityId: e.communityId,
      communityName: _communities[e.communityId]!.name,
      title: e.title,
      description: e.description,
      location: e.location,
      startsAt: e.startsAt,
      registrationDeadline: e.registrationDeadline,
      endsAt: e.endsAt,
      participantLimit: e.limit,
      state: state,
      previousStartsAt: e.previousStartsAt,
      cancelledAt: e.cancelledAt,
      posterUrl: null,
      attendedCount: _attended(e.id),
      feedbackCount: e.feedback.length,
      averageRating: _average(e),
      confirmedCount: _of(e.id, AdminRegistrationStatus.confirmed).length,
      waitingCount: _of(e.id, AdminRegistrationStatus.waitingList).length,
      notifiedCount: _log.where((n) => n.eventTitle == e.title).length,
      sentCount: _log
          .where((n) => n.eventTitle == e.title && n.sentAt != null)
          .length,
      createdAt: e.createdAt,
    );
  }

  AdminRegistration _registrationOut(_Registration r) {
    final s = _students[r.studentId]!;
    final waiting = _of(r.eventId, AdminRegistrationStatus.waitingList);
    return AdminRegistration(
      id: r.id,
      student: AdminPerson(id: s.id, email: s.email, fullName: s.fullName),
      status: r.status,
      position: r.status == AdminRegistrationStatus.waitingList
          ? waiting.indexOf(r) + 1
          : null,
      checkedInAt: r.checkedInAt,
      createdAt: r.createdAt,
    );
  }

  void _push(String kind, _Event e, _Student to) => _log.add(
    AdminNotification(
      id: _nextId++,
      kind: kind,
      eventTitle: e.title,
      communityName: _communities[e.communityId]!.name,
      studentName: to.fullName,
      studentEmail: to.email,
      devices: to.id == 1 ? 1 : 0,
      createdAt: _now(),
      sentAt: to.id == 1 ? _now() : null,
      isRead: false,
    ),
  );

  // ---------- seed ----------

  void _seed() {
    final now = _now();
    DateTime day(int days, int hour) {
      final d = now.add(Duration(days: days));
      return DateTime(d.year, d.month, d.day, hour);
    }

    for (final s in MockAuthRepository.students) {
      _students[s.id] = _Student(
        s.id,
        s.email,
        s.fullName,
        isModerator: s.id == moderatorId,
      );
    }
    final created = now.subtract(const Duration(days: 40));
    void community(int id, String name, String d, int owner, int followers) =>
        _communities[id] = _Community(
          id,
          name,
          d,
          owner,
          id == 3 ? CommunityStatus.pending : CommunityStatus.confirmed,
          createdAt: created,
        )..subscribers = followers;
    community(
      1,
      'IT Club',
      'Programming contests, hackathons and workshops',
      6,
      5,
    );
    community(2, 'Career Center', 'Internships, job fairs, CV clinics', 6, 5);
    community(3, 'Debate Society', 'Weekly debates and tournaments', 2, 2);
    community(
      4,
      'Sports Club',
      'Futsal, volleyball and the running club',
      6,
      2,
    );
    community(5, 'Volunteer Hub', 'Charity drives and campus clean-ups', 6, 1);

    _Event event(
      int id,
      int communityId,
      String title,
      String location,
      DateTime starts,
      DateTime deadline,
      int limit, {
      Duration length = const Duration(hours: 2),
    }) => _events[id] = _Event(id, communityId)
      ..title = title
      ..location = location
      ..startsAt = starts
      ..registrationDeadline = deadline
      ..endsAt = starts.add(length)
      ..limit = limit
      ..createdAt = created;

    event(
      1,
      1,
      'Autumn Hackathon 2026',
      'Block C, room 301',
      day(14, 10),
      day(10, 23),
      30,
    ).description = '24-hour team hackathon. Teams of 3 to 4.';
    event(2, 2, 'IT Job Fair', 'Main hall', day(7, 11), day(5, 18), 200);
    event(
      3,
      1,
      'Flutter workshop',
      'Block C, room 204',
      day(2, 15),
      now.add(const Duration(hours: 20)),
      5,
    );
    // Going on right now: the door scanner has something to accept.
    event(
      4,
      4,
      'Futsal cup',
      'Sports hall',
      now.subtract(const Duration(minutes: 30)),
      now.subtract(const Duration(days: 1)),
      12,
      length: const Duration(hours: 3),
    );
    // Already over, with check-ins and ratings for Analytics.
    event(
      5,
      1,
      'Python meetup',
      'Block B, room 112',
      day(-6, 18),
      day(-7, 18),
      20,
    );
    event(
      6,
      5,
      'Campus clean-up',
      'Main entrance',
      day(4, 10),
      day(3, 18),
      40,
    ).cancelledAt = now.subtract(
      const Duration(days: 1),
    );

    var code = 0;
    void register(
      int eventId,
      int studentId, {
      AdminRegistrationStatus status = AdminRegistrationStatus.confirmed,
      bool checkedIn = false,
    }) {
      final id = 1000 + _registrations.length;
      _registrations.add(
        _Registration(
          id,
          eventId,
          studentId,
          'QTS${(++code).toString().padLeft(3, '0')}',
          status,
          createdAt: created,
        )..checkedInAt = checkedIn ? _events[eventId]!.startsAt : null,
      );
    }

    for (final s in [1, 2, 3]) {
      register(1, s);
    }
    register(2, 1);
    for (final s in [1, 2, 3, 4]) {
      register(3, s);
    }
    for (final s in [1, 2, 3, 4, 5]) {
      register(4, s, checkedIn: s == 2);
    }
    for (final s in [1, 2, 3, 4, 5]) {
      register(5, s, checkedIn: s != 4);
    }
    register(6, 1);
    _events[5]!.feedback.addAll([
      AdminFeedbackItem(
        rating: 5,
        comment: 'Great talks, more of these please',
        createdAt: day(-6, 21),
      ),
      AdminFeedbackItem(rating: 4, comment: null, createdAt: day(-6, 22)),
      AdminFeedbackItem(
        rating: 4,
        comment: 'The room was too small',
        createdAt: day(-5, 9),
      ),
    ]);
    for (final s in [1, 2, 3, 4, 5]) {
      _push('event_published', _events[1]!, _students[s]!);
    }
  }
}

class _Student {
  _Student(this.id, this.email, this.fullName, {required this.isModerator});

  final int id;
  final String email;
  final String fullName;
  bool isModerator;
  bool isLocked = false;
}

class _Community {
  _Community(
    this.id,
    this.name,
    this.description,
    this.ownerId,
    this.status, {
    required this.createdAt,
  });

  final int id;
  String name;
  String? description;
  int ownerId;
  CommunityStatus status;
  String? rejectReason;
  DateTime? reviewedAt;
  int subscribers = 0;
  final DateTime createdAt;
}

class _Event {
  _Event(this.id, this.communityId);

  final int id;
  final int communityId;
  String title = '';
  String? description;
  String? location;
  late DateTime startsAt;
  late DateTime registrationDeadline;
  late DateTime endsAt;
  late DateTime createdAt;
  int limit = 1;
  DateTime? previousStartsAt;
  DateTime? cancelledAt;
  bool hasPoster = false;
  final List<AdminFeedbackItem> feedback = [];

  bool get cancelled => cancelledAt != null;

  void apply(EventDraft draft, DateTime created, {DateTime? endsAt}) {
    title = draft.title;
    description = draft.description;
    location = draft.location;
    startsAt = draft.startsAt;
    registrationDeadline = draft.registrationDeadline;
    this.endsAt =
        endsAt ?? draft.endsAt ?? draft.startsAt.add(const Duration(hours: 2));
    limit = draft.participantLimit;
    createdAt = created;
  }
}

class _Registration {
  _Registration(
    this.id,
    this.eventId,
    this.studentId,
    this.code,
    this.status, {
    required this.createdAt,
  });

  final int id;
  final int eventId;
  final int studentId;
  final String code;
  AdminRegistrationStatus status;
  DateTime? checkedInAt;
  final DateTime createdAt;
}
