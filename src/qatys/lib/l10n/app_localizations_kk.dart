// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTagline => 'ҚБТУ-дың барлық іс-шарасы бір таспада';

  @override
  String get errNoConnection =>
      'Сервермен байланыс жоқ. Wi-Fi кіру бетін тексеріңіз немесе мобильді интернетке ауысыңыз.';

  @override
  String get errServerRetry => 'Серверде қате шықты. Қайталап көріңіз.';

  @override
  String get errServer => 'Серверде қате шықты.';

  @override
  String get tryAgain => 'Қайталау';

  @override
  String get retry => 'Қайталау';

  @override
  String get refresh => 'Жаңарту';

  @override
  String get sendNow => 'Қазір жіберу';

  @override
  String get open => 'Ашу';

  @override
  String get undo => 'Болдырмау';

  @override
  String get newEventPush => 'Жаңа іс-шара';

  @override
  String newEventTitle(String title) {
    return 'Жаңа іс-шара: $title';
  }

  @override
  String get language => 'Тіл';

  @override
  String get languageSystem => 'Телефон тілі';

  @override
  String get loginWelcome => 'Қайта оралуыңызбен';

  @override
  String get loginSubtitle => 'Университет аккаунтымен кіріңіз';

  @override
  String get fieldUniversityEmail => 'Университет поштасы';

  @override
  String get fieldPassword => 'Құпиясөз';

  @override
  String get hidePassword => 'Құпиясөзді жасыру';

  @override
  String get showPassword => 'Құпиясөзді көрсету';

  @override
  String get enterPassword => 'Құпиясөзді енгізіңіз';

  @override
  String get signIn => 'Кіру';

  @override
  String get goToSignUp => 'Алғаш рет пе? Аккаунт ашыңыз';

  @override
  String demoMode(String email, String password) {
    return 'Демо режим: $email / $password';
  }

  @override
  String get enterUniversityEmail => 'Университет поштасын енгізіңіз';

  @override
  String get useUniversityEmail =>
      'Университет поштасын қолданыңыз (name@kbtu.kz)';

  @override
  String get loginWrong => 'Пошта немесе құпиясөз қате.';

  @override
  String get loginNotUniversity =>
      'Тек университет аккаунтымен (name@kbtu.kz) кіруге болады.';

  @override
  String loginLocked(String retry) {
    return 'Қате әрекет тым көп. Аккаунт бұғатталды. $retry';
  }

  @override
  String tryAgainInMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуттан кейін қайталаңыз.',
    );
    return '$_temp0';
  }

  @override
  String get signUpTitle => 'Аккаунт ашу';

  @override
  String get signUpIntro =>
      'Qatys-қа ҚБТУ поштасымен қосылыңыз. Ұнаған клубтарға жазылып, тіркеуді енді ешқашан өткізіп алмаңыз.';

  @override
  String get fieldFullName => 'Аты-жөні';

  @override
  String get enterName => 'Атыңызды енгізіңіз';

  @override
  String get atLeast8 => 'Кемінде 8 таңба';

  @override
  String get repeatPassword => 'Құпиясөзді қайталаңыз';

  @override
  String get passwordsDiffer => 'Құпиясөздер сәйкес емес';

  @override
  String get createAccount => 'Аккаунт ашу';

  @override
  String get haveAccount => 'Менде аккаунт бар';

  @override
  String get passwordNote =>
      'Құпиясөз тек bcrypt-хеш түрінде сақталады. Бес рет қате енгізілсе, аккаунт 15 минутқа бұғатталады.';

  @override
  String get regCreated => 'Аккаунт ашылды. Сол арқылы кіріңіз.';

  @override
  String get regEmailTaken => 'Бұл поштамен аккаунт бар. Кіріп көріңіз.';

  @override
  String get regNotUniversity =>
      'Тек университет поштасымен (name@kbtu.kz) тіркелуге болады.';

  @override
  String get regTooShort => 'Құпиясөзде кемінде 8 таңба болуы керек.';

  @override
  String get regTooLong => 'Құпиясөз тым ұзын (ең көбі 72 таңба).';

  @override
  String get tabFeed => 'Таспа';

  @override
  String get tabExplore => 'Шолу';

  @override
  String get tabMyEvents => 'Іс-шараларым';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get logOut => 'Шығу';

  @override
  String get statRegistered => 'Тіркелдім';

  @override
  String get statWaiting => 'Күту тізімі';

  @override
  String get statFollowing => 'Жазылымдар';

  @override
  String get howItWorks => 'Qatys қалай жұмыс істейді';

  @override
  String get aboutQatys => 'Qatys туралы';

  @override
  String get aboutText =>
      'ҚБТУ-дың барлық іс-шарасы бір таспада, жарияланған сәтте хабарлама келеді. «Ақпараттық жүйелер негіздері» курсының семестрлік жобасы, 2026 күз.';

  @override
  String get signOutPhone => 'Осы телефоннан шығу';

  @override
  String get signOutPhoneHint =>
      'Телефоннан аккаунтыңызды, сақталған іс-шаралар мен хабарламаларды өшіреді.';

  @override
  String get how1 => 'Өзіңізге керек клубтар мен кеңселерге жазылыңыз.';

  @override
  String get how2 => 'Іс-шара жарияланған сәтте хабарлама алыңыз.';

  @override
  String get how3 =>
      'Бір түртумен тіркеліңіз. Орын болмаса, күту тізіміне тұрыңыз.';

  @override
  String get how4 =>
      'Біреу бас тартты ма? Күту тізіміндегі біріншіге орын мен хабарлама беріледі.';

  @override
  String get notifications => 'Хабарламалар';

  @override
  String get notifUnavailable => 'Бұл нұсқада қолжетімсіз';

  @override
  String get notifOn => 'Қосулы: әр жаңа іс-шара туралы хабарлама келеді';

  @override
  String get notifOff => 'Өшірулі: қосу үшін түртіңіз';

  @override
  String get feedServerProblem =>
      'Серверде ақау. Соңғы сақталған іс-шаралар көрсетілді.';

  @override
  String savedEventsFrom(String date) {
    return '$date кезіндегі сақталған іс-шаралар.';
  }

  @override
  String pendingOne(String title) {
    return '«$title»: жіберуді күтуде.';
  }

  @override
  String pendingMany(int count) {
    return '$count әрекет жіберуді күтуде.';
  }

  @override
  String get feedEmptyTitle => 'Алдағы іс-шаралар жоқ';

  @override
  String get feedEmptyText =>
      'Жазылған қауымдастықтардың іс-шаралары жарияланған бойда осында шығады. Хабарлама да келеді.';

  @override
  String get findCommunities => 'Қауымдастық табу';

  @override
  String get nothingHere => 'Мұнда ештеңе жоқ';

  @override
  String get filterMineEmpty =>
      'Бұл іс-шаралардың ешқайсысына әлі тіркелмегенсіз.';

  @override
  String get filterOpenEmpty => 'Қазір таспадағы барлық іс-шарада орын жоқ.';

  @override
  String get showAllEvents => 'Барлық іс-шараны көрсету';

  @override
  String get loadMore => 'Тағы жүктеу';

  @override
  String get yourFeed => 'Сіздің таспаңыз';

  @override
  String feedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Жазылған қауымдастықтарда тіркеу ашық $count іс-шара',
    );
    return '$_temp0';
  }

  @override
  String get goodNight => 'Қайырлы түн';

  @override
  String get goodMorning => 'Қайырлы таң';

  @override
  String get goodAfternoon => 'Қайырлы күн';

  @override
  String get goodEvening => 'Қайырлы кеш';

  @override
  String greetingName(String hello, String name) {
    return '$hello, $name';
  }

  @override
  String greetingDate(String date) {
    return '$date · ҚБТУ-да не болып жатыр';
  }

  @override
  String get filterAll => 'Барлығы';

  @override
  String get filterOpen => 'Орын бар';

  @override
  String get filterMine => 'Менің тіркелулерім';

  @override
  String get pillCancelled => 'Тоқтатылды';

  @override
  String get pillRegistered => 'Тіркелдіңіз ✓';

  @override
  String get pillWaiting => 'Күту тізімі';

  @override
  String pillWaitingPos(int position) {
    return 'Күту тізімі · №$position';
  }

  @override
  String cardStarts(String date) {
    return 'Басталуы $date';
  }

  @override
  String cardMoved(String date) {
    return 'Ауыстырылды · бұрын $date';
  }

  @override
  String get cardCancelled => 'Ұйымдастырушы бұл іс-шараны тоқтатты.';

  @override
  String cardRegisterBy(String date, String left) {
    return 'Тіркеу $date дейін ($left)';
  }

  @override
  String get cardFull => 'Орын жоқ · күту тізімі ашық';

  @override
  String cardFree(int free, int limit) {
    return '$limit орынның $free бос';
  }

  @override
  String get leftClosed => 'жабық';

  @override
  String leftDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n күннен кейін',
    );
    return '$_temp0';
  }

  @override
  String leftHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сағаттан кейін',
    );
    return '$_temp0';
  }

  @override
  String leftMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n минуттан кейін',
    );
    return '$_temp0';
  }

  @override
  String get agoJustNow => 'жаңа ғана';

  @override
  String agoMinutes(int n) {
    return '$n мин бұрын';
  }

  @override
  String agoHours(int n) {
    return '$n сағ бұрын';
  }

  @override
  String get agoYesterday => 'кеше';

  @override
  String agoDays(int n) {
    return '$n күн бұрын';
  }

  @override
  String get eventTitle => 'Іс-шара';

  @override
  String get eventGone => 'Бұл іс-шара енді жарияланбаған.';

  @override
  String get cancelledNotice =>
      'Ұйымдастырушы тоқтатты. Іс-шара өтпейді, басқа ештеңе істеудің қажеті жоқ.';

  @override
  String movedNotice(String now, String was) {
    return '$now уақытына ауыстырылды (бұрын $was).';
  }

  @override
  String get factRegisterBy => 'Тіркеу мерзімі';

  @override
  String get factFreePlaces => 'Бос орындар';

  @override
  String get freeNone => 'Жоқ — күту тізімі ашық';

  @override
  String freeOf(int free, int limit) {
    return '$limit ішінен $free';
  }

  @override
  String get factStarts => 'Басталуы';

  @override
  String get factWhere => 'Қай жерде';

  @override
  String get noDescription => 'Сипаттама жоқ.';

  @override
  String posterOf(String title) {
    return 'Афиша: $title';
  }

  @override
  String get eventCancelled => 'Іс-шара тоқтатылды';

  @override
  String get eventCancelledReleased => 'Іс-шара тоқтатылды · орныңыз босатылды';

  @override
  String get pendingRegister => 'Тіркелу офлайн сақталды — әлі жіберілген жоқ.';

  @override
  String get pendingCancel => 'Бас тарту офлайн сақталды — әлі жіберілген жоқ.';

  @override
  String checkedInAt(String time) {
    return 'Кіреберісте $time белгіленді';
  }

  @override
  String get rateEvent => 'Іс-шараны бағалау';

  @override
  String get yourRating => 'Сіздің бағаңыз';

  @override
  String get notCheckedIn =>
      'Сізді кіреберісте белгілемеді, сондықтан іс-шараны бағалау мүмкін емес.';

  @override
  String get ticket => 'Билет';

  @override
  String get cancelRegistration => 'Тіркелуден бас тарту';

  @override
  String get onWaitingList => 'Сіз күту тізіміндесіз.';

  @override
  String waitingNumber(int position) {
    return 'Сіз күту тізімінде №$position.';
  }

  @override
  String get leaveWaiting => 'Күту тізімінен шығу';

  @override
  String get registrationClosed => 'Тіркеу жабық';

  @override
  String get joinWaiting => 'Күту тізіміне тұру';

  @override
  String get register => 'Тіркелу';

  @override
  String get cancelDialogTitle => 'Тіркелуден бас тартасыз ба?';

  @override
  String get cancelDialogBody =>
      'Орныңыз күту тізіміндегі келесі студентке беріледі.';

  @override
  String get keepPlace => 'Орнымды сақтау';

  @override
  String get msgSavedRemoved => 'Сақталған әрекет өшірілді.';

  @override
  String get msgSavedOffline =>
      'Сервермен байланыс жоқ. Сақталды — сервер қолжетімді болған бойда жіберіледі.';

  @override
  String get msgRegistered => 'Сіз тіркелдіңіз.';

  @override
  String msgWaitListed(int position) {
    return 'Орын жоқ. Сіз күту тізімінде №$position — орын босаса, хабарлама келеді.';
  }

  @override
  String get msgAlreadyRegistered => 'Сіз бұрыннан тіркелгенсіз.';

  @override
  String get msgRegClosed => 'Бұл іс-шараға тіркеу жабық.';

  @override
  String get msgRegEventCancelled =>
      'Ұйымдастырушы іс-шараны тоқтатты, тіркеу жабық.';

  @override
  String get msgCancelled => 'Тіркелуден бас тартылды.';

  @override
  String get msgNotRegistered => 'Сіз бұл іс-шараға тіркелмегенсіз.';

  @override
  String get msgEventStarted =>
      'Іс-шара басталып кетті, енді бас тарту мүмкін емес.';

  @override
  String get msgEventCancelledReleased =>
      'Ұйымдастырушы іс-шараны толық тоқтатты, орныңыз босатылды.';

  @override
  String get msgAlreadyCheckedIn =>
      'Сізді кіреберісте белгіледі, орын сіздікі.';

  @override
  String get refreshTicket => 'Билетті жаңарту';

  @override
  String get noTicketYet => 'Билет әзірге жоқ';

  @override
  String get noTicketWaiting =>
      'Сіз күту тізіміндесіз. Орын босаған бойда билет осында шығады — хабарлама келеді.';

  @override
  String get ticketCancelledText =>
      'Ұйымдастырушы іс-шараны тоқтатты. Билет қажет емес.';

  @override
  String get notRegistered => 'Сіз тіркелмегенсіз';

  @override
  String get notRegisteredText =>
      'Алдымен іс-шараға тіркеліңіз — билет расталған орынмен бірге беріледі.';

  @override
  String get ticketNotLoaded => 'Билет жүктелмеді';

  @override
  String get ticketNoConnection =>
      'Сервермен байланыс жоқ. Билетті бір рет онлайн ашсаңыз, ол телефонда сақталады.';

  @override
  String get ticketServerError =>
      'Серверде қате шықты. Қайталау үшін төмен тартыңыз.';

  @override
  String get ticketOffline => 'Офлайн көшірме — кіреберісте жарамды.';

  @override
  String get ticketQr => 'Билеттің QR-коды';

  @override
  String get code => 'Код';

  @override
  String codeSpoken(String code) {
    return 'Код $code';
  }

  @override
  String showAtDoor(String date) {
    return 'Кіреберісте көрсетіңіз. Белгілеу $date ашылады.';
  }

  @override
  String get ticketFootnote =>
      'Бір билет — бір адамға бір рет кіру. Сканер оқымаса, экран жарықтығын арттырыңыз.';

  @override
  String get rating1 => 'Нашар';

  @override
  String get rating2 => 'Орташа';

  @override
  String get rating3 => 'Жақсы';

  @override
  String get rating4 => 'Өте жақсы';

  @override
  String get rating5 => 'Керемет';

  @override
  String get feedbackNotSent =>
      'Жіберілмеді: сервермен байланыс жоқ. Қайталап көріңіз.';

  @override
  String howWas(String title) {
    return '«$title» қалай өтті?';
  }

  @override
  String get feedbackAnonymous =>
      'Ұйымдастырушы бағаңыз бен пікіріңізді көреді, атыңызды емес.';

  @override
  String starTooltip(int star, String word) {
    return '5-тен $star — $word';
  }

  @override
  String get tapAStar => 'Жұлдызды түртіңіз';

  @override
  String get commentLabel => 'Пікір (міндетті емес)';

  @override
  String get commentHint => 'Не ұнады, нені жақсарту керек';

  @override
  String get sendRating => 'Бағаны жіберу';

  @override
  String get ratingFinal => 'Жіберілген бағаны өзгерту мүмкін емес.';

  @override
  String fbThanks(int rating, String word) {
    return 'Рахмет! Бағаңыз: 5-тен $rating ($word).';
  }

  @override
  String get fbNotCheckedIn =>
      'Іс-шараны тек кіреберісте белгіленген студенттер бағалай алады.';

  @override
  String get fbTooEarly => 'Бағалау іс-шара аяқталғанда ашылады.';

  @override
  String get fbAlready => 'Сіз бұл іс-шараны бағалап қойдыңыз.';

  @override
  String get fbCancelled => 'Іс-шара тоқтатылды, оны бағалау мүмкін емес.';

  @override
  String starsLabel(int rating) {
    return '5 жұлдыздың $rating';
  }

  @override
  String get refreshMyEvents => 'Іс-шараларымды жаңарту';

  @override
  String get noRegistrations => 'Тіркелу әзірге жоқ';

  @override
  String get noRegistrationsText =>
      'Іс-шараға тіркелсеңіз, ол осында шығады — орын болмаса, күту тізіміндегі нөміріңізбен.';

  @override
  String get browseFeed => 'Таспаны ашу';

  @override
  String get sectionUpcoming => 'Алдағы';

  @override
  String get sectionCancelled => 'Тоқтатылғандар';

  @override
  String get sectionPast => 'Өткендер';

  @override
  String get checkedIn => 'Белгіленді';

  @override
  String get showTicket => 'Билетті көрсету';

  @override
  String get inboxEmptyTitle => 'Хабарламалар әзірге жоқ';

  @override
  String get inboxEmptyText =>
      'Мұнда жазылған қауымдастықтардың жаңа іс-шаралары, күту тізімінен берілген орын, тоқтатылған не ауыстырылған іс-шара және қауымдастық өтінішіңізге жауап шығады.';

  @override
  String get inboxLoadFailed => 'Хабарламаларды жүктеу мүмкін болмады.';

  @override
  String nPromoted(String title) {
    return 'Сізге орын берілді: $title';
  }

  @override
  String nCancelled(String title) {
    return 'Тоқтатылды: $title';
  }

  @override
  String nMoved(String title) {
    return 'Ауыстырылды: $title';
  }

  @override
  String nMovedNow(String title, String date) {
    return 'Ауыстырылды: $title · енді $date';
  }

  @override
  String nApproved(String name) {
    return 'Мақұлданды: $name енді қауымдастық';
  }

  @override
  String get studentUnion => 'Студенттер одағы';

  @override
  String get newBadge => 'Жаңа';

  @override
  String notificationsNew(int count) {
    return 'Хабарламалар, жаңасы: $count';
  }

  @override
  String get refreshCommunities => 'Қауымдастықтарды жаңарту';

  @override
  String get requestCommunity => 'Қауымдастық ұсыну';

  @override
  String get searchHint => 'Клубтар мен кеңселерді іздеу';

  @override
  String get nothingFound => 'Ештеңе табылмады';

  @override
  String get nothingFoundHint =>
      'Басқа сөзді көріңіз, мысалы «club» немесе «career».';

  @override
  String requestSent(String name) {
    return '«$name» өтініші жіберілді. Студенттер одағы оны қарайды.';
  }

  @override
  String get myRequests => 'Менің өтініштерім';

  @override
  String get following => 'Жазылғансыз';

  @override
  String get discover => 'Жаңасын табыңыз';

  @override
  String get confirmedBySU => 'Студенттер одағы растаған';

  @override
  String followers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n жазылушы',
    );
    return '$_temp0';
  }

  @override
  String openEventsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ашық іс-шара',
    );
    return '$_temp0';
  }

  @override
  String get community => 'Қауымдастық';

  @override
  String get notConfirmedYet => 'Студенттер одағы әлі растамаған';

  @override
  String get followingNote =>
      'Оның іс-шаралары таспаңызда, әр жаңасы туралы хабарлама келеді.';

  @override
  String get followNote =>
      'Іс-шараларын таспада көру және әр жаңасы туралы хабарлама алу үшін жазылыңыз.';

  @override
  String get openEvents => 'Ашық іс-шаралар';

  @override
  String get noOpenEvents => 'Қазір ашық іс-шара жоқ';

  @override
  String get noOpenEventsText =>
      'Жаңа іс-шаралар жарияланған бойда осында шығады.';

  @override
  String get eventsLoadFailed => 'Іс-шараларды жүктеу мүмкін болмады.';

  @override
  String get inReview => 'Қаралуда';

  @override
  String get followNoConnection => 'Сервермен байланыс жоқ. Қайталап көріңіз.';

  @override
  String get followFailed => 'Өзгерту мүмкін болмады. Қайталап көріңіз.';

  @override
  String get followingButton => 'Жазылдым';

  @override
  String get follow => 'Жазылу';

  @override
  String get requestNameTaken => 'Мұндай атаумен қауымдастық бар.';

  @override
  String get requestLimit =>
      'Сізде қаралып жатқан 3 өтініш бар. Студенттер одағы біреуіне жауап бергенше күтіңіз.';

  @override
  String get requestNoConnection =>
      'Сервермен байланыс жоқ. Өтініш әлі жіберілген жоқ.';

  @override
  String get nameLabel => 'Атауы';

  @override
  String get nameHint => 'Мысалы: Chess Club';

  @override
  String get atLeast3 => 'Кемінде 3 таңба.';

  @override
  String get descLabel => 'Немен айналысады? (міндетті емес)';

  @override
  String get descHint =>
      'Апта сайынғы блиц-турнирлер мен жаңадан бастаушыларға сабақ';

  @override
  String get requestsMax => 'Сізде қаралып жатқан 3 өтініш бар — бұл ең көбі.';

  @override
  String requestsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Басқалары қаралып жатқанда тағы $n өтініш жібере аласыз.',
    );
    return '$_temp0';
  }

  @override
  String get sendToSU => 'Студенттер одағына жіберу';

  @override
  String get howItWorksTitle => 'Бұл қалай жұмыс істейді';

  @override
  String get reqStep1 =>
      'Сіз қауымдастықтың атауы мен немен айналысатынын жібересіз.';

  @override
  String get reqStep2 =>
      'Студенттер одағының модераторы өтінішті мақұлдайды не қабылдамайды.';

  @override
  String get reqStep3 =>
      'Мақұлданса: хабарлама аласыз және іс-шараларды админ панельде жариялайсыз. Иесі — сіз.';

  @override
  String get statusApproved => 'Мақұлданды';

  @override
  String get statusRejected => 'Қабылданбады';

  @override
  String reqSentAt(String date) {
    return '$date жіберілді. Студенттер одағы осында және хабарламамен жауап береді.';
  }

  @override
  String reqApprovedAt(String date) {
    return '$date мақұлданды. Іс-шараларын админ панельде жариялаңыз.';
  }

  @override
  String reqRejectedAt(String date) {
    return '$date қабылданбады.';
  }

  @override
  String reqReason(String reason) {
    return 'Себебі: $reason';
  }

  @override
  String get announcements => 'Хабарландырулар';

  @override
  String get happeningOnCampus => 'Кампуста не болып жатыр';

  @override
  String get annFull => 'Орын жоқ · күту тізіміне тұрыңыз';

  @override
  String annPlacesLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n орын қалды',
    );
    return '$_temp0';
  }

  @override
  String get closesToday => 'Бүгін жабылады';

  @override
  String get notifPromptTitle => 'Хабарламаларды қосу керек пе?';

  @override
  String get notifPromptBody =>
      'Жазылған қауымдастығыңыз іс-шара жариялаған сәтте хабарлаймыз — орын біткенше тіркеліп үлгересіз.';

  @override
  String get notNow => 'Қазір емес';

  @override
  String get turnOn => 'Қосу';

  @override
  String get adminPanel => 'Әкімші панелі';

  @override
  String get admRoleModerator =>
      'Студенттік кеңес модераторы: барлық қауымдастықтар';

  @override
  String get admRoleOwner => 'Қауымдастықтарыңыздың ұйымдастырушысы';

  @override
  String get admTabOverview => 'Шолу';

  @override
  String get admTabEvents => 'Іс-шаралар';

  @override
  String get admTabCommunities => 'Қауымдастықтар';

  @override
  String get admTabStudents => 'Студенттер';

  @override
  String get admTabAnalytics => 'Талдау';

  @override
  String get admScanTickets => 'Билеттерді сканерлеу';

  @override
  String get admNoCheckInNow =>
      'Қазір кіру ашық іс-шара жоқ. Кіру басталуға 3 сағат қалғанда ашылады.';

  @override
  String get admChooseEvent => 'Қай іс-шара?';

  @override
  String admPendingRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count қауымдастық өтінімі шешім күтуде',
    );
    return '$_temp0';
  }

  @override
  String get admNewEvent => 'Жаңа іс-шара';

  @override
  String get admEditEvent => 'Іс-шараны өзгерту';

  @override
  String get admOpenEvents => 'Тіркелу ашық';

  @override
  String get admPublishedEvents => 'Жарияланған іс-шаралар';

  @override
  String get admCancelledEvents => 'Тоқтатылған іс-шаралар';

  @override
  String get admCommunities => 'Қауымдастықтар';

  @override
  String get admSubscribers => 'Жазылушылар';

  @override
  String get admConfirmed => 'Расталған';

  @override
  String get admWaiting => 'Күту тізімі';

  @override
  String get admWaitingList => 'Күту тізімі (кезек бойынша)';

  @override
  String get admAttended => 'Келгендер (белгіленген)';

  @override
  String get admPushesSent => 'Жеткізілген push';

  @override
  String get admStudents => 'Студенттер';

  @override
  String get admDevices => 'Push қосылған телефондар';

  @override
  String get admPushLog => 'Push журналы';

  @override
  String admPushLogHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count әлі жеткізілмеді',
      zero: 'Барлық push жеткізілді',
    );
    return '$_temp0';
  }

  @override
  String get admPushTest => 'Сынақ push жіберу';

  @override
  String get admPushTestHint => 'Аккаунтыңызға кірген барлық телефонға';

  @override
  String admPushTestResult(int sent, int devices) {
    return 'Сынақ push: $devices телефонның $sent-і қабылдады.';
  }

  @override
  String get admPushTestOff => 'Бұл серверде push бапталмаған (FCM).';

  @override
  String admUpdatedAt(String time) {
    return '$time жаңартылды. Жаңарту үшін төмен тартыңыз.';
  }

  @override
  String get admStateOpen => 'Тіркелу ашық';

  @override
  String get admStateClosed => 'Тіркелу жабық';

  @override
  String get admStateLive => 'Қазір өтуде';

  @override
  String get admStateFinished => 'Аяқталды';

  @override
  String get admStateCancelled => 'Тоқтатылды';

  @override
  String get admStateDraft => 'Жоба';

  @override
  String get admFilterAll => 'Барлығы';

  @override
  String get admFilterUpcoming => 'Алдағы';

  @override
  String get admNoEvents => 'Мұнда іс-шара жоқ';

  @override
  String get admNoEventsHint =>
      'Қауымдастықтарыңыздың іс-шаралары осында шығады.';

  @override
  String get admNoEventsPublish =>
      'Жариялау үшін «Жаңа іс-шара» түймесін басыңыз: барлық жазылушыға push келеді.';

  @override
  String get admRating => 'Баға';

  @override
  String admRatingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count баға',
      zero: 'баға жоқ',
    );
    return '$_temp0';
  }

  @override
  String get admEvent => 'Іс-шара';

  @override
  String admMovedFrom(String date) {
    return '$date күнінен ауыстырылды';
  }

  @override
  String admDeadlineAt(String date) {
    return 'Тіркелу $date дейін';
  }

  @override
  String get admEdit => 'Өзгерту';

  @override
  String get admPosterAdd => 'Постер қосу';

  @override
  String get admPosterReplace => 'Постерді ауыстыру';

  @override
  String get admPosterRemove => 'Постерді жою';

  @override
  String get admPosterSaved => 'Постер сақталды.';

  @override
  String get admPosterRemoved => 'Постер жойылды.';

  @override
  String get admNotifyAgain => 'Қайта хабарлау';

  @override
  String admNotifyResult(int count, int queued) {
    return 'Жаңа жазылушыларға хабарланды: $count; қайта жіберілді: $queued.';
  }

  @override
  String get admFinishNow => 'Қазір аяқтау';

  @override
  String get admFinishTitle => 'Іс-шараны қазір аяқтау керек пе?';

  @override
  String get admFinishMessage =>
      'Іс-шара бірден аяқталады, қатысушылар оны бағалай алады. Кіру тағы 2 сағат ашық болады.';

  @override
  String get admFinished => 'Іс-шара аяқталды. Бағалау ашық.';

  @override
  String get admCancelEvent => 'Іс-шараны тоқтату';

  @override
  String get admCancelEventTitle => 'Бұл іс-шараны тоқтату керек пе?';

  @override
  String admCancelEventMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Тіркелген $count студентке push келеді. Мұны қайтару мүмкін емес.',
      zero: 'Әзірге ешкім тіркелмеген. Мұны қайтару мүмкін емес.',
    );
    return '$_temp0';
  }

  @override
  String admCancelledNotified(int count) {
    return 'Іс-шара тоқтатылды. Хабарланды: $count.';
  }

  @override
  String get admCancel => 'Болдырмау';

  @override
  String get admParticipants => 'Қатысушылар';

  @override
  String get admNoParticipants => 'Әзірге ешкім тіркелмеген.';

  @override
  String admCancelledRegistrations(int count) {
    return 'Тоқтатылған жазылулар ($count)';
  }

  @override
  String admCheckedInAt(String time) {
    return '$time кірді';
  }

  @override
  String get admFeedback => 'Пікірлер';

  @override
  String get admComments => 'Пікірлер (жасырын)';

  @override
  String get admSaved => 'Сақталды.';

  @override
  String get admPublished => 'Жарияланды. Жазылушыларға хабар жіберілуде.';

  @override
  String admPromoted(int count) {
    return 'Күту тізімінен ауыстырылды: $count.';
  }

  @override
  String admRescheduledNotified(int count) {
    return 'Жаңа уақыт туралы хабарланды: $count.';
  }

  @override
  String get admSave => 'Сақтау';

  @override
  String get admPublish => 'Жариялау';

  @override
  String get admCreate => 'Құру';

  @override
  String get admCommunity => 'Қауымдастық';

  @override
  String get admFormTitle => 'Атауы';

  @override
  String get admFormDescription => 'Сипаттама';

  @override
  String get admFormLocation => 'Орны';

  @override
  String get admFormLimit => 'Орын саны';

  @override
  String get admFormLimitHint =>
      'Орын көбейсе, студенттер күту тізімінен ауысады.';

  @override
  String get admFormLimitInvalid => '1-ден 10000-ға дейін';

  @override
  String get admFormRequired => 'Міндетті';

  @override
  String get admFormStarts => 'Басталуы';

  @override
  String get admFormDeadline => 'Тіркелу мерзімі';

  @override
  String get admFormEnds => 'Аяқталуы';

  @override
  String get admFormEndsDefault => 'Басталғаннан кейін 2 сағат';

  @override
  String get admFormPick => 'Таңдау';

  @override
  String get admFormTimesRequired =>
      'Басталуын және тіркелу мерзімін таңдаңыз.';

  @override
  String get admFormTimesLocked =>
      'Іс-шара аяқталды: уақытын енді өзгертуге болмайды.';

  @override
  String get admFormRescheduleNote =>
      'Жаңа басталу уақыты барлық тіркелгенге push жібереді.';

  @override
  String get admRequests => 'Өтінімдер';

  @override
  String get admNoCommunities => 'Әзірге қауымдастық жоқ.';

  @override
  String get admConfirmedCommunity => 'Расталған';

  @override
  String get admPendingCommunity => 'Күтуде';

  @override
  String get admRejectedCommunity => 'Қабылданбады';

  @override
  String admOwner(String name, String email) {
    return 'Иесі: $name ($email)';
  }

  @override
  String admRequestedAt(String date) {
    return 'Өтінім: $date';
  }

  @override
  String admCommunityCounts(int followers, int events, int open) {
    return 'Жазылушы: $followers · іс-шара: $events · ашық: $open';
  }

  @override
  String admRejectReason(String reason) {
    return 'Себебі: $reason';
  }

  @override
  String get admApprove => 'Мақұлдау';

  @override
  String get admReject => 'Қабылдамау';

  @override
  String get admApprovedDone => 'Мақұлданды. Иесіне push келеді.';

  @override
  String get admRejectedDone =>
      'Қабылданбады. Студент себебін қосымшада көреді.';

  @override
  String get admRejectTitle => 'Өтінімді қабылдамау керек пе?';

  @override
  String get admRejectHint => 'Студентке себебі (міндетті емес)';

  @override
  String get admNewCommunity => 'Жаңа қауымдастық';

  @override
  String get admEditCommunity => 'Қауымдастықты өзгерту';

  @override
  String get admCommunityName => 'Атауы';

  @override
  String get admOwnerEmail => 'Иесінің поштасы';

  @override
  String get admOwnerEmailHint =>
      'Бұл аккаунт қауымдастық іс-шараларын жариялайды';

  @override
  String get admConfirmedSwitch => 'Студенттік кеңес растаған';

  @override
  String get admConfirmedSwitchHint =>
      'Тек расталған қауымдастық іс-шара жариялай алады';

  @override
  String get admCommunityCreated => 'Қауымдастық құрылды.';

  @override
  String get admSearchStudents => 'Аты немесе поштасы';

  @override
  String get admNoStudents => 'Ешкім табылмады';

  @override
  String get admNoStudentsHint =>
      'Аттың немесе поштаның бір бөлігін жазып көріңіз.';

  @override
  String admStudentCounts(int subs, int regs, int devices, int owned) {
    return 'Жазылым $subs · тіркелу $regs · телефон $devices · қауымдастық $owned';
  }

  @override
  String get admModeratorRole => 'Студенттік кеңес модераторы';

  @override
  String get admRoleGranted => 'Модератор рөлі берілді.';

  @override
  String get admRoleRemoved => 'Модератор рөлі алынды.';

  @override
  String get admUnlock => 'Бұғаттан шығару';

  @override
  String get admUnlocked => 'Аккаунт бұғаттан шығарылды.';

  @override
  String get admNoAnalytics => 'Әзірге дерек жоқ';

  @override
  String get admNoAnalyticsHint =>
      'Қатысу мен бағалар алғашқы іс-шара басталғанда шығады.';

  @override
  String get admByCommunity => 'Қауымдастықтар бойынша';

  @override
  String get admByEvent => 'Іс-шаралар бойынша';

  @override
  String admEventsHeld(int finished) {
    String _temp0 = intl.Intl.pluralLogic(
      finished,
      locale: localeName,
      other: 'Өткен іс-шаралар · аяқталғаны $finished',
    );
    return '$_temp0';
  }

  @override
  String get admAttendance => 'Қатысу';

  @override
  String get admNoShow => 'Келмегендер';

  @override
  String admAttendedOf(int attended, int registered) {
    return '$registered адамның $attended-і келді';
  }

  @override
  String get admNoPushes => 'Әзірге push жоқ';

  @override
  String get admNoPushesHint =>
      'Push іс-шараны жариялағанда, ауыстырғанда немесе тоқтатқанда жіберіледі.';

  @override
  String get admKindPublished => 'Жаңа іс-шара';

  @override
  String get admKindPromoted => 'Күту тізімінен орын';

  @override
  String get admKindCancelled => 'Тоқтатылды';

  @override
  String get admKindRescheduled => 'Ауыстырылды';

  @override
  String get admKindApproved => 'Қауымдастық мақұлданды';

  @override
  String admNotSent(int devices) {
    String _temp0 = intl.Intl.pluralLogic(
      devices,
      locale: localeName,
      other: 'Әлі жеткізілмеді',
      zero: 'Жеткізілмеді: push қосылған телефон жоқ',
    );
    return '$_temp0';
  }

  @override
  String admSentAt(String date) {
    return 'Жеткізілді: $date';
  }

  @override
  String get admCheckInTitle => 'Іс-шараға кіру';

  @override
  String get admCheckManual =>
      'Камера жоқ па? Билеттегі 6 таңбалы кодты енгізіңіз';

  @override
  String get admCheckCodeHint => 'мысалы K7Q2XM';

  @override
  String get admCheckButton => 'Тексеру';

  @override
  String get admCheckIdle => 'Камераны QR билетке бағыттаңыз';

  @override
  String get admCheckIdleDetail =>
      'Студент «Менің іс-шараларым» → «Билет» ашады.';

  @override
  String get admCheckWelcome => 'Қош келдіңіз! Кіргізуге болады.';

  @override
  String get admCheckAlready => 'Билет қолданылған';

  @override
  String admCheckAlreadyDetail(String name, String time) {
    return '$name $time кірген.';
  }

  @override
  String get admCheckInvalid => 'Бұл Qatys билеті емес';

  @override
  String get admCheckInvalidDetail => 'Код қате немесе QR жалған.';

  @override
  String get admCheckOtherEvent => 'Басқа іс-шараның билеті';

  @override
  String get admCheckOtherEventDetail =>
      'Билет шынайы, бірақ бұл іс-шараға емес.';

  @override
  String get admCheckNotConfirmed => 'Орын жоқ';

  @override
  String get admCheckNotConfirmedDetail =>
      'Студент күту тізімінде немесе жазылуын тоқтатқан.';

  @override
  String get admCheckNotOpen => 'Кіру әлі ашылмаған';

  @override
  String admCheckOpensAt(String date) {
    return '$date ашылады.';
  }

  @override
  String get admCheckClosed => 'Кіру жабылды';

  @override
  String get admTorch => 'Шам';

  @override
  String get admCameraDenied =>
      'Qatys камераға рұқсаты жоқ. Баптауларда рұқсат етіңіз немесе төменге кодты енгізіңіз.';

  @override
  String get admCameraError =>
      'Камераны іске қосу мүмкін болмады. Төменге кодты енгізіңіз.';

  @override
  String get admErrNotAdmin =>
      'Бұл аккаунт модератор емес және қауымдастығы жоқ.';

  @override
  String get admErrModeratorOnly =>
      'Мұны тек Студенттік кеңес модераторы істей алады.';

  @override
  String get admErrNotYourCommunity => 'Бұл басқа қауымдастықтың іс-шарасы.';

  @override
  String get admErrNotConfirmedAdmin =>
      'Тек расталған қауымдастық иесі жариялай алады.';

  @override
  String get admErrOwnRequest => 'Өз өтініміңізді басқа модератор қарайды.';

  @override
  String get admErrNotPending => 'Бұл өтінім қаралып қойған.';

  @override
  String get admErrNameTaken => 'Мұндай атаумен қауымдастық бар.';

  @override
  String get admErrStudentNotFound => 'Мұндай поштамен аккаунт жоқ.';

  @override
  String get admErrNotFound => 'Табылмады. Жойылған болуы мүмкін.';

  @override
  String get admErrEventCancelled => 'Іс-шара тоқтатылған.';

  @override
  String get admErrEventStarted =>
      'Іс-шара басталып кетті: оны тоқтатуға болмайды.';

  @override
  String get admErrEventNotStarted => 'Іс-шара әлі басталмаған.';

  @override
  String get admErrEventFinished => 'Іс-шара аяқталып қойған.';

  @override
  String get admErrLimitBelow =>
      'Орын расталған студенттерден аз: ешкім орнын жоғалтпауы керек.';

  @override
  String get admErrDeadlinePast => 'Тіркелу мерзімі өтіп кеткен.';

  @override
  String get admErrDeadlineAfterStart =>
      'Тіркелу іс-шара басталғанға дейін жабылуы керек.';

  @override
  String get admErrStartPast => 'Жаңа басталу уақыты өтіп кеткен.';

  @override
  String get admErrEndBeforeStart => 'Аяқталуы басталуынан кейін болуы керек.';

  @override
  String get admErrOwnRole => 'Өзіңізден модератор рөлін алуға болмайды.';

  @override
  String get admErrPosterTooLarge => 'Сурет 2 МБ-тан үлкен.';

  @override
  String get admErrPosterType => 'JPEG, PNG немесе WebP суретін қолданыңыз.';

  @override
  String get admErrTooMany => 'Әрекет тым көп. Бір минут күтіңіз.';

  @override
  String get admErrInvalid => 'Өрістерді тексеріңіз: бірдеңе дұрыс емес.';

  @override
  String admErrCode(String code) {
    return 'Сервер бас тартты: $code';
  }

  @override
  String get searchTitle => 'Іздеу';

  @override
  String get searchEverythingHint => 'Клубтар, іс-шаралар, орындар';

  @override
  String get searchPromptTitle => 'Клубтар мен іс-шараларды табыңыз';

  @override
  String get searchPromptHint =>
      'Кемінде 2 әріп енгізіңіз: клуб, іс-шара, аудитория немесе тақырып.';

  @override
  String get searchNothingHint =>
      'Басқа сөзді көріңіз немесе жазылуын тексеріңіз.';

  @override
  String get searchAll => 'Барлығы';

  @override
  String get searchCommunities => 'Қауымдастықтар';

  @override
  String get searchEvents => 'Іс-шаралар';

  @override
  String get searchClear => 'Тазалау';

  @override
  String get admDeleteEvent => 'Іс-шараны жою';

  @override
  String get admDeleteEventTitle => 'Бұл іс-шараны жою керек пе?';

  @override
  String get admDeleteEventMessage =>
      'Іс-шара, оның постері мен хабарламалары біржола жойылады. Тек ешкім жазылмаған іс-шараны жоюға болады.';

  @override
  String get admEventDeleted => 'Іс-шара жойылды.';

  @override
  String get admErrHasRegistrations =>
      'Бұл іс-шараға студенттер жазылған. Оның орнына іс-шараны тоқтатыңыз: олар push алады.';
}
