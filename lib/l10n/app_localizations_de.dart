// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Prüfer für Datensätze fester Breite';

  @override
  String get appDescription =>
      'Feldabschnitte offline anzeigen und Zeilen finden, die nicht zum Festbreitenlayout passen.';

  @override
  String get languageTooltip => 'Sprache wählen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get appearanceTooltip => 'Darstellung wählen';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Flach';

  @override
  String get appearanceSoft => 'Weich';

  @override
  String get recordTextLabel => 'Datensatztext';

  @override
  String get recordTextHint => 'Zeilen fester Breite einfügen oder eingeben';

  @override
  String get fieldWidthsLabel => 'Feldbreiten';

  @override
  String get fieldWidthsHint => 'Zum Beispiel: 3,5,4';

  @override
  String get inspectRecords => 'Datensätze prüfen';

  @override
  String get clearInput => 'Eingabe löschen';

  @override
  String get inspectionResult => 'Prüfergebnis';

  @override
  String rows(int count) {
    return 'Zeilen: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Erwartete Länge: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Passende Zeilen: $count';
  }

  @override
  String get allRowsMatch => 'Alle Zeilen passen';

  @override
  String get needsReview => 'Prüfung erforderlich';

  @override
  String get fieldPreview => 'Vorschau der ersten Zeile';

  @override
  String fieldValue(int index, String value) {
    return 'Feld $index: $value';
  }

  @override
  String get emptyValue => '(leer)';

  @override
  String overflowValue(String value) {
    return 'Überhang: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Zeile $row · Länge $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '$count zu kurz';
  }

  @override
  String longBy(int count) {
    return '$count zu lang';
  }

  @override
  String moreMismatches(int count) {
    return '$count weitere abweichende Zeilen';
  }

  @override
  String get recordRequired => 'Datensatztext eingeben.';

  @override
  String get widthsRequired => 'Feldbreiten eingeben.';

  @override
  String get widthsMalformed =>
      'Durch Kommas getrennte positive Ganzzahlen verwenden.';

  @override
  String get widthCountInvalid => 'Zwischen 1 und 50 Feldbreiten eingeben.';

  @override
  String get widthOutOfRange =>
      'Jede Feldbreite muss zwischen 1 und 1000 liegen.';

  @override
  String get widthTotalTooLarge =>
      'Die Gesamtbreite darf 10000 nicht überschreiten.';

  @override
  String get tooManyRows =>
      'Der Datensatztext darf höchstens 1000 Zeilen haben.';

  @override
  String get textTooLarge =>
      'Der Datensatztext darf höchstens 100000 Zeichen haben.';

  @override
  String get helpTooltip => 'Hilfe & Anleitung';

  @override
  String get helpTitle => 'Festbreiten-Datensatz-Prüfer-Leitfaden';

  @override
  String get helpProblemSolvedTitle => 'Gelöstes Problem';

  @override
  String get helpProblemSolvedContent =>
      'Prüft Textdatensätze mit fester Breite (z. B. Bank-, EDI- oder Altsystem-Exporte) gegen eine Liste von Feldbreiten: Es zählt die Zeilen, deren Länge der Gesamtbreite entspricht, und zeigt, wie die erste Zeile in Felder aufgeteilt wird.';

  @override
  String get helpHowToUseTitle => 'Bedienung';

  @override
  String get helpHowToUseContent =>
      'Fügen Sie die Zeilen in „Datensatztext“ ein oder tippen Sie sie ein, ein Datensatz pro Zeile. Geben Sie unter „Feldbreiten“ kommagetrennte ganze Zahlen ein (z. B. 3,5,4) und tippen Sie auf „Datensätze prüfen“. „Eingabe löschen“ leert beide Felder und entfernt das Ergebnis.';

  @override
  String get helpReadingResultsTitle => 'Ergebnisse verstehen';

  @override
  String get helpReadingResultsContent =>
      'Das Ergebnis zeigt Zeilen, Erwartete Länge (Summe der Breiten) und Passende Zeilen sowie „Alle Zeilen passen“ oder „Prüfung erforderlich“. Jede abweichende Zeile wird mit ihrer Länge und der Zahl fehlender oder überzähliger Zeichen aufgeführt (die ersten 20 werden angezeigt). Die Vorschau der ersten Zeile zeigt die Zeichen jedes Feldes; Text nach der letzten Breite erscheint als Überhang.';

  @override
  String get helpExampleTitle => 'Beispiel';

  @override
  String get helpExampleContent =>
      'Datensatztext:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nFeldbreiten: 3,5,4\nPrüfergebnis: Prüfung erforderlich\nZeilen: 3 · Erwartete Länge: 12 · Passende Zeilen: 2\nZeile 3 · Länge 10 · 2 zu kurz\nFeld 1: ABC\nFeld 2: 12345\nFeld 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validierung & Grenzen';

  @override
  String get helpLimitsContent =>
      'Geben Sie 1 bis 50 Breiten ein, jede von 1 bis 1000, insgesamt höchstens 10000. Der Datensatztext darf bis zu 1000 Zeilen und 100000 Zeichen haben; ein abschließender Zeilenumbruch wird ignoriert. Die Länge wird in Zeichen einschließlich Leerzeichen gezählt. Die App prüft nur Positionen und Längen, nicht Bedeutung, Format oder Kodierung der Werte.';

  @override
  String get helpDataAndPrivacyTitle => 'Lokale Daten & Werbung';

  @override
  String get helpDataAndPrivacyContent =>
      'Datensatztext und Feldbreiten werden nur auf Ihrem Gerät verarbeitet und nie hochgeladen oder geteilt. Ihre letzten Eingaben und das Ergebnis werden auf diesem Gerät gespeichert und beim nächsten Öffnen der App wiederhergestellt; „Eingabe löschen“ entfernt sie. Die App speichert außerdem die gewählte Sprache und Darstellung auf diesem Gerät. Unten auf dem Bildschirm wird ein Standard-Werbebanner (Google AdMob) angezeigt.';

  @override
  String get adPrivacyOptions => 'Datenschutz für Werbung';

  @override
  String get adPrivacyError =>
      'Datenschutzoptionen sind nicht verfügbar. Bitte später erneut versuchen.';

  @override
  String get copyResultTooltip => 'Ergebnis kopieren';

  @override
  String get shareResultTooltip => 'Ergebnis teilen';

  @override
  String get resultCopied => 'Ergebnis kopiert';

  @override
  String get tryExample => 'Beispiel ausprobieren';
}
