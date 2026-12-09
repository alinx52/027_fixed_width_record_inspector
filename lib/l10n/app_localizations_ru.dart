// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Инспектор записей фиксированной ширины';

  @override
  String get appDescription =>
      'Просматривайте поля и находите строки, не соответствующие фиксированной разметке, полностью офлайн.';

  @override
  String get languageTooltip => 'Выбрать язык';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get appearanceTooltip => 'Выбрать оформление';

  @override
  String get appearanceMaterial => 'Материальный';

  @override
  String get appearanceFlat => 'Плоский';

  @override
  String get appearanceSoft => 'Мягкий';

  @override
  String get recordTextLabel => 'Текст записей';

  @override
  String get recordTextHint =>
      'Вставьте или введите строки фиксированной ширины';

  @override
  String get fieldWidthsLabel => 'Ширина полей';

  @override
  String get fieldWidthsHint => 'Например: 3,5,4';

  @override
  String get inspectRecords => 'Проверить записи';

  @override
  String get clearInput => 'Очистить ввод';

  @override
  String get inspectionResult => 'Результат проверки';

  @override
  String rows(int count) {
    return 'Строки: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Ожидаемая длина: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Совпавшие строки: $count';
  }

  @override
  String get allRowsMatch => 'Все строки совпадают';

  @override
  String get needsReview => 'Требуется проверка';

  @override
  String get fieldPreview => 'Предпросмотр первой строки';

  @override
  String fieldValue(int index, String value) {
    return 'Поле $index: $value';
  }

  @override
  String get emptyValue => '(пусто)';

  @override
  String overflowValue(String value) {
    return 'Остаток: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Строка $row · длина $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Не хватает $count';
  }

  @override
  String longBy(int count) {
    return 'Лишних $count';
  }

  @override
  String moreMismatches(int count) {
    return 'Ещё $count несовпадающих строк';
  }

  @override
  String get recordRequired => 'Введите текст записей.';

  @override
  String get widthsRequired => 'Введите ширину полей.';

  @override
  String get widthsMalformed =>
      'Используйте положительные целые числа через запятую.';

  @override
  String get widthCountInvalid => 'Введите от 1 до 50 значений ширины.';

  @override
  String get widthOutOfRange => 'Ширина каждого поля должна быть от 1 до 1000.';

  @override
  String get widthTotalTooLarge => 'Общая ширина не может превышать 10000.';

  @override
  String get tooManyRows => 'Текст не может содержать более 1000 строк.';

  @override
  String get textTooLarge => 'Текст не может превышать 100000 символов.';

  @override
  String get helpTooltip => 'Справка и руководство';

  @override
  String get helpTitle =>
      'Руководство по инспектору записей фиксированной ширины';

  @override
  String get helpProblemSolvedTitle => 'Решаемая задача';

  @override
  String get helpProblemSolvedContent =>
      'Сверяет текстовые записи фиксированной ширины (например, банковские выгрузки, EDI или экспорт из устаревших систем) со списком ширин полей: считает строки, длина которых равна общей ширине, и показывает, как первая строка делится на поля.';

  @override
  String get helpHowToUseTitle => 'Как использовать';

  @override
  String get helpHowToUseContent =>
      'Вставьте или введите строки в поле «Текст записей», по одной записи в строке. В поле «Ширина полей» введите целые числа через запятую (например, 3,5,4) и нажмите «Проверить записи». «Очистить ввод» очищает оба поля и удаляет результат.';

  @override
  String get helpReadingResultsTitle => 'Чтение результатов';

  @override
  String get helpReadingResultsContent =>
      'В результате показаны «Строки», «Ожидаемая длина» (сумма ширин) и «Совпавшие строки», а также «Все строки совпадают» или «Требуется проверка». Каждая несовпадающая строка выводится с её длиной и числом недостающих или лишних символов (показываются первые 20). «Предпросмотр первой строки» показывает символы каждого поля; текст за последней шириной отображается как «Остаток».';

  @override
  String get helpExampleTitle => 'Пример';

  @override
  String get helpExampleContent =>
      'Текст записей:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nШирина полей: 3,5,4\nРезультат проверки: Требуется проверка\nСтроки: 3 · Ожидаемая длина: 12 · Совпавшие строки: 2\nСтрока 3 · длина 10 · Не хватает 2\nПоле 1: ABC\nПоле 2: 12345\nПоле 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Проверка и ограничения';

  @override
  String get helpLimitsContent =>
      'Введите от 1 до 50 значений ширины, каждое от 1 до 1000, в сумме не более 10000. Текст записей может содержать до 1000 строк и 100000 символов; завершающий перенос строки игнорируется. Длина считается в символах, включая пробелы. Приложение проверяет только позиции и длины, но не смысл, формат или кодировку значений.';

  @override
  String get helpDataAndPrivacyTitle => 'Локальные данные и реклама';

  @override
  String get helpDataAndPrivacyContent =>
      'Текст записей и ширина полей обрабатываются только на вашем устройстве и никуда не загружаются и не передаются. Последние введённые данные и результат сохраняются на этом устройстве и восстанавливаются при следующем запуске приложения; кнопка «Очистить ввод» удаляет их. Приложение также сохраняет на этом устройстве выбранные язык и оформление. Внизу экрана показывается стандартный рекламный баннер (Google AdMob).';

  @override
  String get adPrivacyOptions => 'Конфиденциальность рекламы';

  @override
  String get adPrivacyError =>
      'Настройки конфиденциальности недоступны. Повторите попытку позже.';

  @override
  String get copyResultTooltip => 'Копировать результат';

  @override
  String get shareResultTooltip => 'Поделиться результатом';

  @override
  String get resultCopied => 'Результат скопирован';

  @override
  String get tryExample => 'Попробовать пример';
}
