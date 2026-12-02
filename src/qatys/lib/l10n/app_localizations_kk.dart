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
}
