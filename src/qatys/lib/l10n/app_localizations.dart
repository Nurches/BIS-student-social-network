import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'All KBTU events in one feed'**
  String get appTagline;

  /// No description provided for @errNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server. Check the Wi-Fi login page or switch to mobile data.'**
  String get errNoConnection;

  /// No description provided for @errServerRetry.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server. Please try again.'**
  String get errServerRetry;

  /// No description provided for @errServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server.'**
  String get errServer;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @sendNow.
  ///
  /// In en, this message translates to:
  /// **'Send now'**
  String get sendNow;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @newEventPush.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get newEventPush;

  /// No description provided for @newEventTitle.
  ///
  /// In en, this message translates to:
  /// **'New event: {title}'**
  String newEventTitle(String title);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone language'**
  String get languageSystem;

  /// No description provided for @loginWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginWelcome;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your university account'**
  String get loginSubtitle;

  /// No description provided for @fieldUniversityEmail.
  ///
  /// In en, this message translates to:
  /// **'University email'**
  String get fieldUniversityEmail;

  /// No description provided for @fieldPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get fieldPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @goToSignUp.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get goToSignUp;

  /// No description provided for @demoMode.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: {email} / {password}'**
  String demoMode(String email, String password);

  /// No description provided for @enterUniversityEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your university email'**
  String get enterUniversityEmail;

  /// No description provided for @useUniversityEmail.
  ///
  /// In en, this message translates to:
  /// **'Use your university email (name@kbtu.kz)'**
  String get useUniversityEmail;

  /// No description provided for @loginWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password.'**
  String get loginWrong;

  /// No description provided for @loginNotUniversity.
  ///
  /// In en, this message translates to:
  /// **'Only university accounts (name@kbtu.kz) can sign in.'**
  String get loginNotUniversity;

  /// No description provided for @loginLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. The account is locked. {retry}'**
  String loginLocked(String retry);

  /// No description provided for @tryAgainInMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{Try again in 1 minute.} other{Try again in {minutes} minutes.}}'**
  String tryAgainInMinutes(int minutes);

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signUpTitle;

  /// No description provided for @signUpIntro.
  ///
  /// In en, this message translates to:
  /// **'Join Qatys with your KBTU email. Then follow the clubs you like and never miss a registration again.'**
  String get signUpIntro;

  /// No description provided for @fieldFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fieldFullName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterName;

  /// No description provided for @atLeast8.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get atLeast8;

  /// No description provided for @repeatPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat the password'**
  String get repeatPassword;

  /// No description provided for @passwordsDiffer.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match'**
  String get passwordsDiffer;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get haveAccount;

  /// No description provided for @passwordNote.
  ///
  /// In en, this message translates to:
  /// **'Your password is stored only as a bcrypt hash. Five wrong passwords lock the account for 15 minutes.'**
  String get passwordNote;

  /// No description provided for @regCreated.
  ///
  /// In en, this message translates to:
  /// **'Your account was created. Sign in with it.'**
  String get regCreated;

  /// No description provided for @regEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Sign in instead.'**
  String get regEmailTaken;

  /// No description provided for @regNotUniversity.
  ///
  /// In en, this message translates to:
  /// **'Only university accounts (name@kbtu.kz) can sign up.'**
  String get regNotUniversity;

  /// No description provided for @regTooShort.
  ///
  /// In en, this message translates to:
  /// **'The password needs at least 8 characters.'**
  String get regTooShort;

  /// No description provided for @regTooLong.
  ///
  /// In en, this message translates to:
  /// **'The password is too long (at most 72 characters).'**
  String get regTooLong;

  /// No description provided for @tabFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get tabFeed;

  /// No description provided for @tabExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get tabExplore;

  /// No description provided for @tabMyEvents.
  ///
  /// In en, this message translates to:
  /// **'My events'**
  String get tabMyEvents;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @statRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get statRegistered;

  /// No description provided for @statWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting list'**
  String get statWaiting;

  /// No description provided for @statFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get statFollowing;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How Qatys works'**
  String get howItWorks;

  /// No description provided for @aboutQatys.
  ///
  /// In en, this message translates to:
  /// **'About Qatys'**
  String get aboutQatys;

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'All KBTU events in one feed, with a notification the moment they are published. Semester project of the course Basics of Information Systems, Fall 2026.'**
  String get aboutText;

  /// No description provided for @signOutPhone.
  ///
  /// In en, this message translates to:
  /// **'Sign out of this phone'**
  String get signOutPhone;

  /// No description provided for @signOutPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Removes your account, saved events and notifications from this phone.'**
  String get signOutPhoneHint;

  /// No description provided for @how1.
  ///
  /// In en, this message translates to:
  /// **'Follow the clubs and offices you care about.'**
  String get how1;

  /// No description provided for @how2.
  ///
  /// In en, this message translates to:
  /// **'Get a notification the moment they publish an event.'**
  String get how2;

  /// No description provided for @how3.
  ///
  /// In en, this message translates to:
  /// **'Register in one tap. If it is full, join the waiting list.'**
  String get how3;

  /// No description provided for @how4.
  ///
  /// In en, this message translates to:
  /// **'Someone cancels? The first on the waiting list gets the place and a notification.'**
  String get how4;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notifUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available in this build'**
  String get notifUnavailable;

  /// No description provided for @notifOn.
  ///
  /// In en, this message translates to:
  /// **'On: you get a notification for every new event'**
  String get notifOn;

  /// No description provided for @notifOff.
  ///
  /// In en, this message translates to:
  /// **'Off: tap to turn on'**
  String get notifOff;

  /// No description provided for @feedServerProblem.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Showing the last saved events.'**
  String get feedServerProblem;

  /// No description provided for @savedEventsFrom.
  ///
  /// In en, this message translates to:
  /// **'Saved events from {date}.'**
  String savedEventsFrom(String date);

  /// No description provided for @pendingOne.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\": waiting to be sent.'**
  String pendingOne(String title);

  /// No description provided for @pendingMany.
  ///
  /// In en, this message translates to:
  /// **'{count} actions waiting to be sent.'**
  String pendingMany(int count);

  /// No description provided for @feedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No upcoming events'**
  String get feedEmptyTitle;

  /// No description provided for @feedEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Events from the communities you follow appear here as soon as they are published. You get a notification too.'**
  String get feedEmptyText;

  /// No description provided for @findCommunities.
  ///
  /// In en, this message translates to:
  /// **'Find communities to follow'**
  String get findCommunities;

  /// No description provided for @nothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get nothingHere;

  /// No description provided for @filterMineEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have not registered for any of these events yet.'**
  String get filterMineEmpty;

  /// No description provided for @filterOpenEmpty.
  ///
  /// In en, this message translates to:
  /// **'Every event in your feed is full right now.'**
  String get filterOpenEmpty;

  /// No description provided for @showAllEvents.
  ///
  /// In en, this message translates to:
  /// **'Show all events'**
  String get showAllEvents;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more events'**
  String get loadMore;

  /// No description provided for @yourFeed.
  ///
  /// In en, this message translates to:
  /// **'Your feed'**
  String get yourFeed;

  /// No description provided for @feedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 event open for registration in communities you follow} other{{count} events open for registration in communities you follow}}'**
  String feedCount(int count);

  /// No description provided for @goodNight.
  ///
  /// In en, this message translates to:
  /// **'Good night'**
  String get goodNight;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @greetingName.
  ///
  /// In en, this message translates to:
  /// **'{hello}, {name}'**
  String greetingName(String hello, String name);

  /// No description provided for @greetingDate.
  ///
  /// In en, this message translates to:
  /// **'{date} · what is on at KBTU'**
  String greetingDate(String date);

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterOpen.
  ///
  /// In en, this message translates to:
  /// **'Places left'**
  String get filterOpen;

  /// No description provided for @filterMine.
  ///
  /// In en, this message translates to:
  /// **'My registrations'**
  String get filterMine;

  /// No description provided for @pillCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get pillCancelled;

  /// No description provided for @pillRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered ✓'**
  String get pillRegistered;

  /// No description provided for @pillWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting list'**
  String get pillWaiting;

  /// No description provided for @pillWaitingPos.
  ///
  /// In en, this message translates to:
  /// **'Waiting list · #{position}'**
  String pillWaitingPos(int position);

  /// No description provided for @cardStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String cardStarts(String date);

  /// No description provided for @cardMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved · was {date}'**
  String cardMoved(String date);

  /// No description provided for @cardCancelled.
  ///
  /// In en, this message translates to:
  /// **'The organiser cancelled this event.'**
  String get cardCancelled;

  /// No description provided for @cardRegisterBy.
  ///
  /// In en, this message translates to:
  /// **'Register by {date} ({left})'**
  String cardRegisterBy(String date, String left);

  /// No description provided for @cardFull.
  ///
  /// In en, this message translates to:
  /// **'Full · waiting list open'**
  String get cardFull;

  /// No description provided for @cardFree.
  ///
  /// In en, this message translates to:
  /// **'{free} of {limit} places free'**
  String cardFree(int free, int limit);

  /// No description provided for @leftClosed.
  ///
  /// In en, this message translates to:
  /// **'closed'**
  String get leftClosed;

  /// No description provided for @leftDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{in 1 day} other{in {n} days}}'**
  String leftDays(int n);

  /// No description provided for @leftHours.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{in 1 hour} other{in {n} hours}}'**
  String leftHours(int n);

  /// No description provided for @leftMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{in 1 minute} other{in {n} minutes}}'**
  String leftMinutes(int n);

  /// No description provided for @agoJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get agoJustNow;

  /// No description provided for @agoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String agoMinutes(int n);

  /// No description provided for @agoHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String agoHours(int n);

  /// No description provided for @agoYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get agoYesterday;

  /// No description provided for @agoDays.
  ///
  /// In en, this message translates to:
  /// **'{n} days ago'**
  String agoDays(int n);

  /// No description provided for @eventTitle.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get eventTitle;

  /// No description provided for @eventGone.
  ///
  /// In en, this message translates to:
  /// **'This event is no longer published.'**
  String get eventGone;

  /// No description provided for @cancelledNotice.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by the organiser. It will not take place; nothing else to do.'**
  String get cancelledNotice;

  /// No description provided for @movedNotice.
  ///
  /// In en, this message translates to:
  /// **'Moved to {now} (was {was}).'**
  String movedNotice(String now, String was);

  /// No description provided for @factRegisterBy.
  ///
  /// In en, this message translates to:
  /// **'Register by'**
  String get factRegisterBy;

  /// No description provided for @factFreePlaces.
  ///
  /// In en, this message translates to:
  /// **'Free places'**
  String get factFreePlaces;

  /// No description provided for @freeNone.
  ///
  /// In en, this message translates to:
  /// **'None — waiting list open'**
  String get freeNone;

  /// No description provided for @freeOf.
  ///
  /// In en, this message translates to:
  /// **'{free} of {limit}'**
  String freeOf(int free, int limit);

  /// No description provided for @factStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get factStarts;

  /// No description provided for @factWhere.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get factWhere;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description.'**
  String get noDescription;

  /// No description provided for @posterOf.
  ///
  /// In en, this message translates to:
  /// **'Poster of {title}'**
  String posterOf(String title);

  /// No description provided for @eventCancelled.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled'**
  String get eventCancelled;

  /// No description provided for @eventCancelledReleased.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled · your place is released'**
  String get eventCancelledReleased;

  /// No description provided for @pendingRegister.
  ///
  /// In en, this message translates to:
  /// **'Registration saved offline — not sent yet.'**
  String get pendingRegister;

  /// No description provided for @pendingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancellation saved offline — not sent yet.'**
  String get pendingCancel;

  /// No description provided for @checkedInAt.
  ///
  /// In en, this message translates to:
  /// **'Checked in at {time}'**
  String checkedInAt(String time);

  /// No description provided for @rateEvent.
  ///
  /// In en, this message translates to:
  /// **'Rate this event'**
  String get rateEvent;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yourRating;

  /// No description provided for @notCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'You were not checked in at the door, so this event cannot be rated.'**
  String get notCheckedIn;

  /// No description provided for @ticket.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get ticket;

  /// No description provided for @cancelRegistration.
  ///
  /// In en, this message translates to:
  /// **'Cancel registration'**
  String get cancelRegistration;

  /// No description provided for @onWaitingList.
  ///
  /// In en, this message translates to:
  /// **'You are on the waiting list.'**
  String get onWaitingList;

  /// No description provided for @waitingNumber.
  ///
  /// In en, this message translates to:
  /// **'You are number {position} on the waiting list.'**
  String waitingNumber(int position);

  /// No description provided for @leaveWaiting.
  ///
  /// In en, this message translates to:
  /// **'Leave waiting list'**
  String get leaveWaiting;

  /// No description provided for @registrationClosed.
  ///
  /// In en, this message translates to:
  /// **'Registration closed'**
  String get registrationClosed;

  /// No description provided for @joinWaiting.
  ///
  /// In en, this message translates to:
  /// **'Join waiting list'**
  String get joinWaiting;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @cancelDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel your registration?'**
  String get cancelDialogTitle;

  /// No description provided for @cancelDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Your place goes to the next student on the waiting list.'**
  String get cancelDialogBody;

  /// No description provided for @keepPlace.
  ///
  /// In en, this message translates to:
  /// **'Keep my place'**
  String get keepPlace;

  /// No description provided for @msgSavedRemoved.
  ///
  /// In en, this message translates to:
  /// **'Saved action removed.'**
  String get msgSavedRemoved;

  /// No description provided for @msgSavedOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server. Saved — it will be sent as soon as the server is reachable.'**
  String get msgSavedOffline;

  /// No description provided for @msgRegistered.
  ///
  /// In en, this message translates to:
  /// **'You\'re registered.'**
  String get msgRegistered;

  /// No description provided for @msgWaitListed.
  ///
  /// In en, this message translates to:
  /// **'The event is full. You are number {position} on the waiting list — you get a notification if a place frees up.'**
  String msgWaitListed(int position);

  /// No description provided for @msgAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'You are already registered.'**
  String get msgAlreadyRegistered;

  /// No description provided for @msgRegClosed.
  ///
  /// In en, this message translates to:
  /// **'Registration for this event is closed.'**
  String get msgRegClosed;

  /// No description provided for @msgRegEventCancelled.
  ///
  /// In en, this message translates to:
  /// **'The organiser cancelled this event, so registration is closed.'**
  String get msgRegEventCancelled;

  /// No description provided for @msgCancelled.
  ///
  /// In en, this message translates to:
  /// **'Registration cancelled.'**
  String get msgCancelled;

  /// No description provided for @msgNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'You were not registered for this event.'**
  String get msgNotRegistered;

  /// No description provided for @msgEventStarted.
  ///
  /// In en, this message translates to:
  /// **'The event has already started; it can no longer be cancelled.'**
  String get msgEventStarted;

  /// No description provided for @msgEventCancelledReleased.
  ///
  /// In en, this message translates to:
  /// **'The organiser cancelled the whole event; your place is released.'**
  String get msgEventCancelledReleased;

  /// No description provided for @msgAlreadyCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'You are already checked in at this event; the place is yours.'**
  String get msgAlreadyCheckedIn;

  /// No description provided for @refreshTicket.
  ///
  /// In en, this message translates to:
  /// **'Refresh ticket'**
  String get refreshTicket;

  /// No description provided for @noTicketYet.
  ///
  /// In en, this message translates to:
  /// **'No ticket yet'**
  String get noTicketYet;

  /// No description provided for @noTicketWaiting.
  ///
  /// In en, this message translates to:
  /// **'You are on the waiting list. A ticket appears here as soon as a place frees up — you get a notification.'**
  String get noTicketWaiting;

  /// No description provided for @ticketCancelledText.
  ///
  /// In en, this message translates to:
  /// **'The organiser cancelled this event. No ticket needed.'**
  String get ticketCancelledText;

  /// No description provided for @notRegistered.
  ///
  /// In en, this message translates to:
  /// **'You are not registered'**
  String get notRegistered;

  /// No description provided for @notRegisteredText.
  ///
  /// In en, this message translates to:
  /// **'Register for the event first; the ticket comes with a confirmed place.'**
  String get notRegisteredText;

  /// No description provided for @ticketNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Ticket not loaded'**
  String get ticketNotLoaded;

  /// No description provided for @ticketNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server. Open the ticket once while online and it stays on this phone.'**
  String get ticketNoConnection;

  /// No description provided for @ticketServerError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server. Pull to try again.'**
  String get ticketServerError;

  /// No description provided for @ticketOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline copy — it still works at the door.'**
  String get ticketOffline;

  /// No description provided for @ticketQr.
  ///
  /// In en, this message translates to:
  /// **'Ticket QR code'**
  String get ticketQr;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @codeSpoken.
  ///
  /// In en, this message translates to:
  /// **'Code {code}'**
  String codeSpoken(String code);

  /// No description provided for @showAtDoor.
  ///
  /// In en, this message translates to:
  /// **'Show this at the door. Check-in opens {date}.'**
  String showAtDoor(String date);

  /// No description provided for @ticketFootnote.
  ///
  /// In en, this message translates to:
  /// **'One ticket lets one person in once. Turn the screen brightness up if the scanner does not read it.'**
  String get ticketFootnote;

  /// No description provided for @rating1.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get rating1;

  /// No description provided for @rating2.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get rating2;

  /// No description provided for @rating3.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get rating3;

  /// No description provided for @rating4.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get rating4;

  /// No description provided for @rating5.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get rating5;

  /// No description provided for @feedbackNotSent.
  ///
  /// In en, this message translates to:
  /// **'Not sent: no connection to the server. Try again.'**
  String get feedbackNotSent;

  /// No description provided for @howWas.
  ///
  /// In en, this message translates to:
  /// **'How was {title}?'**
  String howWas(String title);

  /// No description provided for @feedbackAnonymous.
  ///
  /// In en, this message translates to:
  /// **'The organiser sees your rating and comment, not your name.'**
  String get feedbackAnonymous;

  /// No description provided for @starTooltip.
  ///
  /// In en, this message translates to:
  /// **'{star} of 5 — {word}'**
  String starTooltip(int star, String word);

  /// No description provided for @tapAStar.
  ///
  /// In en, this message translates to:
  /// **'Tap a star'**
  String get tapAStar;

  /// No description provided for @commentLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment (optional)'**
  String get commentLabel;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'What was good, what to improve'**
  String get commentHint;

  /// No description provided for @sendRating.
  ///
  /// In en, this message translates to:
  /// **'Send rating'**
  String get sendRating;

  /// No description provided for @ratingFinal.
  ///
  /// In en, this message translates to:
  /// **'A rating cannot be changed after it is sent.'**
  String get ratingFinal;

  /// No description provided for @fbThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you! You rated it {rating} of 5 ({word}).'**
  String fbThanks(int rating, String word);

  /// No description provided for @fbNotCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Only students checked in at the door can rate this event.'**
  String get fbNotCheckedIn;

  /// No description provided for @fbTooEarly.
  ///
  /// In en, this message translates to:
  /// **'Rating opens when the event ends.'**
  String get fbTooEarly;

  /// No description provided for @fbAlready.
  ///
  /// In en, this message translates to:
  /// **'You have already rated this event.'**
  String get fbAlready;

  /// No description provided for @fbCancelled.
  ///
  /// In en, this message translates to:
  /// **'The event was cancelled, so it cannot be rated.'**
  String get fbCancelled;

  /// No description provided for @starsLabel.
  ///
  /// In en, this message translates to:
  /// **'{rating} of 5 stars'**
  String starsLabel(int rating);

  /// No description provided for @refreshMyEvents.
  ///
  /// In en, this message translates to:
  /// **'Refresh my events'**
  String get refreshMyEvents;

  /// No description provided for @noRegistrations.
  ///
  /// In en, this message translates to:
  /// **'No registrations yet'**
  String get noRegistrations;

  /// No description provided for @noRegistrationsText.
  ///
  /// In en, this message translates to:
  /// **'Register for an event and it shows up here, with your place on the waiting list if it is full.'**
  String get noRegistrationsText;

  /// No description provided for @browseFeed.
  ///
  /// In en, this message translates to:
  /// **'Browse the feed'**
  String get browseFeed;

  /// No description provided for @sectionUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get sectionUpcoming;

  /// No description provided for @sectionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get sectionCancelled;

  /// No description provided for @sectionPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get sectionPast;

  /// No description provided for @checkedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkedIn;

  /// No description provided for @showTicket.
  ///
  /// In en, this message translates to:
  /// **'Show ticket'**
  String get showTicket;

  /// No description provided for @inboxEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get inboxEmptyTitle;

  /// No description provided for @inboxEmptyText.
  ///
  /// In en, this message translates to:
  /// **'New events of the communities you follow, a place from the waiting list, a cancelled or moved event and the answer to your community request appear here.'**
  String get inboxEmptyText;

  /// No description provided for @inboxLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the notifications.'**
  String get inboxLoadFailed;

  /// No description provided for @nPromoted.
  ///
  /// In en, this message translates to:
  /// **'You got a place: {title}'**
  String nPromoted(String title);

  /// No description provided for @nCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: {title}'**
  String nCancelled(String title);

  /// No description provided for @nMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved: {title}'**
  String nMoved(String title);

  /// No description provided for @nMovedNow.
  ///
  /// In en, this message translates to:
  /// **'Moved: {title} · now {date}'**
  String nMovedNow(String title, String date);

  /// No description provided for @nApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved: {name} is now a community'**
  String nApproved(String name);

  /// No description provided for @studentUnion.
  ///
  /// In en, this message translates to:
  /// **'Student Union'**
  String get studentUnion;

  /// No description provided for @newBadge.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newBadge;

  /// No description provided for @notificationsNew.
  ///
  /// In en, this message translates to:
  /// **'Notifications, {count} new'**
  String notificationsNew(int count);

  /// No description provided for @refreshCommunities.
  ///
  /// In en, this message translates to:
  /// **'Refresh communities'**
  String get refreshCommunities;

  /// No description provided for @requestCommunity.
  ///
  /// In en, this message translates to:
  /// **'Request a community'**
  String get requestCommunity;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search clubs and offices'**
  String get searchHint;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get nothingFound;

  /// No description provided for @nothingFoundHint.
  ///
  /// In en, this message translates to:
  /// **'Try another word, for example \"club\" or \"career\".'**
  String get nothingFoundHint;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Request for \"{name}\" sent. The Student Union will review it.'**
  String requestSent(String name);

  /// No description provided for @myRequests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRequests;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @confirmedBySU.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by the Student Union'**
  String get confirmedBySU;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 follower} other{{n} followers}}'**
  String followers(int n);

  /// No description provided for @openEventsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 open event} other{{n} open events}}'**
  String openEventsCount(int n);

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @notConfirmedYet.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed by the Student Union yet'**
  String get notConfirmedYet;

  /// No description provided for @followingNote.
  ///
  /// In en, this message translates to:
  /// **'Its events are in your feed, and you get a notification for each new one.'**
  String get followingNote;

  /// No description provided for @followNote.
  ///
  /// In en, this message translates to:
  /// **'Follow to see its events in your feed and get a notification for each new one.'**
  String get followNote;

  /// No description provided for @openEvents.
  ///
  /// In en, this message translates to:
  /// **'Open events'**
  String get openEvents;

  /// No description provided for @noOpenEvents.
  ///
  /// In en, this message translates to:
  /// **'No open events right now'**
  String get noOpenEvents;

  /// No description provided for @noOpenEventsText.
  ///
  /// In en, this message translates to:
  /// **'New events appear here as soon as they are published.'**
  String get noOpenEventsText;

  /// No description provided for @eventsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the events.'**
  String get eventsLoadFailed;

  /// No description provided for @inReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get inReview;

  /// No description provided for @followNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server. Try again.'**
  String get followNoConnection;

  /// No description provided for @followFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change it. Try again.'**
  String get followFailed;

  /// No description provided for @followingButton.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingButton;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @requestNameTaken.
  ///
  /// In en, this message translates to:
  /// **'A community with this name already exists.'**
  String get requestNameTaken;

  /// No description provided for @requestLimit.
  ///
  /// In en, this message translates to:
  /// **'You already have 3 requests waiting. Wait for the Student Union to answer one of them.'**
  String get requestLimit;

  /// No description provided for @requestNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server. Your request is not sent yet.'**
  String get requestNoConnection;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Chess Club'**
  String get nameHint;

  /// No description provided for @atLeast3.
  ///
  /// In en, this message translates to:
  /// **'At least 3 characters.'**
  String get atLeast3;

  /// No description provided for @descLabel.
  ///
  /// In en, this message translates to:
  /// **'What will it do? (optional)'**
  String get descLabel;

  /// No description provided for @descHint.
  ///
  /// In en, this message translates to:
  /// **'Weekly blitz tournaments and lessons for beginners'**
  String get descHint;

  /// No description provided for @requestsMax.
  ///
  /// In en, this message translates to:
  /// **'You have 3 requests waiting — the most at once.'**
  String get requestsMax;

  /// No description provided for @requestsLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{You can send 1 more request while others wait.} other{You can send {n} more requests while others wait.}}'**
  String requestsLeft(int n);

  /// No description provided for @sendToSU.
  ///
  /// In en, this message translates to:
  /// **'Send to the Student Union'**
  String get sendToSU;

  /// No description provided for @howItWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorksTitle;

  /// No description provided for @reqStep1.
  ///
  /// In en, this message translates to:
  /// **'You send the name and what the community will do.'**
  String get reqStep1;

  /// No description provided for @reqStep2.
  ///
  /// In en, this message translates to:
  /// **'A Student Union moderator approves or rejects it.'**
  String get reqStep2;

  /// No description provided for @reqStep3.
  ///
  /// In en, this message translates to:
  /// **'Approved: you get a notification and publish events in the admin panel. You are the owner.'**
  String get reqStep3;

  /// No description provided for @statusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusApproved;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @reqSentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent {date}. The Student Union answers here and with a notification.'**
  String reqSentAt(String date);

  /// No description provided for @reqApprovedAt.
  ///
  /// In en, this message translates to:
  /// **'Approved {date}. Publish its events in the admin panel.'**
  String reqApprovedAt(String date);

  /// No description provided for @reqRejectedAt.
  ///
  /// In en, this message translates to:
  /// **'Rejected {date}.'**
  String reqRejectedAt(String date);

  /// No description provided for @reqReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String reqReason(String reason);

  /// No description provided for @announcements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcements;

  /// No description provided for @happeningOnCampus.
  ///
  /// In en, this message translates to:
  /// **'Happening on campus'**
  String get happeningOnCampus;

  /// No description provided for @annFull.
  ///
  /// In en, this message translates to:
  /// **'Full · join the waiting list'**
  String get annFull;

  /// No description provided for @annPlacesLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 place left} other{{n} places left}}'**
  String annPlacesLeft(int n);

  /// No description provided for @closesToday.
  ///
  /// In en, this message translates to:
  /// **'Closes today'**
  String get closesToday;

  /// No description provided for @notifPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications?'**
  String get notifPromptTitle;

  /// No description provided for @notifPromptBody.
  ///
  /// In en, this message translates to:
  /// **'We notify you the moment a community you follow publishes an event, so you can register before the places run out.'**
  String get notifPromptBody;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @turnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// No description provided for @adminPanel.
  ///
  /// In en, this message translates to:
  /// **'Admin panel'**
  String get adminPanel;

  /// No description provided for @admRoleModerator.
  ///
  /// In en, this message translates to:
  /// **'Student Union moderator: all communities'**
  String get admRoleModerator;

  /// No description provided for @admRoleOwner.
  ///
  /// In en, this message translates to:
  /// **'Organiser of your communities'**
  String get admRoleOwner;

  /// No description provided for @admTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get admTabOverview;

  /// No description provided for @admTabEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get admTabEvents;

  /// No description provided for @admTabCommunities.
  ///
  /// In en, this message translates to:
  /// **'Communities'**
  String get admTabCommunities;

  /// No description provided for @admTabStudents.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get admTabStudents;

  /// No description provided for @admTabAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get admTabAnalytics;

  /// No description provided for @admScanTickets.
  ///
  /// In en, this message translates to:
  /// **'Scan tickets'**
  String get admScanTickets;

  /// No description provided for @admNoCheckInNow.
  ///
  /// In en, this message translates to:
  /// **'No event has check-in open now. It opens 3 hours before the start.'**
  String get admNoCheckInNow;

  /// No description provided for @admChooseEvent.
  ///
  /// In en, this message translates to:
  /// **'Which event?'**
  String get admChooseEvent;

  /// No description provided for @admPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 community request is waiting} other{{count} community requests are waiting}}'**
  String admPendingRequests(int count);

  /// No description provided for @admNewEvent.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get admNewEvent;

  /// No description provided for @admEditEvent.
  ///
  /// In en, this message translates to:
  /// **'Edit event'**
  String get admEditEvent;

  /// No description provided for @admOpenEvents.
  ///
  /// In en, this message translates to:
  /// **'Registration open'**
  String get admOpenEvents;

  /// No description provided for @admPublishedEvents.
  ///
  /// In en, this message translates to:
  /// **'Published events'**
  String get admPublishedEvents;

  /// No description provided for @admCancelledEvents.
  ///
  /// In en, this message translates to:
  /// **'Cancelled events'**
  String get admCancelledEvents;

  /// No description provided for @admCommunities.
  ///
  /// In en, this message translates to:
  /// **'Communities'**
  String get admCommunities;

  /// No description provided for @admSubscribers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get admSubscribers;

  /// No description provided for @admConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get admConfirmed;

  /// No description provided for @admWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting list'**
  String get admWaiting;

  /// No description provided for @admWaitingList.
  ///
  /// In en, this message translates to:
  /// **'Waiting list (in queue order)'**
  String get admWaitingList;

  /// No description provided for @admAttended.
  ///
  /// In en, this message translates to:
  /// **'Came (checked in)'**
  String get admAttended;

  /// No description provided for @admPushesSent.
  ///
  /// In en, this message translates to:
  /// **'Pushes delivered'**
  String get admPushesSent;

  /// No description provided for @admStudents.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get admStudents;

  /// No description provided for @admDevices.
  ///
  /// In en, this message translates to:
  /// **'Phones with pushes'**
  String get admDevices;

  /// No description provided for @admPushLog.
  ///
  /// In en, this message translates to:
  /// **'Push log'**
  String get admPushLog;

  /// No description provided for @admPushLogHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Every push was delivered} =1{1 not delivered yet} other{{count} not delivered yet}}'**
  String admPushLogHint(int count);

  /// No description provided for @admPushTest.
  ///
  /// In en, this message translates to:
  /// **'Send a test push'**
  String get admPushTest;

  /// No description provided for @admPushTestHint.
  ///
  /// In en, this message translates to:
  /// **'To every phone signed in to your account'**
  String get admPushTestHint;

  /// No description provided for @admPushTestResult.
  ///
  /// In en, this message translates to:
  /// **'Test push: {sent} of {devices} phones accepted it.'**
  String admPushTestResult(int sent, int devices);

  /// No description provided for @admPushTestOff.
  ///
  /// In en, this message translates to:
  /// **'Pushes are not set up on this server (FCM).'**
  String get admPushTestOff;

  /// No description provided for @admUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated at {time}. Pull down to refresh.'**
  String admUpdatedAt(String time);

  /// No description provided for @admStateOpen.
  ///
  /// In en, this message translates to:
  /// **'Registration open'**
  String get admStateOpen;

  /// No description provided for @admStateClosed.
  ///
  /// In en, this message translates to:
  /// **'Registration closed'**
  String get admStateClosed;

  /// No description provided for @admStateLive.
  ///
  /// In en, this message translates to:
  /// **'Live now'**
  String get admStateLive;

  /// No description provided for @admStateFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get admStateFinished;

  /// No description provided for @admStateCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get admStateCancelled;

  /// No description provided for @admStateDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get admStateDraft;

  /// No description provided for @admFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get admFilterAll;

  /// No description provided for @admFilterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get admFilterUpcoming;

  /// No description provided for @admNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events here'**
  String get admNoEvents;

  /// No description provided for @admNoEventsHint.
  ///
  /// In en, this message translates to:
  /// **'Events of your communities will appear here.'**
  String get admNoEventsHint;

  /// No description provided for @admNoEventsPublish.
  ///
  /// In en, this message translates to:
  /// **'Tap “New event” to publish one: every follower gets a push.'**
  String get admNoEventsPublish;

  /// No description provided for @admRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get admRating;

  /// No description provided for @admRatingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no ratings} =1{1 rating} other{{count} ratings}}'**
  String admRatingsCount(int count);

  /// No description provided for @admEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get admEvent;

  /// No description provided for @admMovedFrom.
  ///
  /// In en, this message translates to:
  /// **'Moved from {date}'**
  String admMovedFrom(String date);

  /// No description provided for @admDeadlineAt.
  ///
  /// In en, this message translates to:
  /// **'Registration until {date}'**
  String admDeadlineAt(String date);

  /// No description provided for @admEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get admEdit;

  /// No description provided for @admPosterAdd.
  ///
  /// In en, this message translates to:
  /// **'Add poster'**
  String get admPosterAdd;

  /// No description provided for @admPosterReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace poster'**
  String get admPosterReplace;

  /// No description provided for @admPosterRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove poster'**
  String get admPosterRemove;

  /// No description provided for @admPosterSaved.
  ///
  /// In en, this message translates to:
  /// **'Poster saved.'**
  String get admPosterSaved;

  /// No description provided for @admPosterRemoved.
  ///
  /// In en, this message translates to:
  /// **'Poster removed.'**
  String get admPosterRemoved;

  /// No description provided for @admNotifyAgain.
  ///
  /// In en, this message translates to:
  /// **'Notify again'**
  String get admNotifyAgain;

  /// No description provided for @admNotifyResult.
  ///
  /// In en, this message translates to:
  /// **'New followers notified: {count}; resent: {queued}.'**
  String admNotifyResult(int count, int queued);

  /// No description provided for @admFinishNow.
  ///
  /// In en, this message translates to:
  /// **'Finish now'**
  String get admFinishNow;

  /// No description provided for @admFinishTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish the event now?'**
  String get admFinishTitle;

  /// No description provided for @admFinishMessage.
  ///
  /// In en, this message translates to:
  /// **'The event ends at once and participants can rate it. Check-in stays open for 2 more hours.'**
  String get admFinishMessage;

  /// No description provided for @admFinished.
  ///
  /// In en, this message translates to:
  /// **'The event is finished. Ratings are open.'**
  String get admFinished;

  /// No description provided for @admCancelEvent.
  ///
  /// In en, this message translates to:
  /// **'Cancel event'**
  String get admCancelEvent;

  /// No description provided for @admCancelEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this event?'**
  String get admCancelEventTitle;

  /// No description provided for @admCancelEventMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nobody is registered yet. This cannot be undone.} =1{1 registered student gets a push. This cannot be undone.} other{{count} registered students get a push. This cannot be undone.}}'**
  String admCancelEventMessage(int count);

  /// No description provided for @admCancelledNotified.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled. Notified: {count}.'**
  String admCancelledNotified(int count);

  /// No description provided for @admCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get admCancel;

  /// No description provided for @admParticipants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get admParticipants;

  /// No description provided for @admNoParticipants.
  ///
  /// In en, this message translates to:
  /// **'Nobody has registered yet.'**
  String get admNoParticipants;

  /// No description provided for @admCancelledRegistrations.
  ///
  /// In en, this message translates to:
  /// **'Cancelled registrations ({count})'**
  String admCancelledRegistrations(int count);

  /// No description provided for @admCheckedInAt.
  ///
  /// In en, this message translates to:
  /// **'In at {time}'**
  String admCheckedInAt(String time);

  /// No description provided for @admFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get admFeedback;

  /// No description provided for @admComments.
  ///
  /// In en, this message translates to:
  /// **'Comments (anonymous)'**
  String get admComments;

  /// No description provided for @admSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get admSaved;

  /// No description provided for @admPublished.
  ///
  /// In en, this message translates to:
  /// **'Published. Followers are being notified.'**
  String get admPublished;

  /// No description provided for @admPromoted.
  ///
  /// In en, this message translates to:
  /// **'{count} moved up from the waiting list.'**
  String admPromoted(int count);

  /// No description provided for @admRescheduledNotified.
  ///
  /// In en, this message translates to:
  /// **'{count} told about the new time.'**
  String admRescheduledNotified(int count);

  /// No description provided for @admSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get admSave;

  /// No description provided for @admPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get admPublish;

  /// No description provided for @admCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get admCreate;

  /// No description provided for @admCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get admCommunity;

  /// No description provided for @admFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get admFormTitle;

  /// No description provided for @admFormDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get admFormDescription;

  /// No description provided for @admFormLocation.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get admFormLocation;

  /// No description provided for @admFormLimit.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get admFormLimit;

  /// No description provided for @admFormLimitHint.
  ///
  /// In en, this message translates to:
  /// **'More places move students up from the waiting list.'**
  String get admFormLimitHint;

  /// No description provided for @admFormLimitInvalid.
  ///
  /// In en, this message translates to:
  /// **'From 1 to 10000'**
  String get admFormLimitInvalid;

  /// No description provided for @admFormRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get admFormRequired;

  /// No description provided for @admFormStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get admFormStarts;

  /// No description provided for @admFormDeadline.
  ///
  /// In en, this message translates to:
  /// **'Registration deadline'**
  String get admFormDeadline;

  /// No description provided for @admFormEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get admFormEnds;

  /// No description provided for @admFormEndsDefault.
  ///
  /// In en, this message translates to:
  /// **'2 hours after the start'**
  String get admFormEndsDefault;

  /// No description provided for @admFormPick.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get admFormPick;

  /// No description provided for @admFormTimesRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the start and the registration deadline.'**
  String get admFormTimesRequired;

  /// No description provided for @admFormTimesLocked.
  ///
  /// In en, this message translates to:
  /// **'The event has ended: its times can no longer change.'**
  String get admFormTimesLocked;

  /// No description provided for @admFormRescheduleNote.
  ///
  /// In en, this message translates to:
  /// **'A new start time sends a push to everyone registered.'**
  String get admFormRescheduleNote;

  /// No description provided for @admRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get admRequests;

  /// No description provided for @admNoCommunities.
  ///
  /// In en, this message translates to:
  /// **'No communities yet.'**
  String get admNoCommunities;

  /// No description provided for @admConfirmedCommunity.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get admConfirmedCommunity;

  /// No description provided for @admPendingCommunity.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get admPendingCommunity;

  /// No description provided for @admRejectedCommunity.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get admRejectedCommunity;

  /// No description provided for @admOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner: {name} ({email})'**
  String admOwner(String name, String email);

  /// No description provided for @admRequestedAt.
  ///
  /// In en, this message translates to:
  /// **'Requested {date}'**
  String admRequestedAt(String date);

  /// No description provided for @admCommunityCounts.
  ///
  /// In en, this message translates to:
  /// **'{followers} followers · {events} events · {open} open'**
  String admCommunityCounts(int followers, int events, int open);

  /// No description provided for @admRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String admRejectReason(String reason);

  /// No description provided for @admApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get admApprove;

  /// No description provided for @admReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get admReject;

  /// No description provided for @admApprovedDone.
  ///
  /// In en, this message translates to:
  /// **'Approved. The owner gets a push.'**
  String get admApprovedDone;

  /// No description provided for @admRejectedDone.
  ///
  /// In en, this message translates to:
  /// **'Rejected. The student sees the reason in the app.'**
  String get admRejectedDone;

  /// No description provided for @admRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject the request?'**
  String get admRejectTitle;

  /// No description provided for @admRejectHint.
  ///
  /// In en, this message translates to:
  /// **'Reason for the student (optional)'**
  String get admRejectHint;

  /// No description provided for @admNewCommunity.
  ///
  /// In en, this message translates to:
  /// **'New community'**
  String get admNewCommunity;

  /// No description provided for @admEditCommunity.
  ///
  /// In en, this message translates to:
  /// **'Edit community'**
  String get admEditCommunity;

  /// No description provided for @admCommunityName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get admCommunityName;

  /// No description provided for @admOwnerEmail.
  ///
  /// In en, this message translates to:
  /// **'Owner\'s email'**
  String get admOwnerEmail;

  /// No description provided for @admOwnerEmailHint.
  ///
  /// In en, this message translates to:
  /// **'This account publishes the community\'s events'**
  String get admOwnerEmailHint;

  /// No description provided for @admConfirmedSwitch.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by the Student Union'**
  String get admConfirmedSwitch;

  /// No description provided for @admConfirmedSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'Only a confirmed community can publish events'**
  String get admConfirmedSwitchHint;

  /// No description provided for @admCommunityCreated.
  ///
  /// In en, this message translates to:
  /// **'Community created.'**
  String get admCommunityCreated;

  /// No description provided for @admSearchStudents.
  ///
  /// In en, this message translates to:
  /// **'Name or email'**
  String get admSearchStudents;

  /// No description provided for @admNoStudents.
  ///
  /// In en, this message translates to:
  /// **'Nobody found'**
  String get admNoStudents;

  /// No description provided for @admNoStudentsHint.
  ///
  /// In en, this message translates to:
  /// **'Try part of the name or the email.'**
  String get admNoStudentsHint;

  /// No description provided for @admStudentCounts.
  ///
  /// In en, this message translates to:
  /// **'Follows {subs} · registrations {regs} · phones {devices} · owns {owned}'**
  String admStudentCounts(int subs, int regs, int devices, int owned);

  /// No description provided for @admModeratorRole.
  ///
  /// In en, this message translates to:
  /// **'Student Union moderator'**
  String get admModeratorRole;

  /// No description provided for @admRoleGranted.
  ///
  /// In en, this message translates to:
  /// **'Moderator role granted.'**
  String get admRoleGranted;

  /// No description provided for @admRoleRemoved.
  ///
  /// In en, this message translates to:
  /// **'Moderator role removed.'**
  String get admRoleRemoved;

  /// No description provided for @admUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock account'**
  String get admUnlock;

  /// No description provided for @admUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Account unlocked.'**
  String get admUnlocked;

  /// No description provided for @admNoAnalytics.
  ///
  /// In en, this message translates to:
  /// **'No numbers yet'**
  String get admNoAnalytics;

  /// No description provided for @admNoAnalyticsHint.
  ///
  /// In en, this message translates to:
  /// **'Attendance and ratings appear once an event has started.'**
  String get admNoAnalyticsHint;

  /// No description provided for @admByCommunity.
  ///
  /// In en, this message translates to:
  /// **'By community'**
  String get admByCommunity;

  /// No description provided for @admByEvent.
  ///
  /// In en, this message translates to:
  /// **'By event'**
  String get admByEvent;

  /// No description provided for @admEventsHeld.
  ///
  /// In en, this message translates to:
  /// **'{finished, plural, other{Events held · {finished} ended}}'**
  String admEventsHeld(int finished);

  /// No description provided for @admAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get admAttendance;

  /// No description provided for @admNoShow.
  ///
  /// In en, this message translates to:
  /// **'No-show'**
  String get admNoShow;

  /// No description provided for @admAttendedOf.
  ///
  /// In en, this message translates to:
  /// **'{attended} of {registered} came'**
  String admAttendedOf(int attended, int registered);

  /// No description provided for @admNoPushes.
  ///
  /// In en, this message translates to:
  /// **'No pushes yet'**
  String get admNoPushes;

  /// No description provided for @admNoPushesHint.
  ///
  /// In en, this message translates to:
  /// **'Publishing, moving or cancelling an event sends pushes.'**
  String get admNoPushesHint;

  /// No description provided for @admKindPublished.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get admKindPublished;

  /// No description provided for @admKindPromoted.
  ///
  /// In en, this message translates to:
  /// **'Place from waiting list'**
  String get admKindPromoted;

  /// No description provided for @admKindCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get admKindCancelled;

  /// No description provided for @admKindRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get admKindRescheduled;

  /// No description provided for @admKindApproved.
  ///
  /// In en, this message translates to:
  /// **'Community approved'**
  String get admKindApproved;

  /// No description provided for @admNotSent.
  ///
  /// In en, this message translates to:
  /// **'{devices, plural, =0{Not delivered: no phone with pushes} other{Not delivered yet}}'**
  String admNotSent(int devices);

  /// No description provided for @admSentAt.
  ///
  /// In en, this message translates to:
  /// **'Delivered {date}'**
  String admSentAt(String date);

  /// No description provided for @admCheckInTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in at the door'**
  String get admCheckInTitle;

  /// No description provided for @admCheckManual.
  ///
  /// In en, this message translates to:
  /// **'No camera? Type the 6-character code from the ticket'**
  String get admCheckManual;

  /// No description provided for @admCheckCodeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. K7Q2XM'**
  String get admCheckCodeHint;

  /// No description provided for @admCheckButton.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get admCheckButton;

  /// No description provided for @admCheckIdle.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the QR ticket'**
  String get admCheckIdle;

  /// No description provided for @admCheckIdleDetail.
  ///
  /// In en, this message translates to:
  /// **'The student opens My events → Ticket.'**
  String get admCheckIdleDetail;

  /// No description provided for @admCheckWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome! Let them in.'**
  String get admCheckWelcome;

  /// No description provided for @admCheckAlready.
  ///
  /// In en, this message translates to:
  /// **'Ticket already used'**
  String get admCheckAlready;

  /// No description provided for @admCheckAlreadyDetail.
  ///
  /// In en, this message translates to:
  /// **'{name} came in at {time}.'**
  String admCheckAlreadyDetail(String name, String time);

  /// No description provided for @admCheckInvalid.
  ///
  /// In en, this message translates to:
  /// **'Not a Qatys ticket'**
  String get admCheckInvalid;

  /// No description provided for @admCheckInvalidDetail.
  ///
  /// In en, this message translates to:
  /// **'The code is wrong or the QR was forged.'**
  String get admCheckInvalidDetail;

  /// No description provided for @admCheckOtherEvent.
  ///
  /// In en, this message translates to:
  /// **'Ticket for another event'**
  String get admCheckOtherEvent;

  /// No description provided for @admCheckOtherEventDetail.
  ///
  /// In en, this message translates to:
  /// **'The ticket is genuine, but not for this event.'**
  String get admCheckOtherEventDetail;

  /// No description provided for @admCheckNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'No place'**
  String get admCheckNotConfirmed;

  /// No description provided for @admCheckNotConfirmedDetail.
  ///
  /// In en, this message translates to:
  /// **'The student is on the waiting list or cancelled.'**
  String get admCheckNotConfirmedDetail;

  /// No description provided for @admCheckNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Check-in is not open yet'**
  String get admCheckNotOpen;

  /// No description provided for @admCheckOpensAt.
  ///
  /// In en, this message translates to:
  /// **'Opens {date}.'**
  String admCheckOpensAt(String date);

  /// No description provided for @admCheckClosed.
  ///
  /// In en, this message translates to:
  /// **'Check-in has closed'**
  String get admCheckClosed;

  /// No description provided for @admTorch.
  ///
  /// In en, this message translates to:
  /// **'Torch'**
  String get admTorch;

  /// No description provided for @admCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Qatys has no access to the camera. Allow it in Settings, or type the code below.'**
  String get admCameraDenied;

  /// No description provided for @admCameraError.
  ///
  /// In en, this message translates to:
  /// **'The camera cannot be started. Type the code below.'**
  String get admCameraError;

  /// No description provided for @admErrNotAdmin.
  ///
  /// In en, this message translates to:
  /// **'This account is not a moderator and owns no community.'**
  String get admErrNotAdmin;

  /// No description provided for @admErrModeratorOnly.
  ///
  /// In en, this message translates to:
  /// **'Only a Student Union moderator can do this.'**
  String get admErrModeratorOnly;

  /// No description provided for @admErrNotYourCommunity.
  ///
  /// In en, this message translates to:
  /// **'This event belongs to another community.'**
  String get admErrNotYourCommunity;

  /// No description provided for @admErrNotConfirmedAdmin.
  ///
  /// In en, this message translates to:
  /// **'Only the owner of a confirmed community can publish.'**
  String get admErrNotConfirmedAdmin;

  /// No description provided for @admErrOwnRequest.
  ///
  /// In en, this message translates to:
  /// **'Your own request is reviewed by another moderator.'**
  String get admErrOwnRequest;

  /// No description provided for @admErrNotPending.
  ///
  /// In en, this message translates to:
  /// **'This request has already been reviewed.'**
  String get admErrNotPending;

  /// No description provided for @admErrNameTaken.
  ///
  /// In en, this message translates to:
  /// **'A community with this name already exists.'**
  String get admErrNameTaken;

  /// No description provided for @admErrStudentNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account with this email.'**
  String get admErrStudentNotFound;

  /// No description provided for @admErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found. It may have been removed.'**
  String get admErrNotFound;

  /// No description provided for @admErrEventCancelled.
  ///
  /// In en, this message translates to:
  /// **'The event is cancelled.'**
  String get admErrEventCancelled;

  /// No description provided for @admErrEventStarted.
  ///
  /// In en, this message translates to:
  /// **'The event has already started: it cannot be cancelled.'**
  String get admErrEventStarted;

  /// No description provided for @admErrEventNotStarted.
  ///
  /// In en, this message translates to:
  /// **'The event has not started yet.'**
  String get admErrEventNotStarted;

  /// No description provided for @admErrEventFinished.
  ///
  /// In en, this message translates to:
  /// **'The event has already ended.'**
  String get admErrEventFinished;

  /// No description provided for @admErrLimitBelow.
  ///
  /// In en, this message translates to:
  /// **'Fewer places than confirmed students: nobody may lose a place.'**
  String get admErrLimitBelow;

  /// No description provided for @admErrDeadlinePast.
  ///
  /// In en, this message translates to:
  /// **'The registration deadline is in the past.'**
  String get admErrDeadlinePast;

  /// No description provided for @admErrDeadlineAfterStart.
  ///
  /// In en, this message translates to:
  /// **'Registration must close before the event starts.'**
  String get admErrDeadlineAfterStart;

  /// No description provided for @admErrStartPast.
  ///
  /// In en, this message translates to:
  /// **'The new start time is in the past.'**
  String get admErrStartPast;

  /// No description provided for @admErrEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'The end must be after the start.'**
  String get admErrEndBeforeStart;

  /// No description provided for @admErrOwnRole.
  ///
  /// In en, this message translates to:
  /// **'You cannot remove your own moderator role.'**
  String get admErrOwnRole;

  /// No description provided for @admErrPosterTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The picture is over 2 MB.'**
  String get admErrPosterTooLarge;

  /// No description provided for @admErrPosterType.
  ///
  /// In en, this message translates to:
  /// **'Use a JPEG, PNG or WebP picture.'**
  String get admErrPosterType;

  /// No description provided for @admErrTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a minute.'**
  String get admErrTooMany;

  /// No description provided for @admErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the fields: something does not fit.'**
  String get admErrInvalid;

  /// No description provided for @admErrCode.
  ///
  /// In en, this message translates to:
  /// **'The server refused: {code}'**
  String admErrCode(String code);

  /// Global search screen (communities and events, GET /search)
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// Hint in the global search field
  ///
  /// In en, this message translates to:
  /// **'Clubs, events, places'**
  String get searchEverythingHint;

  /// No description provided for @searchPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Find clubs and events'**
  String get searchPromptTitle;

  /// No description provided for @searchPromptHint.
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 letters: a club, an event, a room or a topic.'**
  String get searchPromptHint;

  /// No description provided for @searchNothingHint.
  ///
  /// In en, this message translates to:
  /// **'Try another word or check the spelling.'**
  String get searchNothingHint;

  /// No description provided for @searchAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchAll;

  /// No description provided for @searchCommunities.
  ///
  /// In en, this message translates to:
  /// **'Communities'**
  String get searchCommunities;

  /// No description provided for @searchEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get searchEvents;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchClear;

  /// No description provided for @admDeleteEvent.
  ///
  /// In en, this message translates to:
  /// **'Delete event'**
  String get admDeleteEvent;

  /// No description provided for @admDeleteEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this event?'**
  String get admDeleteEventTitle;

  /// No description provided for @admDeleteEventMessage.
  ///
  /// In en, this message translates to:
  /// **'The event, its poster and its notifications are removed for good. Only an event nobody registered for can be deleted.'**
  String get admDeleteEventMessage;

  /// No description provided for @admEventDeleted.
  ///
  /// In en, this message translates to:
  /// **'Event deleted.'**
  String get admEventDeleted;

  /// No description provided for @admErrHasRegistrations.
  ///
  /// In en, this message translates to:
  /// **'Students registered for this event. Cancel it instead: they will get a push.'**
  String get admErrHasRegistrations;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
