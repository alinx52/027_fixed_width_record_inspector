// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Inspetor de registros de largura fixa';

  @override
  String get appDescription =>
      'Visualize campos e encontre linhas fora do formato de largura fixa, totalmente offline.';

  @override
  String get languageTooltip => 'Escolher idioma';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appearanceTooltip => 'Escolher aparência';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plana';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get recordTextLabel => 'Texto dos registros';

  @override
  String get recordTextHint => 'Cole ou digite linhas de largura fixa';

  @override
  String get fieldWidthsLabel => 'Larguras dos campos';

  @override
  String get fieldWidthsHint => 'Por exemplo: 3,5,4';

  @override
  String get inspectRecords => 'Inspecionar registros';

  @override
  String get clearInput => 'Limpar entrada';

  @override
  String get inspectionResult => 'Resultado da inspeção';

  @override
  String rows(int count) {
    return 'Linhas: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Comprimento esperado: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Linhas correspondentes: $count';
  }

  @override
  String get allRowsMatch => 'Todas as linhas correspondem';

  @override
  String get needsReview => 'Precisa de revisão';

  @override
  String get fieldPreview => 'Prévia da primeira linha';

  @override
  String fieldValue(int index, String value) {
    return 'Campo $index: $value';
  }

  @override
  String get emptyValue => '(vazio)';

  @override
  String overflowValue(String value) {
    return 'Excedente: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Linha $row · comprimento $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Faltam $count';
  }

  @override
  String longBy(int count) {
    return 'Sobram $count';
  }

  @override
  String moreMismatches(int count) {
    return 'Mais $count linhas divergentes';
  }

  @override
  String get recordRequired => 'Digite o texto dos registros.';

  @override
  String get widthsRequired => 'Digite as larguras dos campos.';

  @override
  String get widthsMalformed =>
      'Use números inteiros positivos separados por vírgulas.';

  @override
  String get widthCountInvalid => 'Digite entre 1 e 50 larguras de campo.';

  @override
  String get widthOutOfRange => 'Cada largura deve estar entre 1 e 1000.';

  @override
  String get widthTotalTooLarge => 'A largura total não pode exceder 10000.';

  @override
  String get tooManyRows => 'O texto não pode exceder 1000 linhas.';

  @override
  String get textTooLarge => 'O texto não pode exceder 100000 caracteres.';

  @override
  String get helpTooltip => 'Ajuda e guia';

  @override
  String get helpTitle => 'Guia do Inspetor de Registros de Largura Fixa';

  @override
  String get helpProblemSolvedTitle => 'Problema resolvido';

  @override
  String get helpProblemSolvedContent =>
      'Confere registros de texto de largura fixa (por exemplo, exportações bancárias, EDI ou de sistemas legados) com uma lista de larguras de campo: conta as linhas cujo comprimento corresponde à largura total e mostra como a primeira linha é dividida em campos.';

  @override
  String get helpHowToUseTitle => 'Como usar';

  @override
  String get helpHowToUseContent =>
      'Cole ou digite as linhas em Texto dos registros, um registro por linha. Digite as Larguras dos campos como números inteiros separados por vírgulas (por exemplo, 3,5,4) e toque em Inspecionar registros. Limpar entrada esvazia os dois campos e remove o resultado.';

  @override
  String get helpReadingResultsTitle => 'Leitura dos resultados';

  @override
  String get helpReadingResultsContent =>
      'O resultado mostra Linhas, Comprimento esperado (a soma das larguras) e Linhas correspondentes, com Todas as linhas correspondem ou Precisa de revisão. Cada linha divergente aparece com seu comprimento e quantos caracteres faltam ou sobram (as 20 primeiras são exibidas). A prévia da primeira linha mostra os caracteres de cada campo; o texto além da última largura aparece como Excedente.';

  @override
  String get helpExampleTitle => 'Exemplo';

  @override
  String get helpExampleContent =>
      'Texto dos registros:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nLarguras dos campos: 3,5,4\nResultado da inspeção: Precisa de revisão\nLinhas: 3 · Comprimento esperado: 12 · Linhas correspondentes: 2\nLinha 3 · comprimento 10 · Faltam 2\nCampo 1: ABC\nCampo 2: 12345\nCampo 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validação e limites';

  @override
  String get helpLimitsContent =>
      'Digite de 1 a 50 larguras, cada uma de 1 a 1000, com total de no máximo 10000. O texto dos registros aceita até 1000 linhas e 100000 caracteres; uma quebra de linha final é ignorada. O comprimento é contado em caracteres, incluindo espaços. O app verifica apenas posições e comprimentos, não o significado, o formato ou a codificação dos valores.';

  @override
  String get helpDataAndPrivacyTitle => 'Dados locais e anúncios';

  @override
  String get helpDataAndPrivacyContent =>
      'O texto dos registros e as larguras dos campos são processados apenas no seu dispositivo e nunca são enviados nem compartilhados. Suas últimas entradas e o resultado ficam salvos neste dispositivo e são restaurados na próxima vez que você abrir o app; Limpar entrada os remove. O app também salva neste dispositivo o idioma e a aparência escolhidos. Um banner de anúncio padrão (Google AdMob) aparece na parte inferior da tela.';

  @override
  String get adPrivacyOptions => 'Privacidade dos anúncios';

  @override
  String get adPrivacyError =>
      'As opções de privacidade estão indisponíveis. Tente novamente mais tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartilhar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Testar exemplo';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Inspetor de registros de largura fixa';

  @override
  String get appDescription =>
      'Visualize campos e encontre linhas fora do formato de largura fixa, totalmente offline.';

  @override
  String get languageTooltip => 'Escolher idioma';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appearanceTooltip => 'Escolher aparência';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plana';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get recordTextLabel => 'Texto dos registros';

  @override
  String get recordTextHint => 'Cole ou digite linhas de largura fixa';

  @override
  String get fieldWidthsLabel => 'Larguras dos campos';

  @override
  String get fieldWidthsHint => 'Por exemplo: 3,5,4';

  @override
  String get inspectRecords => 'Inspecionar registros';

  @override
  String get clearInput => 'Limpar entrada';

  @override
  String get inspectionResult => 'Resultado da inspeção';

  @override
  String rows(int count) {
    return 'Linhas: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Comprimento esperado: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Linhas correspondentes: $count';
  }

  @override
  String get allRowsMatch => 'Todas as linhas correspondem';

  @override
  String get needsReview => 'Precisa de revisão';

  @override
  String get fieldPreview => 'Prévia da primeira linha';

  @override
  String fieldValue(int index, String value) {
    return 'Campo $index: $value';
  }

  @override
  String get emptyValue => '(vazio)';

  @override
  String overflowValue(String value) {
    return 'Excedente: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Linha $row · comprimento $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Faltam $count';
  }

  @override
  String longBy(int count) {
    return 'Sobram $count';
  }

  @override
  String moreMismatches(int count) {
    return 'Mais $count linhas divergentes';
  }

  @override
  String get recordRequired => 'Digite o texto dos registros.';

  @override
  String get widthsRequired => 'Digite as larguras dos campos.';

  @override
  String get widthsMalformed =>
      'Use números inteiros positivos separados por vírgulas.';

  @override
  String get widthCountInvalid => 'Digite entre 1 e 50 larguras de campo.';

  @override
  String get widthOutOfRange => 'Cada largura deve estar entre 1 e 1000.';

  @override
  String get widthTotalTooLarge => 'A largura total não pode exceder 10000.';

  @override
  String get tooManyRows => 'O texto não pode exceder 1000 linhas.';

  @override
  String get textTooLarge => 'O texto não pode exceder 100000 caracteres.';

  @override
  String get helpTooltip => 'Ajuda e guia';

  @override
  String get helpTitle => 'Guia do Inspetor de Registros de Largura Fixa';

  @override
  String get helpProblemSolvedTitle => 'Problema resolvido';

  @override
  String get helpProblemSolvedContent =>
      'Confere registros de texto de largura fixa (por exemplo, exportações bancárias, EDI ou de sistemas legados) com uma lista de larguras de campo: conta as linhas cujo comprimento corresponde à largura total e mostra como a primeira linha é dividida em campos.';

  @override
  String get helpHowToUseTitle => 'Como usar';

  @override
  String get helpHowToUseContent =>
      'Cole ou digite as linhas em Texto dos registros, um registro por linha. Digite as Larguras dos campos como números inteiros separados por vírgulas (por exemplo, 3,5,4) e toque em Inspecionar registros. Limpar entrada esvazia os dois campos e remove o resultado.';

  @override
  String get helpReadingResultsTitle => 'Leitura dos resultados';

  @override
  String get helpReadingResultsContent =>
      'O resultado mostra Linhas, Comprimento esperado (a soma das larguras) e Linhas correspondentes, com Todas as linhas correspondem ou Precisa de revisão. Cada linha divergente aparece com seu comprimento e quantos caracteres faltam ou sobram (as 20 primeiras são exibidas). A prévia da primeira linha mostra os caracteres de cada campo; o texto além da última largura aparece como Excedente.';

  @override
  String get helpExampleTitle => 'Exemplo';

  @override
  String get helpExampleContent =>
      'Texto dos registros:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nLarguras dos campos: 3,5,4\nResultado da inspeção: Precisa de revisão\nLinhas: 3 · Comprimento esperado: 12 · Linhas correspondentes: 2\nLinha 3 · comprimento 10 · Faltam 2\nCampo 1: ABC\nCampo 2: 12345\nCampo 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validação e limites';

  @override
  String get helpLimitsContent =>
      'Digite de 1 a 50 larguras, cada uma de 1 a 1000, com total de no máximo 10000. O texto dos registros aceita até 1000 linhas e 100000 caracteres; uma quebra de linha final é ignorada. O comprimento é contado em caracteres, incluindo espaços. O app verifica apenas posições e comprimentos, não o significado, o formato ou a codificação dos valores.';

  @override
  String get helpDataAndPrivacyTitle => 'Dados locais e anúncios';

  @override
  String get helpDataAndPrivacyContent =>
      'O texto dos registros e as larguras dos campos são processados apenas no seu dispositivo e nunca são enviados nem compartilhados. Suas últimas entradas e o resultado ficam salvos neste dispositivo e são restaurados na próxima vez que você abrir o app; Limpar entrada os remove. O app também salva neste dispositivo o idioma e a aparência escolhidos. Um banner de anúncio padrão (Google AdMob) aparece na parte inferior da tela.';

  @override
  String get adPrivacyOptions => 'Privacidade dos anúncios';

  @override
  String get adPrivacyError =>
      'As opções de privacidade estão indisponíveis. Tente novamente mais tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartilhar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Testar exemplo';
}
