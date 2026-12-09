// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '定宽记录检查器';

  @override
  String get appDescription => '完全离线预览字段切片，并找出不符合定宽布局的行。';

  @override
  String get languageTooltip => '选择语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appearanceTooltip => '选择外观';

  @override
  String get appearanceMaterial => '质感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get recordTextLabel => '记录文本';

  @override
  String get recordTextHint => '粘贴或输入定宽行';

  @override
  String get fieldWidthsLabel => '字段宽度';

  @override
  String get fieldWidthsHint => '例如：3,5,4';

  @override
  String get inspectRecords => '检查记录';

  @override
  String get clearInput => '清除输入';

  @override
  String get inspectionResult => '检查结果';

  @override
  String rows(int count) {
    return '行数：$count';
  }

  @override
  String expectedLength(int count) {
    return '预期长度：$count';
  }

  @override
  String matchingRows(int count) {
    return '匹配行数：$count';
  }

  @override
  String get allRowsMatch => '所有行均匹配';

  @override
  String get needsReview => '需要检查';

  @override
  String get fieldPreview => '首行预览';

  @override
  String fieldValue(int index, String value) {
    return '字段 $index：$value';
  }

  @override
  String get emptyValue => '（空）';

  @override
  String overflowValue(String value) {
    return '溢出：$value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return '第 $row 行 · 长度 $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '短 $count';
  }

  @override
  String longBy(int count) {
    return '长 $count';
  }

  @override
  String moreMismatches(int count) {
    return '另有 $count 个不匹配行';
  }

  @override
  String get recordRequired => '请输入记录文本。';

  @override
  String get widthsRequired => '请输入字段宽度。';

  @override
  String get widthsMalformed => '请使用以逗号分隔的正整数。';

  @override
  String get widthCountInvalid => '请输入 1 至 50 个字段宽度。';

  @override
  String get widthOutOfRange => '每个字段宽度必须为 1 至 1000。';

  @override
  String get widthTotalTooLarge => '字段总宽度不能超过 10000。';

  @override
  String get tooManyRows => '记录文本不能超过 1000 行。';

  @override
  String get textTooLarge => '记录文本不能超过 100000 个字符。';

  @override
  String get helpTooltip => '帮助与指南';

  @override
  String get helpTitle => '定宽记录检查器指南';

  @override
  String get helpProblemSolvedTitle => '解决的问题';

  @override
  String get helpProblemSolvedContent =>
      '将定宽文本记录（例如银行、EDI 或旧系统导出的数据）与字段宽度列表进行核对：统计长度等于总宽度的行数，并预览首行如何拆分为各个字段。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '在“记录文本”中粘贴或输入各行，每行一条记录。在“字段宽度”中输入以逗号分隔的整数（例如 3,5,4），然后点按“检查记录”。“清除输入”会清空两个输入框并移除结果。';

  @override
  String get helpReadingResultsTitle => '查看结果';

  @override
  String get helpReadingResultsContent =>
      '结果显示行数、预期长度（各宽度之和）和匹配行数，并标明“所有行均匹配”或“需要检查”。不匹配的行会连同其长度以及短缺或超出的字符数一起列出（最多显示 20 行）。“首行预览”显示每个字段的字符，超出最后一个宽度的文本显示为“溢出”。';

  @override
  String get helpExampleTitle => '示例';

  @override
  String get helpExampleContent =>
      '记录文本：\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\n字段宽度：3,5,4\n检查结果：需要检查\n行数：3 · 预期长度：12 · 匹配行数：2\n第 3 行 · 长度 10 · 短 2\n字段 1：ABC\n字段 2：12345\n字段 3：WXYZ';

  @override
  String get helpLimitsTitle => '验证与限制';

  @override
  String get helpLimitsContent =>
      '请输入 1 至 50 个宽度，每个为 1 至 1000，总和不超过 10000。记录文本最多 1000 行、100000 个字符，末尾的换行会被忽略。长度按字符数计算，包括空格。应用只检查位置和长度，不检查值的含义、格式或编码。';

  @override
  String get helpDataAndPrivacyTitle => '本地数据与广告';

  @override
  String get helpDataAndPrivacyContent =>
      '记录文本和字段宽度仅在您的设备上处理，不会被上传或分享。最近的输入和结果会保存在此设备上，并在下次打开应用时恢复；点按“清除输入”即可删除。应用还会在此设备上保存您选择的语言和外观。屏幕底部会显示标准横幅广告（Google AdMob）。';

  @override
  String get adPrivacyOptions => '广告隐私选项';

  @override
  String get adPrivacyError => '暂时无法打开隐私选项，请稍后重试。';

  @override
  String get copyResultTooltip => '复制结果';

  @override
  String get shareResultTooltip => '分享结果';

  @override
  String get resultCopied => '已复制结果';

  @override
  String get tryExample => '试用示例';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => '定宽记录检查器';

  @override
  String get appDescription => '完全离线预览字段切片，并找出不符合定宽布局的行。';

  @override
  String get languageTooltip => '选择语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appearanceTooltip => '选择外观';

  @override
  String get appearanceMaterial => '质感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get recordTextLabel => '记录文本';

  @override
  String get recordTextHint => '粘贴或输入定宽行';

  @override
  String get fieldWidthsLabel => '字段宽度';

  @override
  String get fieldWidthsHint => '例如：3,5,4';

  @override
  String get inspectRecords => '检查记录';

  @override
  String get clearInput => '清除输入';

  @override
  String get inspectionResult => '检查结果';

  @override
  String rows(int count) {
    return '行数：$count';
  }

  @override
  String expectedLength(int count) {
    return '预期长度：$count';
  }

  @override
  String matchingRows(int count) {
    return '匹配行数：$count';
  }

  @override
  String get allRowsMatch => '所有行均匹配';

  @override
  String get needsReview => '需要检查';

  @override
  String get fieldPreview => '首行预览';

  @override
  String fieldValue(int index, String value) {
    return '字段 $index：$value';
  }

  @override
  String get emptyValue => '（空）';

  @override
  String overflowValue(String value) {
    return '溢出：$value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return '第 $row 行 · 长度 $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '短 $count';
  }

  @override
  String longBy(int count) {
    return '长 $count';
  }

  @override
  String moreMismatches(int count) {
    return '另有 $count 个不匹配行';
  }

  @override
  String get recordRequired => '请输入记录文本。';

  @override
  String get widthsRequired => '请输入字段宽度。';

  @override
  String get widthsMalformed => '请使用以逗号分隔的正整数。';

  @override
  String get widthCountInvalid => '请输入 1 至 50 个字段宽度。';

  @override
  String get widthOutOfRange => '每个字段宽度必须为 1 至 1000。';

  @override
  String get widthTotalTooLarge => '字段总宽度不能超过 10000。';

  @override
  String get tooManyRows => '记录文本不能超过 1000 行。';

  @override
  String get textTooLarge => '记录文本不能超过 100000 个字符。';

  @override
  String get helpTooltip => '帮助与指南';

  @override
  String get helpTitle => '定宽记录检查器指南';

  @override
  String get helpProblemSolvedTitle => '解决的问题';

  @override
  String get helpProblemSolvedContent =>
      '将定宽文本记录（例如银行、EDI 或旧系统导出的数据）与字段宽度列表进行核对：统计长度等于总宽度的行数，并预览首行如何拆分为各个字段。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '在“记录文本”中粘贴或输入各行，每行一条记录。在“字段宽度”中输入以逗号分隔的整数（例如 3,5,4），然后点按“检查记录”。“清除输入”会清空两个输入框并移除结果。';

  @override
  String get helpReadingResultsTitle => '查看结果';

  @override
  String get helpReadingResultsContent =>
      '结果显示行数、预期长度（各宽度之和）和匹配行数，并标明“所有行均匹配”或“需要检查”。不匹配的行会连同其长度以及短缺或超出的字符数一起列出（最多显示 20 行）。“首行预览”显示每个字段的字符，超出最后一个宽度的文本显示为“溢出”。';

  @override
  String get helpExampleTitle => '示例';

  @override
  String get helpExampleContent =>
      '记录文本：\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\n字段宽度：3,5,4\n检查结果：需要检查\n行数：3 · 预期长度：12 · 匹配行数：2\n第 3 行 · 长度 10 · 短 2\n字段 1：ABC\n字段 2：12345\n字段 3：WXYZ';

  @override
  String get helpLimitsTitle => '验证与限制';

  @override
  String get helpLimitsContent =>
      '请输入 1 至 50 个宽度，每个为 1 至 1000，总和不超过 10000。记录文本最多 1000 行、100000 个字符，末尾的换行会被忽略。长度按字符数计算，包括空格。应用只检查位置和长度，不检查值的含义、格式或编码。';

  @override
  String get helpDataAndPrivacyTitle => '本地数据与广告';

  @override
  String get helpDataAndPrivacyContent =>
      '记录文本和字段宽度仅在您的设备上处理，不会被上传或分享。最近的输入和结果会保存在此设备上，并在下次打开应用时恢复；点按“清除输入”即可删除。应用还会在此设备上保存您选择的语言和外观。屏幕底部会显示标准横幅广告（Google AdMob）。';

  @override
  String get adPrivacyOptions => '广告隐私选项';

  @override
  String get adPrivacyError => '暂时无法打开隐私选项，请稍后重试。';

  @override
  String get copyResultTooltip => '复制结果';

  @override
  String get shareResultTooltip => '分享结果';

  @override
  String get resultCopied => '已复制结果';

  @override
  String get tryExample => '试用示例';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '定寬記錄檢查器';

  @override
  String get appDescription => '完全離線預覽欄位切片，並找出不符合定寬版面的資料列。';

  @override
  String get languageTooltip => '選擇語言';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get appearanceTooltip => '選擇外觀';

  @override
  String get appearanceMaterial => '質感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get recordTextLabel => '記錄文字';

  @override
  String get recordTextHint => '貼上或輸入定寬資料列';

  @override
  String get fieldWidthsLabel => '欄位寬度';

  @override
  String get fieldWidthsHint => '例如：3,5,4';

  @override
  String get inspectRecords => '檢查記錄';

  @override
  String get clearInput => '清除輸入';

  @override
  String get inspectionResult => '檢查結果';

  @override
  String rows(int count) {
    return '資料列：$count';
  }

  @override
  String expectedLength(int count) {
    return '預期長度：$count';
  }

  @override
  String matchingRows(int count) {
    return '相符資料列：$count';
  }

  @override
  String get allRowsMatch => '所有資料列皆相符';

  @override
  String get needsReview => '需要檢查';

  @override
  String get fieldPreview => '首列預覽';

  @override
  String fieldValue(int index, String value) {
    return '欄位 $index：$value';
  }

  @override
  String get emptyValue => '（空白）';

  @override
  String overflowValue(String value) {
    return '溢出：$value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return '第 $row 列 · 長度 $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '短少 $count';
  }

  @override
  String longBy(int count) {
    return '超出 $count';
  }

  @override
  String moreMismatches(int count) {
    return '另有 $count 列不相符';
  }

  @override
  String get recordRequired => '請輸入記錄文字。';

  @override
  String get widthsRequired => '請輸入欄位寬度。';

  @override
  String get widthsMalformed => '請使用以逗號分隔的正整數。';

  @override
  String get widthCountInvalid => '請輸入 1 至 50 個欄位寬度。';

  @override
  String get widthOutOfRange => '每個欄位寬度必須介於 1 到 1000。';

  @override
  String get widthTotalTooLarge => '欄位總寬度不可超過 10000。';

  @override
  String get tooManyRows => '記錄文字不可超過 1000 列。';

  @override
  String get textTooLarge => '記錄文字不可超過 100000 個字元。';

  @override
  String get helpTooltip => '說明與指南';

  @override
  String get helpTitle => '定寬記錄檢查器指南';

  @override
  String get helpProblemSolvedTitle => '解決的問題';

  @override
  String get helpProblemSolvedContent =>
      '將固定寬度文字記錄（例如銀行、EDI 或舊系統匯出的資料）與欄位寬度清單進行比對：計算長度等於總寬度的資料列數，並預覽首列如何拆分為各個欄位。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '在「記錄文字」中貼上或輸入各列，每列一筆記錄。在「欄位寬度」中輸入以逗號分隔的整數（例如 3,5,4），然後點按「檢查記錄」。「清除輸入」會清空兩個輸入欄並移除結果。';

  @override
  String get helpReadingResultsTitle => '查看結果';

  @override
  String get helpReadingResultsContent =>
      '結果會顯示資料列、預期長度（各寬度總和）與相符資料列，並標示「所有資料列皆相符」或「需要檢查」。不相符的資料列會連同長度以及短少或超出的字元數一併列出（最多顯示 20 列）。「首列預覽」顯示每個欄位的字元，超出最後一個寬度的文字會顯示為「溢出」。';

  @override
  String get helpExampleTitle => '範例';

  @override
  String get helpExampleContent =>
      '記錄文字：\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\n欄位寬度：3,5,4\n檢查結果：需要檢查\n資料列：3 · 預期長度：12 · 相符資料列：2\n第 3 列 · 長度 10 · 短少 2\n欄位 1：ABC\n欄位 2：12345\n欄位 3：WXYZ';

  @override
  String get helpLimitsTitle => '驗證與限制';

  @override
  String get helpLimitsContent =>
      '請輸入 1 至 50 個寬度，每個介於 1 到 1000，總和不超過 10000。記錄文字最多 1000 列、100000 個字元，結尾的換行會被忽略。長度以字元數計算，包含空格。應用程式只檢查位置與長度，不檢查值的意義、格式或編碼。';

  @override
  String get helpDataAndPrivacyTitle => '本機資料與廣告';

  @override
  String get helpDataAndPrivacyContent =>
      '記錄文字和欄位寬度只會在您的裝置上處理，不會被上傳或分享。最近的輸入和結果會儲存在此裝置上，並在下次開啟應用程式時還原；點按「清除輸入」即可刪除。應用程式也會在此裝置上儲存您選擇的語言和外觀。螢幕底部會顯示標準橫幅廣告（Google AdMob）。';

  @override
  String get adPrivacyOptions => '廣告隱私選項';

  @override
  String get adPrivacyError => '暫時無法開啟隱私選項，請稍後再試。';

  @override
  String get copyResultTooltip => '複製結果';

  @override
  String get shareResultTooltip => '分享結果';

  @override
  String get resultCopied => '已複製結果';

  @override
  String get tryExample => '試用範例';
}
