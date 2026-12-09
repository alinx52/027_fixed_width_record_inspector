// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Analizzatore di record a larghezza fissa';

  @override
  String get appDescription =>
      'Visualizza i campi e trova le righe non conformi al formato fisso, completamente offline.';

  @override
  String get languageTooltip => 'Scegli lingua';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get appearanceTooltip => 'Scegli aspetto';

  @override
  String get appearanceMaterial => 'Materiale';

  @override
  String get appearanceFlat => 'Piatto';

  @override
  String get appearanceSoft => 'Morbido';

  @override
  String get recordTextLabel => 'Testo dei record';

  @override
  String get recordTextHint => 'Incolla o digita righe a larghezza fissa';

  @override
  String get fieldWidthsLabel => 'Larghezze dei campi';

  @override
  String get fieldWidthsHint => 'Ad esempio: 3,5,4';

  @override
  String get inspectRecords => 'Analizza record';

  @override
  String get clearInput => 'Cancella input';

  @override
  String get inspectionResult => 'Risultato dell’analisi';

  @override
  String rows(int count) {
    return 'Righe: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Lunghezza prevista: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Righe corrispondenti: $count';
  }

  @override
  String get allRowsMatch => 'Tutte le righe corrispondono';

  @override
  String get needsReview => 'Da controllare';

  @override
  String get fieldPreview => 'Anteprima della prima riga';

  @override
  String fieldValue(int index, String value) {
    return 'Campo $index: $value';
  }

  @override
  String get emptyValue => '(vuoto)';

  @override
  String overflowValue(String value) {
    return 'Eccedenza: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Riga $row · lunghezza $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Mancano $count';
  }

  @override
  String longBy(int count) {
    return 'Supera di $count';
  }

  @override
  String moreMismatches(int count) {
    return 'Altre $count righe non corrispondenti';
  }

  @override
  String get recordRequired => 'Inserisci il testo dei record.';

  @override
  String get widthsRequired => 'Inserisci le larghezze dei campi.';

  @override
  String get widthsMalformed =>
      'Usa numeri interi positivi separati da virgole.';

  @override
  String get widthCountInvalid => 'Inserisci da 1 a 50 larghezze di campo.';

  @override
  String get widthOutOfRange =>
      'Ogni larghezza deve essere compresa tra 1 e 1000.';

  @override
  String get widthTotalTooLarge =>
      'La larghezza totale non può superare 10000.';

  @override
  String get tooManyRows => 'Il testo non può superare 1000 righe.';

  @override
  String get textTooLarge => 'Il testo non può superare 100000 caratteri.';

  @override
  String get helpTooltip => 'Guida e aiuto';

  @override
  String get helpTitle => 'Guida all\'ispettore record a larghezza fissa';

  @override
  String get helpProblemSolvedTitle => 'Problema risolto';

  @override
  String get helpProblemSolvedContent =>
      'Confronta record di testo a larghezza fissa (ad esempio esportazioni bancarie, EDI o di sistemi legacy) con un elenco di larghezze dei campi: conta le righe la cui lunghezza corrisponde alla larghezza totale e mostra come la prima riga viene suddivisa in campi.';

  @override
  String get helpHowToUseTitle => 'Come usare';

  @override
  String get helpHowToUseContent =>
      'Incolla o digita le righe in Testo dei record, un record per riga. Inserisci le Larghezze dei campi come numeri interi separati da virgole (ad esempio 3,5,4) e tocca Analizza record. Cancella input svuota entrambi i campi e rimuove il risultato.';

  @override
  String get helpReadingResultsTitle => 'Lettura dei risultati';

  @override
  String get helpReadingResultsContent =>
      'Il risultato mostra Righe, Lunghezza prevista (la somma delle larghezze) e Righe corrispondenti, con Tutte le righe corrispondono oppure Da controllare. Ogni riga non corrispondente è elencata con la sua lunghezza e quanti caratteri mancano o sono in più (vengono mostrate le prime 20). L’anteprima della prima riga mostra i caratteri di ogni campo; il testo oltre l’ultima larghezza compare come Eccedenza.';

  @override
  String get helpExampleTitle => 'Esempio';

  @override
  String get helpExampleContent =>
      'Testo dei record:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nLarghezze dei campi: 3,5,4\nRisultato dell’analisi: Da controllare\nRighe: 3 · Lunghezza prevista: 12 · Righe corrispondenti: 2\nRiga 3 · lunghezza 10 · Mancano 2\nCampo 1: ABC\nCampo 2: 12345\nCampo 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validazione e limitazioni';

  @override
  String get helpLimitsContent =>
      'Inserisci da 1 a 50 larghezze, ciascuna da 1 a 1000, per un totale massimo di 10000. Il testo dei record può avere fino a 1000 righe e 100000 caratteri; un a capo finale viene ignorato. La lunghezza è contata in caratteri, spazi inclusi. L’app controlla solo posizioni e lunghezze, non il significato, il formato o la codifica dei valori.';

  @override
  String get helpDataAndPrivacyTitle => 'Dati locali e annunci';

  @override
  String get helpDataAndPrivacyContent =>
      'Il testo dei record e le larghezze dei campi vengono elaborati solo sul tuo dispositivo e non vengono mai caricati né condivisi. Gli ultimi input e il risultato vengono salvati su questo dispositivo e ripristinati alla successiva apertura dell’app; Cancella input li rimuove. L’app salva su questo dispositivo anche la lingua e l’aspetto scelti. In fondo allo schermo compare un banner pubblicitario standard (Google AdMob).';

  @override
  String get adPrivacyOptions => 'Privacy degli annunci';

  @override
  String get adPrivacyError =>
      'Le opzioni sulla privacy non sono disponibili. Riprova più tardi.';

  @override
  String get copyResultTooltip => 'Copia risultato';

  @override
  String get shareResultTooltip => 'Condividi risultato';

  @override
  String get resultCopied => 'Risultato copiato';

  @override
  String get tryExample => 'Prova l’esempio';
}
