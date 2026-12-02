// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTagline => 'All KBTU events in one feed';

  @override
  String get errNoConnection =>
      'No connection to the server. Check the Wi-Fi login page or switch to mobile data.';

  @override
  String get errServerRetry =>
      'Something went wrong on the server. Please try again.';

  @override
  String get errServer => 'Something went wrong on the server.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get retry => 'Retry';

  @override
  String get refresh => 'Refresh';

  @override
  String get sendNow => 'Send now';

  @override
  String get open => 'Open';

  @override
  String get undo => 'Undo';

  @override
  String get newEventPush => 'New event';

  @override
  String newEventTitle(String title) {
    return 'New event: $title';
  }

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Phone language';

  @override
  String get loginWelcome => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in with your university account';

  @override
  String get fieldUniversityEmail => 'University email';

  @override
  String get fieldPassword => 'Password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get showPassword => 'Show password';

  @override
  String get enterPassword => 'Enter your password';

  @override
  String get signIn => 'Sign in';

  @override
  String get goToSignUp => 'New here? Create an account';

  @override
  String demoMode(String email, String password) {
    return 'Demo mode: $email / $password';
  }

  @override
  String get enterUniversityEmail => 'Enter your university email';

  @override
  String get useUniversityEmail => 'Use your university email (name@kbtu.kz)';

  @override
  String get loginWrong => 'Wrong email or password.';

  @override
  String get loginNotUniversity =>
      'Only university accounts (name@kbtu.kz) can sign in.';

  @override
  String loginLocked(String retry) {
    return 'Too many failed attempts. The account is locked. $retry';
  }

  @override
  String tryAgainInMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Try again in $minutes minutes.',
      one: 'Try again in 1 minute.',
    );
    return '$_temp0';
  }

  @override
  String get signUpTitle => 'Create an account';

  @override
  String get signUpIntro =>
      'Join Qatys with your KBTU email. Then follow the clubs you like and never miss a registration again.';

  @override
  String get fieldFullName => 'Full name';

  @override
  String get enterName => 'Enter your name';

  @override
  String get atLeast8 => 'At least 8 characters';

  @override
  String get repeatPassword => 'Repeat the password';

  @override
  String get passwordsDiffer => 'The passwords do not match';

  @override
  String get createAccount => 'Create account';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get passwordNote =>
      'Your password is stored only as a bcrypt hash. Five wrong passwords lock the account for 15 minutes.';

  @override
  String get regCreated => 'Your account was created. Sign in with it.';

  @override
  String get regEmailTaken =>
      'An account with this email already exists. Sign in instead.';

  @override
  String get regNotUniversity =>
      'Only university accounts (name@kbtu.kz) can sign up.';

  @override
  String get regTooShort => 'The password needs at least 8 characters.';

  @override
  String get regTooLong => 'The password is too long (at most 72 characters).';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabExplore => 'Explore';

  @override
  String get tabMyEvents => 'My events';

  @override
  String get tabProfile => 'Profile';

  @override
  String get logOut => 'Log out';

  @override
  String get statRegistered => 'Registered';

  @override
  String get statWaiting => 'Waiting list';

  @override
  String get statFollowing => 'Following';

  @override
  String get howItWorks => 'How Qatys works';

  @override
  String get aboutQatys => 'About Qatys';

  @override
  String get aboutText =>
      'All KBTU events in one feed, with a notification the moment they are published. Semester project of the course Basics of Information Systems, Fall 2026.';

  @override
  String get signOutPhone => 'Sign out of this phone';

  @override
  String get signOutPhoneHint =>
      'Removes your account, saved events and notifications from this phone.';

  @override
  String get how1 => 'Follow the clubs and offices you care about.';

  @override
  String get how2 => 'Get a notification the moment they publish an event.';

  @override
  String get how3 =>
      'Register in one tap. If it is full, join the waiting list.';

  @override
  String get how4 =>
      'Someone cancels? The first on the waiting list gets the place and a notification.';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifUnavailable => 'Not available in this build';

  @override
  String get notifOn => 'On: you get a notification for every new event';

  @override
  String get notifOff => 'Off: tap to turn on';

  @override
  String get feedServerProblem =>
      'The server had a problem. Showing the last saved events.';

  @override
  String savedEventsFrom(String date) {
    return 'Saved events from $date.';
  }

  @override
  String pendingOne(String title) {
    return '\"$title\": waiting to be sent.';
  }

  @override
  String pendingMany(int count) {
    return '$count actions waiting to be sent.';
  }

  @override
  String get feedEmptyTitle => 'No upcoming events';

  @override
  String get feedEmptyText =>
      'Events from the communities you follow appear here as soon as they are published. You get a notification too.';

  @override
  String get findCommunities => 'Find communities to follow';

  @override
  String get nothingHere => 'Nothing here';

  @override
  String get filterMineEmpty =>
      'You have not registered for any of these events yet.';

  @override
  String get filterOpenEmpty => 'Every event in your feed is full right now.';

  @override
  String get showAllEvents => 'Show all events';

  @override
  String get loadMore => 'Load more events';

  @override
  String get yourFeed => 'Your feed';

  @override
  String feedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events open for registration in communities you follow',
      one: '1 event open for registration in communities you follow',
    );
    return '$_temp0';
  }

  @override
  String get goodNight => 'Good night';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String greetingName(String hello, String name) {
    return '$hello, $name';
  }

  @override
  String greetingDate(String date) {
    return '$date · what is on at KBTU';
  }

  @override
  String get filterAll => 'All';

  @override
  String get filterOpen => 'Places left';

  @override
  String get filterMine => 'My registrations';

  @override
  String get pillCancelled => 'Cancelled';

  @override
  String get pillRegistered => 'Registered ✓';

  @override
  String get pillWaiting => 'Waiting list';

  @override
  String pillWaitingPos(int position) {
    return 'Waiting list · #$position';
  }

  @override
  String cardStarts(String date) {
    return 'Starts $date';
  }

  @override
  String cardMoved(String date) {
    return 'Moved · was $date';
  }

  @override
  String get cardCancelled => 'The organiser cancelled this event.';

  @override
  String cardRegisterBy(String date, String left) {
    return 'Register by $date ($left)';
  }

  @override
  String get cardFull => 'Full · waiting list open';

  @override
  String cardFree(int free, int limit) {
    return '$free of $limit places free';
  }

  @override
  String get leftClosed => 'closed';

  @override
  String leftDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'in $n days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String leftHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'in $n hours',
      one: 'in 1 hour',
    );
    return '$_temp0';
  }

  @override
  String leftMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'in $n minutes',
      one: 'in 1 minute',
    );
    return '$_temp0';
  }

  @override
  String get agoJustNow => 'just now';

  @override
  String agoMinutes(int n) {
    return '$n min ago';
  }

  @override
  String agoHours(int n) {
    return '$n h ago';
  }

  @override
  String get agoYesterday => 'yesterday';

  @override
  String agoDays(int n) {
    return '$n days ago';
  }

  @override
  String get eventTitle => 'Event';

  @override
  String get eventGone => 'This event is no longer published.';

  @override
  String get cancelledNotice =>
      'Cancelled by the organiser. It will not take place; nothing else to do.';

  @override
  String movedNotice(String now, String was) {
    return 'Moved to $now (was $was).';
  }

  @override
  String get factRegisterBy => 'Register by';

  @override
  String get factFreePlaces => 'Free places';

  @override
  String get freeNone => 'None — waiting list open';

  @override
  String freeOf(int free, int limit) {
    return '$free of $limit';
  }

  @override
  String get factStarts => 'Starts';

  @override
  String get factWhere => 'Where';

  @override
  String get noDescription => 'No description.';

  @override
  String posterOf(String title) {
    return 'Poster of $title';
  }

  @override
  String get eventCancelled => 'Event cancelled';

  @override
  String get eventCancelledReleased =>
      'Event cancelled · your place is released';

  @override
  String get pendingRegister => 'Registration saved offline — not sent yet.';

  @override
  String get pendingCancel => 'Cancellation saved offline — not sent yet.';

  @override
  String checkedInAt(String time) {
    return 'Checked in at $time';
  }

  @override
  String get rateEvent => 'Rate this event';

  @override
  String get yourRating => 'Your rating';

  @override
  String get notCheckedIn =>
      'You were not checked in at the door, so this event cannot be rated.';

  @override
  String get ticket => 'Ticket';

  @override
  String get cancelRegistration => 'Cancel registration';

  @override
  String get onWaitingList => 'You are on the waiting list.';

  @override
  String waitingNumber(int position) {
    return 'You are number $position on the waiting list.';
  }

  @override
  String get leaveWaiting => 'Leave waiting list';

  @override
  String get registrationClosed => 'Registration closed';

  @override
  String get joinWaiting => 'Join waiting list';

  @override
  String get register => 'Register';

  @override
  String get cancelDialogTitle => 'Cancel your registration?';

  @override
  String get cancelDialogBody =>
      'Your place goes to the next student on the waiting list.';

  @override
  String get keepPlace => 'Keep my place';

  @override
  String get msgSavedRemoved => 'Saved action removed.';

  @override
  String get msgSavedOffline =>
      'No connection to the server. Saved — it will be sent as soon as the server is reachable.';

  @override
  String get msgRegistered => 'You\'re registered.';

  @override
  String msgWaitListed(int position) {
    return 'The event is full. You are number $position on the waiting list — you get a notification if a place frees up.';
  }

  @override
  String get msgAlreadyRegistered => 'You are already registered.';

  @override
  String get msgRegClosed => 'Registration for this event is closed.';

  @override
  String get msgRegEventCancelled =>
      'The organiser cancelled this event, so registration is closed.';

  @override
  String get msgCancelled => 'Registration cancelled.';

  @override
  String get msgNotRegistered => 'You were not registered for this event.';

  @override
  String get msgEventStarted =>
      'The event has already started; it can no longer be cancelled.';

  @override
  String get msgEventCancelledReleased =>
      'The organiser cancelled the whole event; your place is released.';

  @override
  String get msgAlreadyCheckedIn =>
      'You are already checked in at this event; the place is yours.';

  @override
  String get refreshTicket => 'Refresh ticket';

  @override
  String get noTicketYet => 'No ticket yet';

  @override
  String get noTicketWaiting =>
      'You are on the waiting list. A ticket appears here as soon as a place frees up — you get a notification.';

  @override
  String get ticketCancelledText =>
      'The organiser cancelled this event. No ticket needed.';

  @override
  String get notRegistered => 'You are not registered';

  @override
  String get notRegisteredText =>
      'Register for the event first; the ticket comes with a confirmed place.';

  @override
  String get ticketNotLoaded => 'Ticket not loaded';

  @override
  String get ticketNoConnection =>
      'No connection to the server. Open the ticket once while online and it stays on this phone.';

  @override
  String get ticketServerError =>
      'Something went wrong on the server. Pull to try again.';

  @override
  String get ticketOffline => 'Offline copy — it still works at the door.';

  @override
  String get ticketQr => 'Ticket QR code';

  @override
  String get code => 'Code';

  @override
  String codeSpoken(String code) {
    return 'Code $code';
  }

  @override
  String showAtDoor(String date) {
    return 'Show this at the door. Check-in opens $date.';
  }

  @override
  String get ticketFootnote =>
      'One ticket lets one person in once. Turn the screen brightness up if the scanner does not read it.';

  @override
  String get rating1 => 'Poor';

  @override
  String get rating2 => 'Fair';

  @override
  String get rating3 => 'Good';

  @override
  String get rating4 => 'Very good';

  @override
  String get rating5 => 'Excellent';

  @override
  String get feedbackNotSent =>
      'Not sent: no connection to the server. Try again.';

  @override
  String howWas(String title) {
    return 'How was $title?';
  }

  @override
  String get feedbackAnonymous =>
      'The organiser sees your rating and comment, not your name.';

  @override
  String starTooltip(int star, String word) {
    return '$star of 5 — $word';
  }

  @override
  String get tapAStar => 'Tap a star';

  @override
  String get commentLabel => 'Comment (optional)';

  @override
  String get commentHint => 'What was good, what to improve';

  @override
  String get sendRating => 'Send rating';

  @override
  String get ratingFinal => 'A rating cannot be changed after it is sent.';

  @override
  String fbThanks(int rating, String word) {
    return 'Thank you! You rated it $rating of 5 ($word).';
  }

  @override
  String get fbNotCheckedIn =>
      'Only students checked in at the door can rate this event.';

  @override
  String get fbTooEarly => 'Rating opens when the event ends.';

  @override
  String get fbAlready => 'You have already rated this event.';

  @override
  String get fbCancelled => 'The event was cancelled, so it cannot be rated.';

  @override
  String starsLabel(int rating) {
    return '$rating of 5 stars';
  }

  @override
  String get refreshMyEvents => 'Refresh my events';

  @override
  String get noRegistrations => 'No registrations yet';

  @override
  String get noRegistrationsText =>
      'Register for an event and it shows up here, with your place on the waiting list if it is full.';

  @override
  String get browseFeed => 'Browse the feed';

  @override
  String get sectionUpcoming => 'Upcoming';

  @override
  String get sectionCancelled => 'Cancelled';

  @override
  String get sectionPast => 'Past';

  @override
  String get checkedIn => 'Checked in';

  @override
  String get showTicket => 'Show ticket';

  @override
  String get inboxEmptyTitle => 'No notifications yet';

  @override
  String get inboxEmptyText =>
      'New events of the communities you follow, a place from the waiting list, a cancelled or moved event and the answer to your community request appear here.';

  @override
  String get inboxLoadFailed => 'Could not load the notifications.';

  @override
  String nPromoted(String title) {
    return 'You got a place: $title';
  }

  @override
  String nCancelled(String title) {
    return 'Cancelled: $title';
  }

  @override
  String nMoved(String title) {
    return 'Moved: $title';
  }

  @override
  String nMovedNow(String title, String date) {
    return 'Moved: $title · now $date';
  }

  @override
  String nApproved(String name) {
    return 'Approved: $name is now a community';
  }

  @override
  String get studentUnion => 'Student Union';

  @override
  String get newBadge => 'New';

  @override
  String notificationsNew(int count) {
    return 'Notifications, $count new';
  }

  @override
  String get refreshCommunities => 'Refresh communities';

  @override
  String get requestCommunity => 'Request a community';

  @override
  String get searchHint => 'Search clubs and offices';

  @override
  String get nothingFound => 'Nothing found';

  @override
  String get nothingFoundHint =>
      'Try another word, for example \"club\" or \"career\".';

  @override
  String requestSent(String name) {
    return 'Request for \"$name\" sent. The Student Union will review it.';
  }

  @override
  String get myRequests => 'My requests';

  @override
  String get following => 'Following';

  @override
  String get discover => 'Discover';

  @override
  String get confirmedBySU => 'Confirmed by the Student Union';

  @override
  String followers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n followers',
      one: '1 follower',
    );
    return '$_temp0';
  }

  @override
  String openEventsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n open events',
      one: '1 open event',
    );
    return '$_temp0';
  }

  @override
  String get community => 'Community';

  @override
  String get notConfirmedYet => 'Not confirmed by the Student Union yet';

  @override
  String get followingNote =>
      'Its events are in your feed, and you get a notification for each new one.';

  @override
  String get followNote =>
      'Follow to see its events in your feed and get a notification for each new one.';

  @override
  String get openEvents => 'Open events';

  @override
  String get noOpenEvents => 'No open events right now';

  @override
  String get noOpenEventsText =>
      'New events appear here as soon as they are published.';

  @override
  String get eventsLoadFailed => 'Could not load the events.';

  @override
  String get inReview => 'In review';

  @override
  String get followNoConnection => 'No connection to the server. Try again.';

  @override
  String get followFailed => 'Could not change it. Try again.';

  @override
  String get followingButton => 'Following';

  @override
  String get follow => 'Follow';

  @override
  String get requestNameTaken => 'A community with this name already exists.';

  @override
  String get requestLimit =>
      'You already have 3 requests waiting. Wait for the Student Union to answer one of them.';

  @override
  String get requestNoConnection =>
      'No connection to the server. Your request is not sent yet.';

  @override
  String get nameLabel => 'Name';

  @override
  String get nameHint => 'For example: Chess Club';

  @override
  String get atLeast3 => 'At least 3 characters.';

  @override
  String get descLabel => 'What will it do? (optional)';

  @override
  String get descHint => 'Weekly blitz tournaments and lessons for beginners';

  @override
  String get requestsMax => 'You have 3 requests waiting — the most at once.';

  @override
  String requestsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You can send $n more requests while others wait.',
      one: 'You can send 1 more request while others wait.',
    );
    return '$_temp0';
  }

  @override
  String get sendToSU => 'Send to the Student Union';

  @override
  String get howItWorksTitle => 'How it works';

  @override
  String get reqStep1 => 'You send the name and what the community will do.';

  @override
  String get reqStep2 => 'A Student Union moderator approves or rejects it.';

  @override
  String get reqStep3 =>
      'Approved: you get a notification and publish events in the admin panel. You are the owner.';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusRejected => 'Rejected';

  @override
  String reqSentAt(String date) {
    return 'Sent $date. The Student Union answers here and with a notification.';
  }

  @override
  String reqApprovedAt(String date) {
    return 'Approved $date. Publish its events in the admin panel.';
  }

  @override
  String reqRejectedAt(String date) {
    return 'Rejected $date.';
  }

  @override
  String reqReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get announcements => 'Announcements';

  @override
  String get happeningOnCampus => 'Happening on campus';

  @override
  String get annFull => 'Full · join the waiting list';

  @override
  String annPlacesLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n places left',
      one: '1 place left',
    );
    return '$_temp0';
  }

  @override
  String get closesToday => 'Closes today';

  @override
  String get notifPromptTitle => 'Turn on notifications?';

  @override
  String get notifPromptBody =>
      'We notify you the moment a community you follow publishes an event, so you can register before the places run out.';

  @override
  String get notNow => 'Not now';

  @override
  String get turnOn => 'Turn on';
}
