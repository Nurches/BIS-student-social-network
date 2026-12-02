/// Dates for the event cards and the detail screen in the language on screen
/// (English, Russian or Kazakh), without a locale data package.
library;

import '../../l10n/l10n.dart';

const _weekdays = {
  'en': ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
  'ru': ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'],
  'kk': ['Дс', 'Сс', 'Ср', 'Бс', 'Жм', 'Сб', 'Жс'],
};

const _months = {
  'en': [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ],
  'ru': [
    'янв',
    'фев',
    'мар',
    'апр',
    'мая',
    'июн',
    'июл',
    'авг',
    'сен',
    'окт',
    'ноя',
    'дек',
  ],
  'kk': [
    'қаң',
    'ақп',
    'нау',
    'сәу',
    'мам',
    'мау',
    'шіл',
    'там',
    'қыр',
    'қаз',
    'қар',
    'жел',
  ],
};

const _weekdaysLong = {
  'en': [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ],
  'ru': [
    'Понедельник',
    'Вторник',
    'Среда',
    'Четверг',
    'Пятница',
    'Суббота',
    'Воскресенье',
  ],
  'kk': [
    'Дүйсенбі',
    'Сейсенбі',
    'Сәрсенбі',
    'Бейсенбі',
    'Жұма',
    'Сенбі',
    'Жексенбі',
  ],
};

const _monthsLong = {
  'en': [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ],
  // Genitive: "17 ноября".
  'ru': [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ],
  'kk': [
    'қаңтар',
    'ақпан',
    'наурыз',
    'сәуір',
    'мамыр',
    'маусым',
    'шілде',
    'тамыз',
    'қыркүйек',
    'қазан',
    'қараша',
    'желтоқсан',
  ],
};

/// `en`, `ru` or `kk`: the language of [currentL10n].
String get _lang {
  final code = currentL10n.localeName.split('_').first;
  return _weekdays.containsKey(code) ? code : 'en';
}

/// `Tue 20 Nov, 10:00` in device time.
String formatDateTime(DateTime value) {
  final local = value.toLocal();
  return '${_weekdays[_lang]![local.weekday - 1]} ${local.day} '
      '${_months[_lang]![local.month - 1]}, ${formatTime(local)}';
}

/// `in 3 days`, `in 5 hours`, `in 12 minutes`, or `closed` — next to the
/// deadline, so a student sees the urgency without doing date maths.
String timeLeft(DateTime deadline, DateTime now) {
  final t = currentL10n;
  final left = deadline.difference(now);
  if (left <= Duration.zero) return t.leftClosed;
  if (left.inDays >= 1) return t.leftDays(left.inDays);
  if (left.inHours >= 1) return t.leftHours(left.inHours);
  return t.leftMinutes(left.inMinutes < 1 ? 1 : left.inMinutes);
}

/// `just now`, `25 min ago`, `3 h ago`, `yesterday`, `4 days ago`, or the date.
String timeAgo(DateTime value, DateTime now) {
  final t = currentL10n;
  final ago = now.difference(value);
  if (ago.inMinutes < 1) return t.agoJustNow;
  if (ago.inHours < 1) return t.agoMinutes(ago.inMinutes);
  if (ago.inDays < 1) return t.agoHours(ago.inHours);
  if (ago.inDays == 1) return t.agoYesterday;
  if (ago.inDays < 7) return t.agoDays(ago.inDays);
  return formatDateTime(value);
}

/// Less than a day left: the card shows the deadline in red.
bool isClosingSoon(DateTime deadline, DateTime now) {
  final left = deadline.difference(now);
  return left > Duration.zero && left < const Duration(hours: 24);
}

/// `NOV` — the month on the date tile of a card.
String monthShort(DateTime value) =>
    _months[_lang]![value.toLocal().month - 1].toUpperCase();

/// `Tue` — the weekday on the date tile of a card.
String weekdayShort(DateTime value) =>
    _weekdays[_lang]![value.toLocal().weekday - 1];

/// `10:00` in device time.
String formatTime(DateTime value) {
  final local = value.toLocal();
  return '${local.hour.toString().padLeft(2, '0')}:'
      '${local.minute.toString().padLeft(2, '0')}';
}

/// `Tuesday, 17 November` — the date under the greeting.
String formatDayDate(DateTime value) {
  final local = value.toLocal();
  return '${_weekdaysLong[_lang]![local.weekday - 1]}, ${local.day} '
      '${_monthsLong[_lang]![local.month - 1]}';
}
