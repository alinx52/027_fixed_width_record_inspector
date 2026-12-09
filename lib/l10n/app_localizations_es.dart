// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Inspector de registros de ancho fijo';

  @override
  String get appDescription =>
      'Previsualiza campos y detecta filas que no coinciden con un diseño de ancho fijo, sin conexión.';

  @override
  String get languageTooltip => 'Elegir idioma';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get appearanceTooltip => 'Elegir apariencia';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plana';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get recordTextLabel => 'Texto de registros';

  @override
  String get recordTextHint => 'Pega o escribe filas de ancho fijo';

  @override
  String get fieldWidthsLabel => 'Anchos de campo';

  @override
  String get fieldWidthsHint => 'Por ejemplo: 3,5,4';

  @override
  String get inspectRecords => 'Inspeccionar registros';

  @override
  String get clearInput => 'Borrar entrada';

  @override
  String get inspectionResult => 'Resultado de la inspección';

  @override
  String rows(int count) {
    return 'Filas: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Longitud esperada: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Filas coincidentes: $count';
  }

  @override
  String get allRowsMatch => 'Todas las filas coinciden';

  @override
  String get needsReview => 'Requiere revisión';

  @override
  String get fieldPreview => 'Vista previa de la primera fila';

  @override
  String fieldValue(int index, String value) {
    return 'Campo $index: $value';
  }

  @override
  String get emptyValue => '(vacío)';

  @override
  String overflowValue(String value) {
    return 'Excedente: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Fila $row · longitud $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Faltan $count';
  }

  @override
  String longBy(int count) {
    return 'Sobran $count';
  }

  @override
  String moreMismatches(int count) {
    return '$count filas no coincidentes más';
  }

  @override
  String get recordRequired => 'Introduce el texto de los registros.';

  @override
  String get widthsRequired => 'Introduce los anchos de campo.';

  @override
  String get widthsMalformed => 'Usa enteros positivos separados por comas.';

  @override
  String get widthCountInvalid => 'Introduce entre 1 y 50 anchos de campo.';

  @override
  String get widthOutOfRange => 'Cada ancho debe estar entre 1 y 1000.';

  @override
  String get widthTotalTooLarge => 'El ancho total no puede superar 10000.';

  @override
  String get tooManyRows => 'El texto no puede superar 1000 filas.';

  @override
  String get textTooLarge => 'El texto no puede superar 100000 caracteres.';

  @override
  String get helpTooltip => 'Ayuda y guía';

  @override
  String get helpTitle => 'Guía del inspector de registros de ancho fijo';

  @override
  String get helpProblemSolvedTitle => 'Problema que resuelve';

  @override
  String get helpProblemSolvedContent =>
      'Compara registros de texto de ancho fijo (por ejemplo, exportaciones bancarias, EDI o de sistemas heredados) con una lista de anchos de campo: cuenta las filas cuya longitud coincide con el ancho total y muestra cómo se divide la primera fila en campos.';

  @override
  String get helpHowToUseTitle => 'Cómo usar';

  @override
  String get helpHowToUseContent =>
      'Pega o escribe las filas en Texto de registros, un registro por línea. Introduce los Anchos de campo como números enteros separados por comas (por ejemplo, 3,5,4) y pulsa Inspeccionar registros. Borrar entrada vacía ambos campos y elimina el resultado.';

  @override
  String get helpReadingResultsTitle => 'Interpretación de resultados';

  @override
  String get helpReadingResultsContent =>
      'El resultado muestra Filas, Longitud esperada (la suma de los anchos) y Filas coincidentes, junto con Todas las filas coinciden o Requiere revisión. Cada fila que no coincide aparece con su longitud y cuántos caracteres faltan o sobran (se muestran las 20 primeras). La vista previa de la primera fila muestra los caracteres de cada campo; el texto que supera el último ancho aparece como Excedente.';

  @override
  String get helpExampleTitle => 'Ejemplo';

  @override
  String get helpExampleContent =>
      'Texto de registros:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nAnchos de campo: 3,5,4\nResultado de la inspección: Requiere revisión\nFilas: 3 · Longitud esperada: 12 · Filas coincidentes: 2\nFila 3 · longitud 10 · Faltan 2\nCampo 1: ABC\nCampo 2: 12345\nCampo 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validaciones y límites';

  @override
  String get helpLimitsContent =>
      'Introduce de 1 a 50 anchos, cada uno de 1 a 1000, con un total máximo de 10000. El texto de registros admite hasta 1000 filas y 100000 caracteres; se ignora un salto de línea final. La longitud se cuenta en caracteres, incluidos los espacios. La app solo comprueba posiciones y longitudes, no el significado, el formato ni la codificación de los valores.';

  @override
  String get helpDataAndPrivacyTitle => 'Datos locales y anuncios';

  @override
  String get helpDataAndPrivacyContent =>
      'El texto de registros y los anchos de campo se procesan solo en tu dispositivo y nunca se suben ni se comparten. Tus últimas entradas y el resultado se guardan en este dispositivo y se restauran la próxima vez que abras la app; Borrar entrada los elimina. La app también guarda en este dispositivo el idioma y la apariencia que elijas. En la parte inferior de la pantalla aparece un banner publicitario estándar (Google AdMob).';

  @override
  String get adPrivacyOptions => 'Opciones de privacidad publicitaria';

  @override
  String get adPrivacyError =>
      'Las opciones de privacidad no están disponibles. Inténtalo más tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartir resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Probar ejemplo';
}
