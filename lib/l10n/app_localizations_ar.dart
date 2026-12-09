// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'فاحص السجلات ثابتة العرض';

  @override
  String get appDescription =>
      'عاين مقاطع الحقول واعثر على الصفوف غير المطابقة لتخطيط ثابت العرض دون اتصال.';

  @override
  String get languageTooltip => 'اختيار اللغة';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get appearanceTooltip => 'اختيار المظهر';

  @override
  String get appearanceMaterial => 'مادي';

  @override
  String get appearanceFlat => 'مسطح';

  @override
  String get appearanceSoft => 'ناعم';

  @override
  String get recordTextLabel => 'نص السجلات';

  @override
  String get recordTextHint => 'الصق صفوفًا ثابتة العرض أو اكتبها';

  @override
  String get fieldWidthsLabel => 'عروض الحقول';

  @override
  String get fieldWidthsHint => 'مثال: 3,5,4';

  @override
  String get inspectRecords => 'فحص السجلات';

  @override
  String get clearInput => 'مسح الإدخال';

  @override
  String get inspectionResult => 'نتيجة الفحص';

  @override
  String rows(int count) {
    return 'الصفوف: $count';
  }

  @override
  String expectedLength(int count) {
    return 'الطول المتوقع: $count';
  }

  @override
  String matchingRows(int count) {
    return 'الصفوف المطابقة: $count';
  }

  @override
  String get allRowsMatch => 'كل الصفوف متطابقة';

  @override
  String get needsReview => 'بحاجة إلى مراجعة';

  @override
  String get fieldPreview => 'معاينة الصف الأول';

  @override
  String fieldValue(int index, String value) {
    return 'الحقل $index: $value';
  }

  @override
  String get emptyValue => '(فارغ)';

  @override
  String overflowValue(String value) {
    return 'المحتوى الزائد: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'الصف $row · الطول $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'أقصر بمقدار $count';
  }

  @override
  String longBy(int count) {
    return 'أطول بمقدار $count';
  }

  @override
  String moreMismatches(int count) {
    return '$count صفوف أخرى غير متطابقة';
  }

  @override
  String get recordRequired => 'أدخل نص السجلات.';

  @override
  String get widthsRequired => 'أدخل عروض الحقول.';

  @override
  String get widthsMalformed => 'استخدم أعدادًا صحيحة موجبة مفصولة بفواصل.';

  @override
  String get widthCountInvalid => 'أدخل من 1 إلى 50 عرضًا للحقول.';

  @override
  String get widthOutOfRange => 'يجب أن يكون عرض كل حقل بين 1 و1000.';

  @override
  String get widthTotalTooLarge => 'لا يمكن أن يتجاوز مجموع العروض 10000.';

  @override
  String get tooManyRows => 'لا يمكن أن يتجاوز النص 1000 صف.';

  @override
  String get textTooLarge => 'لا يمكن أن يتجاوز النص 100000 حرف.';

  @override
  String get helpTooltip => 'المساعدة والدليل';

  @override
  String get helpTitle => 'دليل فاحص سجلات النصوص ثابتة العرض';

  @override
  String get helpProblemSolvedTitle => 'المشكلة التي يعالجها';

  @override
  String get helpProblemSolvedContent =>
      'يطابق سجلات نصية ثابتة العرض (مثل صادرات البنوك أو EDI أو الأنظمة القديمة) مع قائمة بعروض الحقول: يعدّ الصفوف التي يساوي طولها مجموع العروض، ويعرض كيف يُقسَّم الصف الأول إلى حقول.';

  @override
  String get helpHowToUseTitle => 'طريقة الاستخدام';

  @override
  String get helpHowToUseContent =>
      'الصق الصفوف أو اكتبها في «نص السجلات»، سجلًا واحدًا في كل سطر. أدخل «عروض الحقول» أعدادًا صحيحة مفصولة بفواصل (مثل 3,5,4)، ثم اضغط «فحص السجلات». يؤدي «مسح الإدخال» إلى تفريغ الحقلين وإزالة النتيجة.';

  @override
  String get helpReadingResultsTitle => 'قراءة النتائج';

  @override
  String get helpReadingResultsContent =>
      'تعرض النتيجة «الصفوف» و«الطول المتوقع» (مجموع العروض) و«الصفوف المطابقة»، مع «كل الصفوف متطابقة» أو «بحاجة إلى مراجعة». ويُدرج كل صف غير مطابق مع طوله وعدد الأحرف الناقصة أو الزائدة (تظهر أول 20 صفًا). وتعرض «معاينة الصف الأول» أحرف كل حقل، ويظهر النص الذي يتجاوز آخر عرض باسم «المحتوى الزائد».';

  @override
  String get helpExampleTitle => 'مثال توضيحي';

  @override
  String get helpExampleContent =>
      'نص السجلات:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nعروض الحقول: 3,5,4\nنتيجة الفحص: بحاجة إلى مراجعة\nالصفوف: 3 · الطول المتوقع: 12 · الصفوف المطابقة: 2\nالصف 3 · الطول 10 · أقصر بمقدار 2\nالحقل 1: ABC\nالحقل 2: 12345\nالحقل 3: WXYZ';

  @override
  String get helpLimitsTitle => 'التحقق والقيود';

  @override
  String get helpLimitsContent =>
      'أدخل من 1 إلى 50 عرضًا، كل منها بين 1 و1000، بمجموع لا يتجاوز 10000. يمكن أن يحتوي نص السجلات على 1000 صف و100000 حرف كحد أقصى، ويُتجاهل فاصل الأسطر الأخير. يُحسب الطول بالأحرف بما فيها المسافات. يتحقق التطبيق من المواضع والأطوال فقط، لا من معنى القيم أو تنسيقها أو ترميزها.';

  @override
  String get helpDataAndPrivacyTitle => 'البيانات المحلية والإعلانات';

  @override
  String get helpDataAndPrivacyContent =>
      'تتم معالجة نص السجلات وعروض الحقول على جهازك فقط، ولا تُرفع ولا تُشارك أبدًا. تُحفظ آخر مدخلاتك والنتيجة على هذا الجهاز وتُستعاد عند فتح التطبيق في المرة التالية، ويؤدي مسح الإدخال إلى حذفها. يحفظ التطبيق أيضًا على هذا الجهاز اللغة والمظهر اللذين تختارهما. يظهر إعلان بانر قياسي (Google AdMob) أسفل الشاشة.';

  @override
  String get adPrivacyOptions => 'خيارات خصوصية الإعلانات';

  @override
  String get adPrivacyError =>
      'خيارات الخصوصية غير متاحة. يُرجى المحاولة لاحقًا.';

  @override
  String get copyResultTooltip => 'نسخ النتيجة';

  @override
  String get shareResultTooltip => 'مشاركة النتيجة';

  @override
  String get resultCopied => 'تم نسخ النتيجة';

  @override
  String get tryExample => 'جرّب مثالًا';
}
