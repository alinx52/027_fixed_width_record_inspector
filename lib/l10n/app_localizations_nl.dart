// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Inspecteur voor records met vaste breedte';

  @override
  String get appDescription =>
      'Bekijk veldsegmenten en vind offline rijen die niet aan de vaste indeling voldoen.';

  @override
  String get languageTooltip => 'Taal kiezen';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get appearanceTooltip => 'Weergave kiezen';

  @override
  String get appearanceMaterial => 'Materiaal';

  @override
  String get appearanceFlat => 'Vlak';

  @override
  String get appearanceSoft => 'Zacht';

  @override
  String get recordTextLabel => 'Recordtekst';

  @override
  String get recordTextHint => 'Plak of typ rijen met vaste breedte';

  @override
  String get fieldWidthsLabel => 'Veldbreedtes';

  @override
  String get fieldWidthsHint => 'Bijvoorbeeld: 3,5,4';

  @override
  String get inspectRecords => 'Records inspecteren';

  @override
  String get clearInput => 'Invoer wissen';

  @override
  String get inspectionResult => 'Inspectieresultaat';

  @override
  String rows(int count) {
    return 'Rijen: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Verwachte lengte: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Overeenkomende rijen: $count';
  }

  @override
  String get allRowsMatch => 'Alle rijen komen overeen';

  @override
  String get needsReview => 'Controle nodig';

  @override
  String get fieldPreview => 'Voorbeeld van eerste rij';

  @override
  String fieldValue(int index, String value) {
    return 'Veld $index: $value';
  }

  @override
  String get emptyValue => '(leeg)';

  @override
  String overflowValue(String value) {
    return 'Overschot: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Rij $row · lengte $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '$count te kort';
  }

  @override
  String longBy(int count) {
    return '$count te lang';
  }

  @override
  String moreMismatches(int count) {
    return 'Nog $count afwijkende rijen';
  }

  @override
  String get recordRequired => 'Voer recordtekst in.';

  @override
  String get widthsRequired => 'Voer veldbreedtes in.';

  @override
  String get widthsMalformed =>
      'Gebruik positieve gehele getallen, gescheiden door komma’s.';

  @override
  String get widthCountInvalid => 'Voer 1 tot 50 veldbreedtes in.';

  @override
  String get widthOutOfRange =>
      'Elke veldbreedte moet tussen 1 en 1000 liggen.';

  @override
  String get widthTotalTooLarge =>
      'De totale veldbreedte mag niet groter zijn dan 10000.';

  @override
  String get tooManyRows =>
      'Recordtekst mag niet meer dan 1000 rijen bevatten.';

  @override
  String get textTooLarge =>
      'Recordtekst mag niet meer dan 100000 tekens bevatten.';

  @override
  String get helpTooltip => 'Hulp en gids';

  @override
  String get helpTitle => 'Gids voor vaste-breedterecordinspectie';

  @override
  String get helpProblemSolvedTitle => 'Opgelost probleem';

  @override
  String get helpProblemSolvedContent =>
      'Controleert tekstrecords met vaste breedte (bijvoorbeeld bank-, EDI- of legacy-exports) aan de hand van een lijst veldbreedtes: telt de rijen waarvan de lengte gelijk is aan de totale breedte en toont hoe de eerste rij in velden wordt verdeeld.';

  @override
  String get helpHowToUseTitle => 'Gebruiksaanwijzing';

  @override
  String get helpHowToUseContent =>
      'Plak of typ de rijen in Recordtekst, één record per regel. Voer de Veldbreedtes in als door komma\'s gescheiden gehele getallen (bijvoorbeeld 3,5,4) en tik op Records inspecteren. Invoer wissen maakt beide velden leeg en verwijdert het resultaat.';

  @override
  String get helpReadingResultsTitle => 'Resultaten aflezen';

  @override
  String get helpReadingResultsContent =>
      'Het resultaat toont Rijen, Verwachte lengte (de som van de breedtes) en Overeenkomende rijen, met Alle rijen komen overeen of Controle nodig. Elke afwijkende rij wordt vermeld met haar lengte en hoeveel tekens er te weinig of te veel zijn (de eerste 20 worden getoond). Het voorbeeld van de eerste rij toont de tekens van elk veld; tekst na de laatste breedte verschijnt als Overschot.';

  @override
  String get helpExampleTitle => 'Voorbeeld';

  @override
  String get helpExampleContent =>
      'Recordtekst:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nVeldbreedtes: 3,5,4\nInspectieresultaat: Controle nodig\nRijen: 3 · Verwachte lengte: 12 · Overeenkomende rijen: 2\nRij 3 · lengte 10 · 2 te kort\nVeld 1: ABC\nVeld 2: 12345\nVeld 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validatie & Beperkingen';

  @override
  String get helpLimitsContent =>
      'Voer 1 tot 50 breedtes in, elk van 1 tot 1000, met een totaal van hoogstens 10000. Recordtekst mag tot 1000 rijen en 100000 tekens bevatten; een laatste regeleinde wordt genegeerd. De lengte wordt geteld in tekens, inclusief spaties. De app controleert alleen posities en lengtes, niet de betekenis, het formaat of de codering van waarden.';

  @override
  String get helpDataAndPrivacyTitle => 'Lokale gegevens & Advertenties';

  @override
  String get helpDataAndPrivacyContent =>
      'Recordtekst en veldbreedtes worden alleen op uw apparaat verwerkt en nooit geüpload of gedeeld. Uw laatste invoer en het resultaat worden op dit apparaat bewaard en hersteld wanneer u de app opnieuw opent; Invoer wissen verwijdert ze. De app bewaart op dit apparaat ook de gekozen taal en weergave. Onderaan het scherm staat een standaard advertentiebanner (Google AdMob).';

  @override
  String get adPrivacyOptions => 'Privacyopties voor advertenties';

  @override
  String get adPrivacyError =>
      'De privacyopties zijn niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get copyResultTooltip => 'Resultaat kopiëren';

  @override
  String get shareResultTooltip => 'Resultaat delen';

  @override
  String get resultCopied => 'Resultaat gekopieerd';

  @override
  String get tryExample => 'Voorbeeld proberen';
}
