// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '고정 폭 레코드 검사기';

  @override
  String get appDescription => '오프라인에서 필드 구간을 미리 보고 고정 폭 레이아웃과 맞지 않는 행을 찾으세요.';

  @override
  String get languageTooltip => '언어 선택';

  @override
  String get privacyPolicy => '개인정보처리방침';

  @override
  String get appearanceTooltip => '화면 스타일 선택';

  @override
  String get appearanceMaterial => '머티리얼';

  @override
  String get appearanceFlat => '플랫';

  @override
  String get appearanceSoft => '소프트';

  @override
  String get recordTextLabel => '레코드 텍스트';

  @override
  String get recordTextHint => '고정 폭 행을 붙여넣거나 입력하세요';

  @override
  String get fieldWidthsLabel => '필드 너비';

  @override
  String get fieldWidthsHint => '예: 3,5,4';

  @override
  String get inspectRecords => '레코드 검사';

  @override
  String get clearInput => '입력 지우기';

  @override
  String get inspectionResult => '검사 결과';

  @override
  String rows(int count) {
    return '행: $count';
  }

  @override
  String expectedLength(int count) {
    return '예상 길이: $count';
  }

  @override
  String matchingRows(int count) {
    return '일치하는 행: $count';
  }

  @override
  String get allRowsMatch => '모든 행이 일치합니다';

  @override
  String get needsReview => '검토 필요';

  @override
  String get fieldPreview => '첫 번째 행 미리보기';

  @override
  String fieldValue(int index, String value) {
    return '필드 $index: $value';
  }

  @override
  String get emptyValue => '(비어 있음)';

  @override
  String overflowValue(String value) {
    return '초과 내용: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return '$row행 · 길이 $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '$count자 부족';
  }

  @override
  String longBy(int count) {
    return '$count자 초과';
  }

  @override
  String moreMismatches(int count) {
    return '불일치 행 $count개 더 있음';
  }

  @override
  String get recordRequired => '레코드 텍스트를 입력하세요.';

  @override
  String get widthsRequired => '필드 너비를 입력하세요.';

  @override
  String get widthsMalformed => '쉼표로 구분한 양의 정수를 사용하세요.';

  @override
  String get widthCountInvalid => '필드 너비를 1개에서 50개까지 입력하세요.';

  @override
  String get widthOutOfRange => '각 필드 너비는 1에서 1000 사이여야 합니다.';

  @override
  String get widthTotalTooLarge => '전체 필드 너비는 10000을 초과할 수 없습니다.';

  @override
  String get tooManyRows => '레코드 텍스트는 1000행을 초과할 수 없습니다.';

  @override
  String get textTooLarge => '레코드 텍스트는 100000자를 초과할 수 없습니다.';

  @override
  String get helpTooltip => '도움말 및 안내';

  @override
  String get helpTitle => '고정폭 레코드 검사기 안내';

  @override
  String get helpProblemSolvedTitle => '해결하는 문제';

  @override
  String get helpProblemSolvedContent =>
      '은행, EDI, 레거시 시스템 내보내기 같은 고정 폭 텍스트 레코드를 필드 너비 목록과 비교합니다. 길이가 전체 너비와 일치하는 행 수를 세고 첫 번째 행이 필드로 어떻게 나뉘는지 미리 보여 줍니다.';

  @override
  String get helpHowToUseTitle => '사용 방법';

  @override
  String get helpHowToUseContent =>
      '레코드 텍스트에 행을 붙여넣거나 입력하세요(한 줄에 레코드 하나). 필드 너비에 쉼표로 구분한 정수(예: 3,5,4)를 입력하고 레코드 검사를 누르세요. 입력 지우기는 두 입력란과 결과를 모두 지웁니다.';

  @override
  String get helpReadingResultsTitle => '결과 확인';

  @override
  String get helpReadingResultsContent =>
      '결과에는 행, 예상 길이(너비의 합), 일치하는 행이 표시되고 \'모든 행이 일치합니다\' 또는 \'검토 필요\'가 함께 나옵니다. 일치하지 않는 행은 길이와 부족하거나 초과한 글자 수와 함께 최대 20개까지 나열됩니다. 첫 번째 행 미리보기는 필드별 글자를 보여 주며, 마지막 너비를 넘는 텍스트는 초과 내용으로 표시됩니다.';

  @override
  String get helpExampleTitle => '대표 예시';

  @override
  String get helpExampleContent =>
      '레코드 텍스트:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\n필드 너비: 3,5,4\n검사 결과: 검토 필요\n행: 3 · 예상 길이: 12 · 일치하는 행: 2\n3행 · 길이 10 · 2자 부족\n필드 1: ABC\n필드 2: 12345\n필드 3: WXYZ';

  @override
  String get helpLimitsTitle => '검증 및 제한사항';

  @override
  String get helpLimitsContent =>
      '너비는 1~50개, 각각 1~1000, 합계 10000 이하로 입력하세요. 레코드 텍스트는 최대 1000행, 100000자까지 가능하며 마지막 줄바꿈은 무시됩니다. 길이는 공백을 포함한 글자 수로 셉니다. 앱은 위치와 길이만 확인하며 값의 의미, 형식, 인코딩은 검사하지 않습니다.';

  @override
  String get helpDataAndPrivacyTitle => '로컬 데이터 및 광고';

  @override
  String get helpDataAndPrivacyContent =>
      '레코드 텍스트와 필드 너비는 기기 안에서만 처리되며 업로드되거나 공유되지 않습니다. 최근 입력과 결과는 이 기기에 저장되어 다음에 앱을 열 때 복원되며, 입력 지우기를 누르면 삭제됩니다. 앱은 선택한 언어와 화면 스타일도 이 기기에 저장합니다. 화면 하단에 표준 배너 광고(Google AdMob)가 표시됩니다.';

  @override
  String get adPrivacyOptions => '광고 개인정보 설정';

  @override
  String get adPrivacyError => '개인정보 설정을 열 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get copyResultTooltip => '결과 복사';

  @override
  String get shareResultTooltip => '결과 공유';

  @override
  String get resultCopied => '결과를 복사했습니다';

  @override
  String get tryExample => '예시로 해 보기';
}
