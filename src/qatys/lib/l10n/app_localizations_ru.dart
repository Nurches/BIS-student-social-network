// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTagline => 'Все события КБТУ в одной ленте';

  @override
  String get errNoConnection =>
      'Нет связи с сервером. Проверьте страницу входа Wi-Fi или включите мобильный интернет.';

  @override
  String get errServerRetry =>
      'На сервере что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get errServer => 'На сервере что-то пошло не так.';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get retry => 'Повторить';

  @override
  String get refresh => 'Обновить';

  @override
  String get sendNow => 'Отправить сейчас';

  @override
  String get open => 'Открыть';

  @override
  String get undo => 'Отменить';

  @override
  String get newEventPush => 'Новое событие';

  @override
  String newEventTitle(String title) {
    return 'Новое событие: $title';
  }

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Язык телефона';

  @override
  String get loginWelcome => 'С возвращением';

  @override
  String get loginSubtitle => 'Войдите с университетским аккаунтом';

  @override
  String get fieldUniversityEmail => 'Университетская почта';

  @override
  String get fieldPassword => 'Пароль';

  @override
  String get hidePassword => 'Скрыть пароль';

  @override
  String get showPassword => 'Показать пароль';

  @override
  String get enterPassword => 'Введите пароль';

  @override
  String get signIn => 'Войти';

  @override
  String get goToSignUp => 'Впервые здесь? Создайте аккаунт';

  @override
  String demoMode(String email, String password) {
    return 'Демо-режим: $email / $password';
  }

  @override
  String get enterUniversityEmail => 'Введите университетскую почту';

  @override
  String get useUniversityEmail =>
      'Используйте университетскую почту (name@kbtu.kz)';

  @override
  String get loginWrong => 'Неверная почта или пароль.';

  @override
  String get loginNotUniversity =>
      'Войти можно только с университетским аккаунтом (name@kbtu.kz).';

  @override
  String loginLocked(String retry) {
    return 'Слишком много неудачных попыток. Аккаунт заблокирован. $retry';
  }

  @override
  String tryAgainInMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Попробуйте через $minutes минуты.',
      many: 'Попробуйте через $minutes минут.',
      few: 'Попробуйте через $minutes минуты.',
      one: 'Попробуйте через $minutes минуту.',
    );
    return '$_temp0';
  }

  @override
  String get signUpTitle => 'Создать аккаунт';

  @override
  String get signUpIntro =>
      'Присоединяйтесь к Qatys с почтой КБТУ. Подпишитесь на клубы, которые вам нравятся, и больше не пропускайте регистрацию.';

  @override
  String get fieldFullName => 'Имя и фамилия';

  @override
  String get enterName => 'Введите имя';

  @override
  String get atLeast8 => 'Не меньше 8 символов';

  @override
  String get repeatPassword => 'Повторите пароль';

  @override
  String get passwordsDiffer => 'Пароли не совпадают';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get haveAccount => 'У меня уже есть аккаунт';

  @override
  String get passwordNote =>
      'Пароль хранится только в виде bcrypt-хеша. После пяти неверных паролей аккаунт блокируется на 15 минут.';

  @override
  String get regCreated => 'Аккаунт создан. Войдите в него.';

  @override
  String get regEmailTaken => 'Аккаунт с этой почтой уже есть. Просто войдите.';

  @override
  String get regNotUniversity =>
      'Зарегистрироваться можно только с университетской почтой (name@kbtu.kz).';

  @override
  String get regTooShort => 'В пароле должно быть не меньше 8 символов.';

  @override
  String get regTooLong => 'Пароль слишком длинный (не больше 72 символов).';

  @override
  String get tabFeed => 'Лента';

  @override
  String get tabExplore => 'Обзор';

  @override
  String get tabMyEvents => 'Мои события';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get logOut => 'Выйти';

  @override
  String get statRegistered => 'Записан';

  @override
  String get statWaiting => 'Лист ожидания';

  @override
  String get statFollowing => 'Подписки';

  @override
  String get howItWorks => 'Как работает Qatys';

  @override
  String get aboutQatys => 'О Qatys';

  @override
  String get aboutText =>
      'Все события КБТУ в одной ленте и уведомление в момент публикации. Семестровый проект курса «Основы информационных систем», осень 2026.';

  @override
  String get signOutPhone => 'Выйти на этом телефоне';

  @override
  String get signOutPhoneHint =>
      'Удаляет с телефона ваш аккаунт, сохранённые события и уведомления.';

  @override
  String get how1 => 'Подпишитесь на нужные клубы и офисы.';

  @override
  String get how2 => 'Получайте уведомление в момент публикации события.';

  @override
  String get how3 =>
      'Записывайтесь в одно касание. Если мест нет — встаньте в лист ожидания.';

  @override
  String get how4 =>
      'Кто-то отменил запись? Первый в листе ожидания получает место и уведомление.';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notifUnavailable => 'Недоступно в этой сборке';

  @override
  String get notifOn => 'Включены: уведомление о каждом новом событии';

  @override
  String get notifOff => 'Выключены: нажмите, чтобы включить';

  @override
  String get feedServerProblem =>
      'На сервере проблема. Показаны последние сохранённые события.';

  @override
  String savedEventsFrom(String date) {
    return 'Сохранённые события от $date.';
  }

  @override
  String pendingOne(String title) {
    return '«$title»: ждёт отправки.';
  }

  @override
  String pendingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count действия ждут отправки.',
      many: '$count действий ждут отправки.',
      few: '$count действия ждут отправки.',
      one: '$count действие ждёт отправки.',
    );
    return '$_temp0';
  }

  @override
  String get feedEmptyTitle => 'Ближайших событий нет';

  @override
  String get feedEmptyText =>
      'События сообществ, на которые вы подписаны, появляются здесь сразу после публикации. Придёт и уведомление.';

  @override
  String get findCommunities => 'Найти сообщества';

  @override
  String get nothingHere => 'Здесь пусто';

  @override
  String get filterMineEmpty =>
      'Вы пока не записались ни на одно из этих событий.';

  @override
  String get filterOpenEmpty => 'Сейчас на всех событиях в ленте нет мест.';

  @override
  String get showAllEvents => 'Показать все события';

  @override
  String get loadMore => 'Загрузить ещё';

  @override
  String get yourFeed => 'Ваша лента';

  @override
  String feedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count события с открытой записью в ваших сообществах',
      many: '$count событий с открытой записью в ваших сообществах',
      few: '$count события с открытой записью в ваших сообществах',
      one: '$count событие с открытой записью в ваших сообществах',
    );
    return '$_temp0';
  }

  @override
  String get goodNight => 'Доброй ночи';

  @override
  String get goodMorning => 'Доброе утро';

  @override
  String get goodAfternoon => 'Добрый день';

  @override
  String get goodEvening => 'Добрый вечер';

  @override
  String greetingName(String hello, String name) {
    return '$hello, $name';
  }

  @override
  String greetingDate(String date) {
    return '$date · что происходит в КБТУ';
  }

  @override
  String get filterAll => 'Все';

  @override
  String get filterOpen => 'Есть места';

  @override
  String get filterMine => 'Мои записи';

  @override
  String get pillCancelled => 'Отменено';

  @override
  String get pillRegistered => 'Вы записаны ✓';

  @override
  String get pillWaiting => 'Лист ожидания';

  @override
  String pillWaitingPos(int position) {
    return 'Лист ожидания · №$position';
  }

  @override
  String cardStarts(String date) {
    return 'Начало $date';
  }

  @override
  String cardMoved(String date) {
    return 'Перенесено · было $date';
  }

  @override
  String get cardCancelled => 'Организатор отменил это событие.';

  @override
  String cardRegisterBy(String date, String left) {
    return 'Запись до $date ($left)';
  }

  @override
  String get cardFull => 'Мест нет · открыт лист ожидания';

  @override
  String cardFree(int free, int limit) {
    return 'Свободно $free из $limit мест';
  }

  @override
  String get leftClosed => 'закрыто';

  @override
  String leftDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'через $n дня',
      many: 'через $n дней',
      few: 'через $n дня',
      one: 'через $n день',
    );
    return '$_temp0';
  }

  @override
  String leftHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'через $n часа',
      many: 'через $n часов',
      few: 'через $n часа',
      one: 'через $n час',
    );
    return '$_temp0';
  }

  @override
  String leftMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'через $n минуты',
      many: 'через $n минут',
      few: 'через $n минуты',
      one: 'через $n минуту',
    );
    return '$_temp0';
  }

  @override
  String get agoJustNow => 'только что';

  @override
  String agoMinutes(int n) {
    return '$n мин назад';
  }

  @override
  String agoHours(int n) {
    return '$n ч назад';
  }

  @override
  String get agoYesterday => 'вчера';

  @override
  String agoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня назад',
      many: '$n дней назад',
      few: '$n дня назад',
      one: '$n день назад',
    );
    return '$_temp0';
  }

  @override
  String get eventTitle => 'Событие';

  @override
  String get eventGone => 'Это событие больше не опубликовано.';

  @override
  String get cancelledNotice =>
      'Отменено организатором. Событие не состоится, больше ничего делать не нужно.';

  @override
  String movedNotice(String now, String was) {
    return 'Перенесено на $now (было $was).';
  }

  @override
  String get factRegisterBy => 'Запись до';

  @override
  String get factFreePlaces => 'Свободные места';

  @override
  String get freeNone => 'Нет — открыт лист ожидания';

  @override
  String freeOf(int free, int limit) {
    return '$free из $limit';
  }

  @override
  String get factStarts => 'Начало';

  @override
  String get factWhere => 'Где';

  @override
  String get noDescription => 'Описания нет.';

  @override
  String posterOf(String title) {
    return 'Афиша: $title';
  }

  @override
  String get eventCancelled => 'Событие отменено';

  @override
  String get eventCancelledReleased =>
      'Событие отменено · ваше место освобождено';

  @override
  String get pendingRegister => 'Запись сохранена офлайн — ещё не отправлена.';

  @override
  String get pendingCancel => 'Отмена сохранена офлайн — ещё не отправлена.';

  @override
  String checkedInAt(String time) {
    return 'Отмечен на входе в $time';
  }

  @override
  String get rateEvent => 'Оценить событие';

  @override
  String get yourRating => 'Ваша оценка';

  @override
  String get notCheckedIn =>
      'Вас не отметили на входе, поэтому оценить событие нельзя.';

  @override
  String get ticket => 'Билет';

  @override
  String get cancelRegistration => 'Отменить запись';

  @override
  String get onWaitingList => 'Вы в листе ожидания.';

  @override
  String waitingNumber(int position) {
    return 'Вы №$position в листе ожидания.';
  }

  @override
  String get leaveWaiting => 'Выйти из листа ожидания';

  @override
  String get registrationClosed => 'Запись закрыта';

  @override
  String get joinWaiting => 'Встать в лист ожидания';

  @override
  String get register => 'Записаться';

  @override
  String get cancelDialogTitle => 'Отменить запись?';

  @override
  String get cancelDialogBody =>
      'Ваше место перейдёт следующему студенту из листа ожидания.';

  @override
  String get keepPlace => 'Оставить место';

  @override
  String get msgSavedRemoved => 'Сохранённое действие удалено.';

  @override
  String get msgSavedOffline =>
      'Нет связи с сервером. Сохранено — отправим, как только сервер станет доступен.';

  @override
  String get msgRegistered => 'Вы записаны.';

  @override
  String msgWaitListed(int position) {
    return 'Мест нет. Вы №$position в листе ожидания — придёт уведомление, если место освободится.';
  }

  @override
  String get msgAlreadyRegistered => 'Вы уже записаны.';

  @override
  String get msgRegClosed => 'Запись на это событие закрыта.';

  @override
  String get msgRegEventCancelled =>
      'Организатор отменил событие, запись закрыта.';

  @override
  String get msgCancelled => 'Запись отменена.';

  @override
  String get msgNotRegistered => 'Вы не были записаны на это событие.';

  @override
  String get msgEventStarted => 'Событие уже началось, отменить запись нельзя.';

  @override
  String get msgEventCancelledReleased =>
      'Организатор отменил всё событие, ваше место освобождено.';

  @override
  String get msgAlreadyCheckedIn => 'Вас уже отметили на входе, место за вами.';

  @override
  String get refreshTicket => 'Обновить билет';

  @override
  String get noTicketYet => 'Билета пока нет';

  @override
  String get noTicketWaiting =>
      'Вы в листе ожидания. Билет появится здесь, как только освободится место, — придёт уведомление.';

  @override
  String get ticketCancelledText =>
      'Организатор отменил событие. Билет не нужен.';

  @override
  String get notRegistered => 'Вы не записаны';

  @override
  String get notRegisteredText =>
      'Сначала запишитесь на событие — билет выдаётся с подтверждённым местом.';

  @override
  String get ticketNotLoaded => 'Билет не загружен';

  @override
  String get ticketNoConnection =>
      'Нет связи с сервером. Откройте билет один раз онлайн — и он останется на телефоне.';

  @override
  String get ticketServerError =>
      'На сервере что-то пошло не так. Потяните вниз, чтобы повторить.';

  @override
  String get ticketOffline => 'Офлайн-копия — на входе она работает.';

  @override
  String get ticketQr => 'QR-код билета';

  @override
  String get code => 'Код';

  @override
  String codeSpoken(String code) {
    return 'Код $code';
  }

  @override
  String showAtDoor(String date) {
    return 'Покажите на входе. Отметка открывается $date.';
  }

  @override
  String get ticketFootnote =>
      'Один билет — один вход для одного человека. Если сканер не читает код, прибавьте яркость экрана.';

  @override
  String get rating1 => 'Плохо';

  @override
  String get rating2 => 'Так себе';

  @override
  String get rating3 => 'Хорошо';

  @override
  String get rating4 => 'Очень хорошо';

  @override
  String get rating5 => 'Отлично';

  @override
  String get feedbackNotSent =>
      'Не отправлено: нет связи с сервером. Попробуйте ещё раз.';

  @override
  String howWas(String title) {
    return 'Как прошло «$title»?';
  }

  @override
  String get feedbackAnonymous =>
      'Организатор видит оценку и комментарий, но не ваше имя.';

  @override
  String starTooltip(int star, String word) {
    return '$star из 5 — $word';
  }

  @override
  String get tapAStar => 'Нажмите на звезду';

  @override
  String get commentLabel => 'Комментарий (необязательно)';

  @override
  String get commentHint => 'Что понравилось, что улучшить';

  @override
  String get sendRating => 'Отправить оценку';

  @override
  String get ratingFinal => 'После отправки оценку изменить нельзя.';

  @override
  String fbThanks(int rating, String word) {
    return 'Спасибо! Ваша оценка: $rating из 5 ($word).';
  }

  @override
  String get fbNotCheckedIn =>
      'Оценить событие могут только студенты, отмеченные на входе.';

  @override
  String get fbTooEarly => 'Оценка откроется после окончания события.';

  @override
  String get fbAlready => 'Вы уже оценили это событие.';

  @override
  String get fbCancelled => 'Событие отменено, оценить его нельзя.';

  @override
  String starsLabel(int rating) {
    return '$rating из 5 звёзд';
  }

  @override
  String get refreshMyEvents => 'Обновить мои события';

  @override
  String get noRegistrations => 'Записей пока нет';

  @override
  String get noRegistrationsText =>
      'Запишитесь на событие, и оно появится здесь — с вашим номером в листе ожидания, если мест нет.';

  @override
  String get browseFeed => 'Открыть ленту';

  @override
  String get sectionUpcoming => 'Предстоящие';

  @override
  String get sectionCancelled => 'Отменённые';

  @override
  String get sectionPast => 'Прошедшие';

  @override
  String get checkedIn => 'Отмечен';

  @override
  String get showTicket => 'Показать билет';

  @override
  String get inboxEmptyTitle => 'Уведомлений пока нет';

  @override
  String get inboxEmptyText =>
      'Здесь появляются новые события ваших сообществ, место из листа ожидания, отмена или перенос события и ответ на вашу заявку о сообществе.';

  @override
  String get inboxLoadFailed => 'Не удалось загрузить уведомления.';

  @override
  String nPromoted(String title) {
    return 'Вам досталось место: $title';
  }

  @override
  String nCancelled(String title) {
    return 'Отменено: $title';
  }

  @override
  String nMoved(String title) {
    return 'Перенесено: $title';
  }

  @override
  String nMovedNow(String title, String date) {
    return 'Перенесено: $title · теперь $date';
  }

  @override
  String nApproved(String name) {
    return 'Одобрено: $name теперь сообщество';
  }

  @override
  String get studentUnion => 'Студенческий союз';

  @override
  String get newBadge => 'Новое';

  @override
  String notificationsNew(int count) {
    return 'Уведомления, новых: $count';
  }

  @override
  String get refreshCommunities => 'Обновить сообщества';

  @override
  String get requestCommunity => 'Предложить сообщество';

  @override
  String get searchHint => 'Поиск клубов и офисов';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get nothingFoundHint =>
      'Попробуйте другое слово, например «club» или «career».';

  @override
  String requestSent(String name) {
    return 'Заявка «$name» отправлена. Студенческий союз её рассмотрит.';
  }

  @override
  String get myRequests => 'Мои заявки';

  @override
  String get following => 'Вы подписаны';

  @override
  String get discover => 'Откройте для себя';

  @override
  String get confirmedBySU => 'Подтверждено Студенческим союзом';

  @override
  String followers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n подписчика',
      many: '$n подписчиков',
      few: '$n подписчика',
      one: '$n подписчик',
    );
    return '$_temp0';
  }

  @override
  String openEventsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n открытого события',
      many: '$n открытых событий',
      few: '$n открытых события',
      one: '$n открытое событие',
    );
    return '$_temp0';
  }

  @override
  String get community => 'Сообщество';

  @override
  String get notConfirmedYet => 'Ещё не подтверждено Студенческим союзом';

  @override
  String get followingNote =>
      'Его события в вашей ленте, о каждом новом придёт уведомление.';

  @override
  String get followNote =>
      'Подпишитесь, чтобы видеть его события в ленте и получать уведомление о каждом новом.';

  @override
  String get openEvents => 'Открытые события';

  @override
  String get noOpenEvents => 'Сейчас открытых событий нет';

  @override
  String get noOpenEventsText =>
      'Новые события появятся здесь сразу после публикации.';

  @override
  String get eventsLoadFailed => 'Не удалось загрузить события.';

  @override
  String get inReview => 'На проверке';

  @override
  String get followNoConnection => 'Нет связи с сервером. Попробуйте ещё раз.';

  @override
  String get followFailed => 'Не получилось изменить. Попробуйте ещё раз.';

  @override
  String get followingButton => 'Подписан';

  @override
  String get follow => 'Подписаться';

  @override
  String get requestNameTaken => 'Сообщество с таким названием уже есть.';

  @override
  String get requestLimit =>
      'У вас уже 3 заявки на рассмотрении. Дождитесь ответа Студенческого союза хотя бы на одну.';

  @override
  String get requestNoConnection =>
      'Нет связи с сервером. Заявка ещё не отправлена.';

  @override
  String get nameLabel => 'Название';

  @override
  String get nameHint => 'Например: Chess Club';

  @override
  String get atLeast3 => 'Не меньше 3 символов.';

  @override
  String get descLabel => 'Чем оно будет заниматься? (необязательно)';

  @override
  String get descHint => 'Еженедельные блиц-турниры и уроки для новичков';

  @override
  String get requestsMax => 'У вас 3 заявки на рассмотрении — это максимум.';

  @override
  String requestsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Пока другие ждут, можно отправить ещё $n заявки.',
      many: 'Пока другие ждут, можно отправить ещё $n заявок.',
      few: 'Пока другие ждут, можно отправить ещё $n заявки.',
      one: 'Пока другие ждут, можно отправить ещё $n заявку.',
    );
    return '$_temp0';
  }

  @override
  String get sendToSU => 'Отправить в Студенческий союз';

  @override
  String get howItWorksTitle => 'Как это работает';

  @override
  String get reqStep1 => 'Вы отправляете название и описание сообщества.';

  @override
  String get reqStep2 =>
      'Модератор Студенческого союза одобряет или отклоняет заявку.';

  @override
  String get reqStep3 =>
      'Одобрено: вы получаете уведомление и публикуете события в админ-панели. Вы — владелец.';

  @override
  String get statusApproved => 'Одобрено';

  @override
  String get statusRejected => 'Отклонено';

  @override
  String reqSentAt(String date) {
    return 'Отправлено $date. Студенческий союз ответит здесь и уведомлением.';
  }

  @override
  String reqApprovedAt(String date) {
    return 'Одобрено $date. Публикуйте события в админ-панели.';
  }

  @override
  String reqRejectedAt(String date) {
    return 'Отклонено $date.';
  }

  @override
  String reqReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get announcements => 'Анонсы';

  @override
  String get happeningOnCampus => 'Что происходит в кампусе';

  @override
  String get annFull => 'Мест нет · встаньте в лист ожидания';

  @override
  String annPlacesLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Осталось $n места',
      many: 'Осталось $n мест',
      few: 'Осталось $n места',
      one: 'Осталось $n место',
    );
    return '$_temp0';
  }

  @override
  String get closesToday => 'Закрывается сегодня';

  @override
  String get notifPromptTitle => 'Включить уведомления?';

  @override
  String get notifPromptBody =>
      'Мы сообщим, как только ваше сообщество опубликует событие, — успеете записаться, пока есть места.';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get turnOn => 'Включить';
}
