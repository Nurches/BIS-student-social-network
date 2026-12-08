import '../../../core/network/api_exception.dart';
import '../../community/domain/community.dart';
import '../../community/domain/community_repository.dart';
import '../../inbox/domain/app_notification.dart';
import '../../inbox/domain/notification_repository.dart';
import '../../search/domain/search_repository.dart';
import '../domain/event.dart';
import '../domain/event_repository.dart';
import '../domain/feedback_result.dart';
import '../domain/registration_result.dart';
import '../domain/ticket.dart';

/// The in-memory server of mock mode. It behaves like docs/api.md: it owns
/// `freePlaces`, enforces the limit and the deadline, keeps a waiting list,
/// the student's subscriptions and inbox. Data mirrors the seed in
/// server/seed.py, seen by student 1, plus events that cover every demo
/// scenario. Dates are relative to the moment the repository is created, so
/// the demo never goes stale.
class MockEventRepository
    implements
        EventRepository,
        CommunityRepository,
        NotificationRepository,
        SearchRepository {
  MockEventRepository({
    DateTime Function()? clock,
    this.latency = const Duration(milliseconds: 400),
  }) : _now = clock ?? DateTime.now {
    _seed();
  }

  final DateTime Function() _now;

  /// Simulated network delay, so loading states are visible in the demo.
  final Duration latency;

  final Map<int, _MockEvent> _events = {};
  final Map<int, _MockCommunity> _communities = {};

  /// Communities student 1 follows; the feed shows only their events.
  final Set<int> _subscribed = {1, 2};
  final List<AppNotification> _inbox = [];

  /// Communities student 1 asked for (Week 12), newest last.
  final List<CommunityRequest> _requests = [];
  static const pendingLimit = 3;
  int _nextId = 100;

  @override
  Future<FeedPage> fetchFeed({int limit = 20, String? cursor}) async {
    await _delay();
    final now = _now();
    final visible =
        _events.values
            .where(
              (e) =>
                  _subscribed.contains(e.community.id) &&
                  !e.cancelled &&
                  now.isBefore(e.registrationDeadline),
            )
            .toList()
          ..sort(
            (a, b) => a.registrationDeadline.compareTo(b.registrationDeadline),
          );

    final start = int.tryParse(cursor ?? '') ?? 0;
    final end = (start + limit).clamp(0, visible.length);
    return FeedPage(
      items: [for (final e in visible.sublist(start, end)) e.toEvent()],
      nextCursor: end < visible.length ? '$end' : null,
    );
  }

  @override
  Future<List<Event>> fetchAnnouncements() async {
    await _delay();
    final now = _now();
    return [
      for (final e in _events.values)
        if (!e.cancelled &&
            (_communities[e.community.id]?.confirmed ?? false) &&
            now.isBefore(e.registrationDeadline))
          e.toEvent(),
    ]..sort((a, b) => a.registrationDeadline.compareTo(b.registrationDeadline));
  }

  @override
  Future<Event> fetchEvent(int id) async {
    await _delay();
    return _find(id).toEvent();
  }

  @override
  Future<RegistrationResult> register(int eventId) async {
    await _delay();
    final event = _find(eventId);

    if (event.cancelled) return const RegistrationEventCancelled();
    if (!_now().isBefore(event.registrationDeadline)) {
      return const RegistrationClosed();
    }
    if (event.myState != RegistrationState.none) {
      return const RegistrationAlreadyExists();
    }
    if (event.confirmed >= event.participantLimit) {
      event
        ..waiting += 1
        ..myState = RegistrationState.waitingList
        ..myPosition = event.waiting;
      return RegistrationWaitListed(position: event.waiting);
    }
    event
      ..confirmed += 1
      ..myState = RegistrationState.registered;
    return const RegistrationConfirmed();
  }

  @override
  Future<CancelResult> cancelRegistration(int eventId) async {
    await _delay();
    final event = _find(eventId);

    if (event.cancelled) return const CancelEventCancelled();
    if (event.myState == RegistrationState.none) {
      return const CancelNotRegistered();
    }
    if (event.checkedInAt != null) return const CancelAlreadyCheckedIn();
    if (!_now().isBefore(event.startsAt)) return const CancelEventStarted();

    switch (event.myState) {
      case RegistrationState.none:
        break;
      case RegistrationState.waitingList:
        event.waiting -= 1;
      case RegistrationState.registered:
        event.confirmed -= 1;
        // The server promotes the oldest waiting-list entry in the same
        // transaction (docs/api.md, DELETE /events/{id}/registrations).
        if (event.waiting > 0) {
          event
            ..waiting -= 1
            ..confirmed += 1;
        }
    }
    event
      ..myState = RegistrationState.none
      ..myPosition = null;
    return const CancelSucceeded();
  }

  @override
  Future<List<Event>> fetchMyEvents() async {
    await _delay();
    return [
      for (final e in _events.values)
        if (e.myState != RegistrationState.none) e.toEvent(),
    ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
  }

  @override
  Future<TicketResult> fetchTicket(int eventId) async {
    await _delay();
    final event = _find(eventId);
    if (event.myState == RegistrationState.none) {
      return const TicketNotRegistered();
    }
    if (event.cancelled) return const TicketEventCancelled();
    if (event.myState == RegistrationState.waitingList) {
      return const TicketWaitingList();
    }
    return TicketReady(
      Ticket(
        eventId: eventId,
        registrationId: 1000 + eventId,
        code: _mockCode(eventId),
        qr: 'QATYS-T1.${1000 + eventId}.mock-ticket-not-valid',
        checkedInAt: event.checkedInAt,
        checkInOpensAt: event.startsAt.subtract(const Duration(hours: 3)),
        checkInClosesAt: event.endsAt.add(const Duration(hours: 2)),
      ),
    );
  }

  @override
  Future<FeedbackResult> sendFeedback(
    int eventId, {
    required int rating,
    String? comment,
  }) async {
    await _delay();
    final event = _find(eventId);
    if (event.cancelled) return const FeedbackEventCancelled();
    if (event.checkedInAt == null) return const FeedbackNotCheckedIn();
    if (_now().isBefore(event.endsAt)) return const FeedbackTooEarly();
    if (event.myRating != null) return const FeedbackAlreadySent();
    event.myRating = rating;
    return FeedbackSent(rating);
  }

  static String _mockCode(int eventId) {
    const alphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
    // A stable fake code per event (mock mode only; the server signs real ones).
    var n = (eventId * 2654435761 + 97) % 887503681;
    final chars = <String>[];
    for (var i = 0; i < 6; i++) {
      chars.add(alphabet[n % alphabet.length]);
      n ~/= alphabet.length;
    }
    return chars.join();
  }

  // ---------- SearchRepository ----------

  /// Like `GET /search`: every word, in any letter case, in some field;
  /// confirmed communities only, events not cancelled and not ended; open
  /// events first, at most 20 of each.
  @override
  Future<SearchResults> search(String query) async {
    await _delay();
    final words = query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(5)
        .toList();
    if (words.isEmpty) return SearchResults.empty;
    bool matches(List<String> fields) {
      final lower = [for (final f in fields) f.toLowerCase()];
      return words.every((w) => lower.any((f) => f.contains(w)));
    }

    final now = _now();
    final first = words.first;
    final communities =
        [
          for (final c in _communities.values)
            if (c.confirmed && matches([c.name, c.description]))
              _toCommunity(c, now),
        ]..sort((a, b) {
          final byPrefix =
              _startsWith(b.name, first) - _startsWith(a.name, first);
          return byPrefix != 0 ? byPrefix : a.name.compareTo(b.name);
        });
    final events =
        [
          for (final e in _events.values)
            if (!e.cancelled &&
                (_communities[e.community.id]?.confirmed ?? false) &&
                now.isBefore(e.endsAt) &&
                matches([e.title, e.description, e.location, e.community.name]))
              e.toEvent(),
        ]..sort((a, b) {
          final byOpen =
              (a.isDeadlinePassed(now) ? 1 : 0) -
              (b.isDeadlinePassed(now) ? 1 : 0);
          return byOpen != 0
              ? byOpen
              : a.registrationDeadline.compareTo(b.registrationDeadline);
        });
    return SearchResults(
      communities: communities.take(20).toList(),
      events: events.take(20).toList(),
    );
  }

  static int _startsWith(String name, String word) =>
      name.toLowerCase().startsWith(word) ? 1 : 0;

  // ---------- CommunityRepository ----------

  @override
  Future<List<Community>> fetchCommunities() async {
    await _delay();
    final now = _now();
    return [
      for (final c in _communities.values)
        // Like the server: another student's request is not listed.
        if (c.confirmed || c.mine) _toCommunity(c, now),
    ]..sort((a, b) => a.name.compareTo(b.name));
  }

  Community _toCommunity(_MockCommunity c, DateTime now) => Community(
    id: c.id,
    name: c.name,
    description: c.description,
    isConfirmed: c.confirmed,
    status: c.confirmed ? CommunityStatus.confirmed : CommunityStatus.pending,
    isMine: c.mine,
    subscriberCount: c.otherFollowers + (_subscribed.contains(c.id) ? 1 : 0),
    upcomingEvents: _events.values
        .where(
          (e) =>
              e.community.id == c.id &&
              !e.cancelled &&
              now.isBefore(e.registrationDeadline),
        )
        .length,
    isSubscribed: _subscribed.contains(c.id),
  );

  @override
  Future<void> setSubscribed(
    int communityId, {
    required bool subscribed,
  }) async {
    await _delay();
    final community = _communities[communityId];
    if (community == null || (subscribed && !community.confirmed)) {
      throw NotFoundException('Community $communityId not found');
    }
    subscribed ? _subscribed.add(communityId) : _subscribed.remove(communityId);
  }

  @override
  Future<List<Event>> fetchCommunityEvents(int communityId) async {
    await _delay();
    if (!_communities.containsKey(communityId)) {
      throw NotFoundException('Community $communityId not found');
    }
    final now = _now();
    return [
      for (final e in _events.values)
        if (e.community.id == communityId &&
            !e.cancelled &&
            now.isBefore(e.registrationDeadline))
          e.toEvent(),
    ]..sort((a, b) => a.registrationDeadline.compareTo(b.registrationDeadline));
  }

  @override
  Future<CommunityRequestResult> requestCommunity({
    required String name,
    String? description,
  }) async {
    await _delay();
    final clean = name.trim();
    final taken = _communities.values.any(
      (c) => c.name.toLowerCase() == clean.toLowerCase(),
    );
    if (taken) return const CommunityNameTaken();
    final pending = _requests
        .where((r) => r.status == CommunityStatus.pending)
        .length;
    if (pending >= pendingLimit) return const CommunityRequestLimitReached();

    final id = _nextId++;
    final request = CommunityRequest(
      id: id,
      name: clean,
      description: description?.trim() ?? '',
      status: CommunityStatus.pending,
      createdAt: _now(),
    );
    _requests.add(request);
    _communities[id] = _MockCommunity(
      id,
      clean,
      request.description,
      confirmed: false,
      mine: true,
    );
    return CommunityRequestSent(request);
  }

  @override
  Future<CommunityRequests> fetchMyRequests() async {
    await _delay();
    return CommunityRequests(
      items: _requests.reversed.toList(),
      pendingLimit: pendingLimit,
    );
  }

  // ---------- NotificationRepository ----------

  @override
  Future<Inbox> fetchInbox() async {
    await _delay();
    final items = [..._inbox]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return Inbox(
      items: items,
      unreadCount: items.where((n) => !n.isRead).length,
    );
  }

  @override
  Future<void> markAllRead() async {
    await _delay();
    for (var i = 0; i < _inbox.length; i++) {
      _inbox[i] = _inbox[i].read();
    }
  }

  /// Demo and test hook: another student takes a place, e.g. to show the
  /// race on the last place (brief, section 9).
  void takePlaceByAnotherStudent(int eventId) {
    final event = _find(eventId);
    if (event.confirmed < event.participantLimit) {
      event.confirmed += 1;
    } else {
      event.waiting += 1;
    }
  }

  /// Demo and test hook: the Student Union approves request [communityId];
  /// the student gets the `community_approved` notification.
  void approveRequest(int communityId) {
    final i = _requests.indexWhere((r) => r.id == communityId);
    if (i < 0) return;
    final r = _requests[i];
    _requests[i] = CommunityRequest(
      id: r.id,
      name: r.name,
      description: r.description,
      status: CommunityStatus.confirmed,
      createdAt: r.createdAt,
      reviewedAt: _now(),
    );
    _communities[r.id] = _MockCommunity(
      r.id,
      r.name,
      r.description,
      mine: true,
    );
    _notify(
      NotificationKind.communityApproved,
      communityId: r.id,
      communityName: r.name,
    );
  }

  /// Demo and test hook: a moderator rejects request [communityId].
  void rejectRequest(int communityId, String? reason) {
    final i = _requests.indexWhere((r) => r.id == communityId);
    if (i < 0) return;
    final r = _requests[i];
    _requests[i] = CommunityRequest(
      id: r.id,
      name: r.name,
      description: r.description,
      status: CommunityStatus.rejected,
      createdAt: r.createdAt,
      rejectReason: reason,
      reviewedAt: _now(),
    );
    _communities.remove(r.id);
  }

  /// Demo and test hook: the organiser cancels event [eventId]; a
  /// registered student gets the `event_cancelled` notification.
  void cancelByOrganiser(int eventId) {
    final event = _find(eventId)
      ..cancelled = true
      ..cancelledAt = _now();
    if (event.myState != RegistrationState.none) {
      _notify(NotificationKind.eventCancelled, event: event);
    }
  }

  /// Demo and test hook (Week 13): the owner uploads a poster in /admin.
  void setPoster(int eventId, String? path) {
    _find(eventId).posterUrl = path;
  }

  /// Demo and test hook (Week 13): the organiser scans the student's ticket.
  void checkInByOrganiser(int eventId) {
    _find(eventId).checkedInAt = _now();
  }

  /// Demo and test hook (Week 13): "Finish now" in /admin; feedback opens.
  void finishByOrganiser(int eventId) {
    final event = _find(eventId);
    final now = _now();
    if (event.startsAt.isAfter(now)) {
      event.startsAt = now.subtract(const Duration(hours: 1));
    }
    event.endsAt = now;
  }

  /// Demo and test hook: the organiser moves event [eventId] to [startsAt].
  void rescheduleByOrganiser(int eventId, DateTime startsAt) {
    final event = _find(eventId);
    event
      ..previousStartsAt = event.startsAt
      ..startsAt = startsAt;
    if (event.myState != RegistrationState.none) {
      _notify(NotificationKind.eventRescheduled, event: event);
    }
  }

  void _notify(
    NotificationKind kind, {
    _MockEvent? event,
    int? communityId,
    String? communityName,
  }) {
    _inbox.add(
      AppNotification(
        id: _nextId++,
        kind: kind,
        eventId: event?.id,
        eventTitle: event?.title,
        communityId: event?.community.id ?? communityId,
        communityName: event?.community.name ?? communityName ?? '',
        startsAt: event?.startsAt,
        previousStartsAt: event?.previousStartsAt,
        createdAt: _now(),
        isRead: false,
      ),
    );
  }

  _MockEvent _find(int id) =>
      _events[id] ?? (throw NotFoundException('Event $id not found'));

  Future<void> _delay() => Future<void>.delayed(latency);

  void _seed() {
    final now = _now();
    const itClub = (id: 1, name: 'IT Club');
    const careerCenter = (id: 2, name: 'Career Center');
    const sportsClub = (id: 4, name: 'Sports Club');
    const volunteerHub = (id: 5, name: 'Volunteer Hub');

    for (final community in [
      _MockCommunity(
        1,
        'IT Club',
        'Programming contests, hackathons and workshops',
        otherFollowers: 41,
      ),
      _MockCommunity(
        2,
        'Career Center',
        'Internships, job fairs, CV clinics',
        otherFollowers: 87,
      ),
      _MockCommunity(
        3,
        'Debate Society',
        'Weekly debates and tournaments',
        confirmed: false,
        otherFollowers: 12,
      ),
      _MockCommunity(
        4,
        'Sports Club',
        'Futsal, volleyball and the KBTU running club',
        otherFollowers: 56,
      ),
      _MockCommunity(
        5,
        'Volunteer Hub',
        'Charity drives, campus clean-ups and mentoring',
        otherFollowers: 23,
      ),
    ]) {
      _communities[community.id] = community;
    }

    for (final event in [
      _MockEvent(
        id: 1,
        community: itClub,
        title: 'Autumn Hackathon 2026',
        description: '24-hour team hackathon',
        location: 'Block C, room 301',
        startsAt: now.add(const Duration(days: 14)),
        registrationDeadline: now.add(const Duration(days: 10)),
        participantLimit: 30,
        confirmed: 3,
      ),
      _MockEvent(
        id: 2,
        community: careerCenter,
        title: 'IT Career Day',
        description: 'Meeting with 12 companies',
        location: 'Main hall',
        startsAt: now.add(const Duration(days: 7)),
        registrationDeadline: now.add(const Duration(days: 5)),
        participantLimit: 200,
        confirmed: 1,
      ),
      // Deadline passed: hidden from the feed, but still opened from an old
      // push notification. Renders the closed state (FR-02).
      _MockEvent(
        id: 3,
        community: itClub,
        title: 'Git workshop for first-years',
        description: 'Basics of version control',
        location: 'Block A, room 105',
        startsAt: now.add(const Duration(days: 3)),
        registrationDeadline: now.subtract(const Duration(days: 1)),
        participantLimit: 25,
        confirmed: 25,
      ),
      // Full: registration lands on the waiting list (FR-03).
      _MockEvent(
        id: 5,
        community: careerCenter,
        title: 'CV clinic',
        description: 'One-to-one CV review with recruiters',
        location: 'Block B, room 210',
        startsAt: now.add(const Duration(days: 4)),
        registrationDeadline: now.add(const Duration(days: 2)),
        participantLimit: 12,
        confirmed: 12,
        waiting: 2,
      ),
      // One place left, deadline today: the race on the last place.
      _MockEvent(
        id: 6,
        community: itClub,
        title: 'Flutter workshop',
        description: 'Build and ship your first mobile app in two hours',
        location: 'Block C, room 204',
        startsAt: now.add(const Duration(days: 1)),
        registrationDeadline: now.add(const Duration(hours: 6)),
        participantLimit: 20,
        confirmed: 19,
      ),
      // Communities student 1 does not follow yet: found in Explore.
      _MockEvent(
        id: 7,
        community: sportsClub,
        title: 'Futsal cup',
        description: '5-a-side tournament between faculties. Teams of 5 to 7.',
        location: 'Sports hall',
        startsAt: now.add(const Duration(days: 8)),
        registrationDeadline: now.add(const Duration(days: 6)),
        participantLimit: 40,
        confirmed: 4,
      ),
      _MockEvent(
        id: 8,
        community: volunteerHub,
        title: 'Campus clean-up day',
        description: 'Two hours outdoors, gloves and tea provided.',
        location: 'Main entrance',
        startsAt: now.add(const Duration(days: 5)),
        registrationDeadline: now.add(const Duration(days: 3)),
        participantLimit: 25,
        confirmed: 2,
      ),
    ]) {
      _events[event.id] = event..clock = _now;
    }

    _inbox.addAll([
      AppNotification(
        id: 3,
        kind: NotificationKind.eventPublished,
        eventId: 6,
        eventTitle: 'Flutter workshop',
        communityName: itClub.name,
        createdAt: now.subtract(const Duration(hours: 2)),
        isRead: false,
      ),
      AppNotification(
        id: 2,
        kind: NotificationKind.eventPublished,
        eventId: 5,
        eventTitle: 'CV clinic',
        communityName: careerCenter.name,
        createdAt: now.subtract(const Duration(days: 1)),
        isRead: true,
      ),
      AppNotification(
        id: 1,
        kind: NotificationKind.eventPublished,
        eventId: 1,
        eventTitle: 'Autumn Hackathon 2026',
        communityName: itClub.name,
        createdAt: now.subtract(const Duration(days: 2)),
        isRead: true,
      ),
    ]);
  }
}

class _MockCommunity {
  _MockCommunity(
    this.id,
    this.name,
    this.description, {
    this.confirmed = true,
    this.otherFollowers = 0,
    this.mine = false,
  });

  final int id;
  final String name;
  final String description;
  final bool confirmed;

  /// Requested by the signed-in student.
  final bool mine;

  /// Followers other than the signed-in student.
  final int otherFollowers;
}

class _MockEvent {
  _MockEvent({
    required this.id,
    required this.community,
    required this.title,
    required this.description,
    required this.location,
    required this.startsAt,
    required this.registrationDeadline,
    required this.participantLimit,
    required this.confirmed,
    this.waiting = 0,
  });

  final int id;
  final ({int id, String name}) community;
  final String title;
  final String description;
  final String location;
  DateTime startsAt;
  final DateTime registrationDeadline;
  final int participantLimit;

  bool cancelled = false;
  DateTime? cancelledAt;
  DateTime? previousStartsAt;

  DateTime? _endsAt;
  DateTime get endsAt => _endsAt ?? startsAt.add(const Duration(hours: 2));
  set endsAt(DateTime value) => _endsAt = value;
  DateTime? checkedInAt;
  int? myRating;
  String? posterUrl;

  /// The repository's clock, so tests can move time.
  DateTime Function() clock = DateTime.now;

  int confirmed;
  int waiting;
  RegistrationState myState = RegistrationState.none;
  int? myPosition;

  Event toEvent() => Event(
    id: id,
    communityId: community.id,
    communityName: community.name,
    title: title,
    description: description,
    location: location,
    startsAt: startsAt,
    registrationDeadline: registrationDeadline,
    participantLimit: participantLimit,
    freePlaces: (participantLimit - confirmed).clamp(0, participantLimit),
    myState: myState,
    waitingPosition: myPosition,
    status: cancelled ? EventStatus.cancelled : EventStatus.published,
    previousStartsAt: previousStartsAt,
    cancelledAt: cancelledAt,
    endsAt: endsAt,
    checkedInAt: checkedInAt,
    myRating: myRating,
    posterUrl: posterUrl,
    feedbackOpen:
        checkedInAt != null &&
        !cancelled &&
        myRating == null &&
        !clock().isBefore(endsAt),
  );
}
