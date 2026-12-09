// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Fixed Width Record Inspector';

  @override
  String get appDescription =>
      'Preview field slices and find rows that do not match a fixed-width text layout entirely offline.';

  @override
  String get languageTooltip => 'Choose language';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get appearanceTooltip => 'Choose appearance';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Flat';

  @override
  String get appearanceSoft => 'Soft';

  @override
  String get recordTextLabel => 'Record text';

  @override
  String get recordTextHint => 'Paste or type fixed-width rows';

  @override
  String get fieldWidthsLabel => 'Field widths';

  @override
  String get fieldWidthsHint => 'For example: 3,5,4';

  @override
  String get inspectRecords => 'Inspect records';

  @override
  String get clearInput => 'Clear input';

  @override
  String get inspectionResult => 'Inspection result';

  @override
  String rows(int count) {
    return 'Rows: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Expected length: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Matching rows: $count';
  }

  @override
  String get allRowsMatch => 'All rows match';

  @override
  String get needsReview => 'Needs review';

  @override
  String get fieldPreview => 'First row preview';

  @override
  String fieldValue(int index, String value) {
    return 'Field $index: $value';
  }

  @override
  String get emptyValue => '(empty)';

  @override
  String overflowValue(String value) {
    return 'Overflow: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Row $row · length $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Short by $count';
  }

  @override
  String longBy(int count) {
    return 'Long by $count';
  }

  @override
  String moreMismatches(int count) {
    return '$count more mismatching rows';
  }

  @override
  String get recordRequired => 'Enter record text.';

  @override
  String get widthsRequired => 'Enter field widths.';

  @override
  String get widthsMalformed => 'Use comma-separated positive whole numbers.';

  @override
  String get widthCountInvalid => 'Enter between 1 and 50 field widths.';

  @override
  String get widthOutOfRange => 'Each field width must be from 1 to 1000.';

  @override
  String get widthTotalTooLarge => 'The total field width cannot exceed 10000.';

  @override
  String get tooManyRows => 'Record text cannot exceed 1000 rows.';

  @override
  String get textTooLarge => 'Record text cannot exceed 100000 characters.';

  @override
  String get helpTooltip => 'Help & Guide';

  @override
  String get helpTitle => 'Fixed Width Record Inspector Guide';

  @override
  String get helpProblemSolvedTitle => 'Problem Solved';

  @override
  String get helpProblemSolvedContent =>
      'Checks fixed-width text records (for example bank, EDI or legacy system exports) against a list of field widths: it counts the rows whose length matches the total width and previews how the first row is split into fields.';

  @override
  String get helpHowToUseTitle => 'How to Use';

  @override
  String get helpHowToUseContent =>
      'Paste or type the rows in Record text, one record per line. Enter Field widths as comma-separated whole numbers (for example 3,5,4) and tap Inspect records. Clear input empties both fields and removes the result.';

  @override
  String get helpReadingResultsTitle => 'Reading Results';

  @override
  String get helpReadingResultsContent =>
      'The result shows Rows, Expected length (the sum of the widths) and Matching rows, with All rows match or Needs review. Each mismatching row is listed with its length and how many characters it is short or long (the first 20 are shown). First row preview shows each field\'s characters; text beyond the last width appears as Overflow.';

  @override
  String get helpExampleTitle => 'Example';

  @override
  String get helpExampleContent =>
      'Record text:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nField widths: 3,5,4\nInspection result: Needs review\nRows: 3 · Expected length: 12 · Matching rows: 2\nRow 3 · length 10 · Short by 2\nField 1: ABC\nField 2: 12345\nField 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validation & Limitations';

  @override
  String get helpLimitsContent =>
      'Enter 1 to 50 widths, each from 1 to 1000, with a total of at most 10000. Record text can have up to 1000 rows and 100000 characters; a final line break is ignored. Length is counted in characters, including spaces. The app checks only positions and lengths, not the meaning, format or encoding of values.';

  @override
  String get helpDataAndPrivacyTitle => 'Local Data & Ads';

  @override
  String get helpDataAndPrivacyContent =>
      'Record text and field widths are processed on your device only and are never uploaded or shared. Your latest inputs and result are saved on this device and restored the next time you open the app; Clear input removes them. The app also saves your language and appearance choices on this device. A standard banner ad (Google AdMob) appears at the bottom of the screen.';

  @override
  String get adPrivacyOptions => 'Ad privacy options';

  @override
  String get adPrivacyError =>
      'Privacy options are unavailable. Please try again later.';

  @override
  String get copyResultTooltip => 'Copy result';

  @override
  String get shareResultTooltip => 'Share result';

  @override
  String get resultCopied => 'Result copied';

  @override
  String get tryExample => 'Try example';
}
