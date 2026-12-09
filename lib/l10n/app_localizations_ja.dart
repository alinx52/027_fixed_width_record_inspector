// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => '固定幅レコード検査';

  @override
  String get appDescription => '完全オフラインでフィールド範囲をプレビューし、固定幅レイアウトに合わない行を見つけます。';

  @override
  String get languageTooltip => '言語を選択';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get appearanceTooltip => '外観を選択';

  @override
  String get appearanceMaterial => 'マテリアル';

  @override
  String get appearanceFlat => 'フラット';

  @override
  String get appearanceSoft => 'ソフト';

  @override
  String get recordTextLabel => 'レコードテキスト';

  @override
  String get recordTextHint => '固定幅の行を貼り付けるか入力';

  @override
  String get fieldWidthsLabel => 'フィールド幅';

  @override
  String get fieldWidthsHint => '例: 3,5,4';

  @override
  String get inspectRecords => 'レコードを検査';

  @override
  String get clearInput => '入力を消去';

  @override
  String get inspectionResult => '検査結果';

  @override
  String rows(int count) {
    return '行数: $count';
  }

  @override
  String expectedLength(int count) {
    return '想定文字数: $count';
  }

  @override
  String matchingRows(int count) {
    return '一致した行: $count';
  }

  @override
  String get allRowsMatch => 'すべての行が一致';

  @override
  String get needsReview => '要確認';

  @override
  String get fieldPreview => '先頭行のプレビュー';

  @override
  String fieldValue(int index, String value) {
    return 'フィールド $index: $value';
  }

  @override
  String get emptyValue => '（空）';

  @override
  String overflowValue(String value) {
    return '超過: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return '$row 行目・長さ $actual・$status';
  }

  @override
  String shortBy(int count) {
    return '$count 文字不足';
  }

  @override
  String longBy(int count) {
    return '$count 文字超過';
  }

  @override
  String moreMismatches(int count) {
    return 'ほか $count 行が不一致';
  }

  @override
  String get recordRequired => 'レコードテキストを入力してください。';

  @override
  String get widthsRequired => 'フィールド幅を入力してください。';

  @override
  String get widthsMalformed => 'カンマ区切りの正の整数を使用してください。';

  @override
  String get widthCountInvalid => 'フィールド幅は1～50個入力してください。';

  @override
  String get widthOutOfRange => '各フィールド幅は1～1000にしてください。';

  @override
  String get widthTotalTooLarge => 'フィールド幅の合計は10000以下にしてください。';

  @override
  String get tooManyRows => 'レコードテキストは1000行以下にしてください。';

  @override
  String get textTooLarge => 'レコードテキストは100000文字以下にしてください。';

  @override
  String get helpTooltip => 'ヘルプと使い方';

  @override
  String get helpTitle => '固定幅レコード検証ガイド';

  @override
  String get helpProblemSolvedTitle => '解決する課題';

  @override
  String get helpProblemSolvedContent =>
      '銀行、EDI、レガシーシステムの出力などの固定長テキストレコードをフィールド幅のリストと照合します。長さが幅の合計と一致する行を数え、先頭行がどのようにフィールドに分かれるかをプレビューします。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      'レコードテキストに行を貼り付けるか入力します（1行に1レコード）。フィールド幅にカンマ区切りの整数（例: 3,5,4）を入力し、「レコードを検査」をタップします。「入力を消去」で両方の入力欄と結果が消去されます。';

  @override
  String get helpReadingResultsTitle => '結果の見方';

  @override
  String get helpReadingResultsContent =>
      '結果には行数、想定文字数（幅の合計）、一致した行と、「すべての行が一致」または「要確認」が表示されます。一致しない行は、長さと不足・超過した文字数とともに最大20行まで一覧表示されます。「先頭行のプレビュー」には各フィールドの文字が表示され、最後の幅を超えた部分は「超過」として表示されます。';

  @override
  String get helpExampleTitle => '具体例';

  @override
  String get helpExampleContent =>
      'レコードテキスト:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nフィールド幅: 3,5,4\n検査結果: 要確認\n行数: 3 · 想定文字数: 12 · 一致した行: 2\n3 行目・長さ 10・2 文字不足\nフィールド 1: ABC\nフィールド 2: 12345\nフィールド 3: WXYZ';

  @override
  String get helpLimitsTitle => '検証と制限事項';

  @override
  String get helpLimitsContent =>
      '幅は1～50個、それぞれ1～1000、合計10000以下で入力してください。レコードテキストは最大1000行・100000文字で、末尾の改行は無視されます。長さはスペースを含む文字数で数えます。アプリが確認するのは位置と長さだけで、値の意味、形式、文字コードは検査しません。';

  @override
  String get helpDataAndPrivacyTitle => 'ローカルデータと広告';

  @override
  String get helpDataAndPrivacyContent =>
      'レコードテキストとフィールド幅は端末内でのみ処理され、アップロードや共有はされません。最新の入力と結果はこの端末に保存され、次にアプリを開いたときに復元されます。「入力を消去」で削除できます。アプリは選択した言語と外観もこの端末に保存します。画面下部に標準バナー広告（Google AdMob）が表示されます。';

  @override
  String get adPrivacyOptions => '広告のプライバシー設定';

  @override
  String get adPrivacyError => 'プライバシー設定を開けません。後でもう一度お試しください。';

  @override
  String get copyResultTooltip => '結果をコピー';

  @override
  String get shareResultTooltip => '結果を共有';

  @override
  String get resultCopied => '結果をコピーしました';

  @override
  String get tryExample => '例を試す';
}
