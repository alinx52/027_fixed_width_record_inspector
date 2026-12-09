// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'निश्चित चौड़ाई रिकॉर्ड निरीक्षक';

  @override
  String get appDescription =>
      'पूरी तरह ऑफ़लाइन फ़ील्ड खंडों का पूर्वावलोकन करें और निश्चित-चौड़ाई लेआउट से अलग पंक्तियाँ खोजें।';

  @override
  String get languageTooltip => 'भाषा चुनें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get appearanceTooltip => 'रूप चुनें';

  @override
  String get appearanceMaterial => 'मटेरियल';

  @override
  String get appearanceFlat => 'समतल';

  @override
  String get appearanceSoft => 'कोमल';

  @override
  String get recordTextLabel => 'रिकॉर्ड टेक्स्ट';

  @override
  String get recordTextHint => 'निश्चित-चौड़ाई पंक्तियाँ चिपकाएँ या लिखें';

  @override
  String get fieldWidthsLabel => 'फ़ील्ड की चौड़ाइयाँ';

  @override
  String get fieldWidthsHint => 'उदाहरण: 3,5,4';

  @override
  String get inspectRecords => 'रिकॉर्ड जाँचें';

  @override
  String get clearInput => 'इनपुट साफ़ करें';

  @override
  String get inspectionResult => 'जाँच परिणाम';

  @override
  String rows(int count) {
    return 'पंक्तियाँ: $count';
  }

  @override
  String expectedLength(int count) {
    return 'अपेक्षित लंबाई: $count';
  }

  @override
  String matchingRows(int count) {
    return 'मिलती पंक्तियाँ: $count';
  }

  @override
  String get allRowsMatch => 'सभी पंक्तियाँ मेल खाती हैं';

  @override
  String get needsReview => 'समीक्षा आवश्यक';

  @override
  String get fieldPreview => 'पहली पंक्ति का पूर्वावलोकन';

  @override
  String fieldValue(int index, String value) {
    return 'फ़ील्ड $index: $value';
  }

  @override
  String get emptyValue => '(खाली)';

  @override
  String overflowValue(String value) {
    return 'अतिरिक्त: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'पंक्ति $row · लंबाई $actual · $status';
  }

  @override
  String shortBy(int count) {
    return '$count कम';
  }

  @override
  String longBy(int count) {
    return '$count अधिक';
  }

  @override
  String moreMismatches(int count) {
    return '$count और बेमेल पंक्तियाँ';
  }

  @override
  String get recordRequired => 'रिकॉर्ड टेक्स्ट दर्ज करें।';

  @override
  String get widthsRequired => 'फ़ील्ड की चौड़ाइयाँ दर्ज करें।';

  @override
  String get widthsMalformed =>
      'कॉमा से अलग किए गए धनात्मक पूर्णांक उपयोग करें।';

  @override
  String get widthCountInvalid => '1 से 50 फ़ील्ड चौड़ाइयाँ दर्ज करें।';

  @override
  String get widthOutOfRange => 'हर फ़ील्ड चौड़ाई 1 से 1000 के बीच होनी चाहिए।';

  @override
  String get widthTotalTooLarge =>
      'कुल फ़ील्ड चौड़ाई 10000 से अधिक नहीं हो सकती।';

  @override
  String get tooManyRows =>
      'रिकॉर्ड टेक्स्ट 1000 पंक्तियों से अधिक नहीं हो सकता।';

  @override
  String get textTooLarge =>
      'रिकॉर्ड टेक्स्ट 100000 वर्णों से अधिक नहीं हो सकता।';

  @override
  String get helpTooltip => 'सहायता और मार्गदर्शिका';

  @override
  String get helpTitle => 'निश्चित चौड़ाई रिकॉर्ड निरीक्षक मार्गदर्शिका';

  @override
  String get helpProblemSolvedTitle => 'समस्या का समाधान';

  @override
  String get helpProblemSolvedContent =>
      'फ़िक्स्ड-विड्थ टेक्स्ट रिकॉर्ड (जैसे बैंक, EDI या पुराने सिस्टम के एक्सपोर्ट) को फ़ील्ड चौड़ाइयों की सूची से मिलाता है: उन पंक्तियों को गिनता है जिनकी लंबाई कुल चौड़ाई के बराबर है, और दिखाता है कि पहली पंक्ति फ़ील्ड में कैसे बँटती है।';

  @override
  String get helpHowToUseTitle => 'उपयोग कैसे करें';

  @override
  String get helpHowToUseContent =>
      '\"रिकॉर्ड टेक्स्ट\" में पंक्तियाँ चिपकाएँ या टाइप करें, हर पंक्ति में एक रिकॉर्ड। \"फ़ील्ड की चौड़ाइयाँ\" में कॉमा से अलग की गई पूर्ण संख्याएँ दर्ज करें (जैसे 3,5,4) और \"रिकॉर्ड जाँचें\" पर टैप करें। \"इनपुट साफ़ करें\" दोनों फ़ील्ड खाली करता है और परिणाम हटा देता है।';

  @override
  String get helpReadingResultsTitle => 'परिणाम कैसे समझें';

  @override
  String get helpReadingResultsContent =>
      'परिणाम में पंक्तियाँ, अपेक्षित लंबाई (चौड़ाइयों का योग) और मिलती पंक्तियाँ दिखती हैं, साथ में \"सभी पंक्तियाँ मेल खाती हैं\" या \"समीक्षा आवश्यक\"। हर बेमेल पंक्ति उसकी लंबाई और कम या अधिक वर्णों की संख्या के साथ दिखती है (पहली 20 दिखाई जाती हैं)। \"पहली पंक्ति का पूर्वावलोकन\" हर फ़ील्ड के वर्ण दिखाता है; आखिरी चौड़ाई के बाद का टेक्स्ट \"अतिरिक्त\" के रूप में दिखता है।';

  @override
  String get helpExampleTitle => 'उदाहरण';

  @override
  String get helpExampleContent =>
      'रिकॉर्ड टेक्स्ट:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nफ़ील्ड की चौड़ाइयाँ: 3,5,4\nजाँच परिणाम: समीक्षा आवश्यक\nपंक्तियाँ: 3 · अपेक्षित लंबाई: 12 · मिलती पंक्तियाँ: 2\nपंक्ति 3 · लंबाई 10 · 2 कम\nफ़ील्ड 1: ABC\nफ़ील्ड 2: 12345\nफ़ील्ड 3: WXYZ';

  @override
  String get helpLimitsTitle => 'सत्यापन और सीमाएं';

  @override
  String get helpLimitsContent =>
      '1 से 50 चौड़ाइयाँ दर्ज करें, हर एक 1 से 1000 के बीच और कुल 10000 से अधिक नहीं। रिकॉर्ड टेक्स्ट में अधिकतम 1000 पंक्तियाँ और 100000 वर्ण हो सकते हैं; आखिरी लाइन ब्रेक को अनदेखा किया जाता है। लंबाई वर्णों में गिनी जाती है, जिसमें स्पेस भी शामिल हैं। ऐप केवल स्थिति और लंबाई जाँचता है, मानों का अर्थ, फ़ॉर्मैट या एन्कोडिंग नहीं।';

  @override
  String get helpDataAndPrivacyTitle => 'स्थानीय डेटा और विज्ञापन';

  @override
  String get helpDataAndPrivacyContent =>
      'रिकॉर्ड टेक्स्ट और फ़ील्ड की चौड़ाइयाँ केवल आपके डिवाइस पर प्रोसेस होती हैं और कभी अपलोड या साझा नहीं की जातीं। आपके नवीनतम इनपुट और परिणाम इस डिवाइस पर सहेजे जाते हैं और अगली बार ऐप खोलने पर बहाल हो जाते हैं; इनपुट साफ़ करें उन्हें हटा देता है। ऐप इस डिवाइस पर आपकी चुनी हुई भाषा और रूप भी सहेजता है। स्क्रीन के नीचे एक मानक बैनर विज्ञापन (Google AdMob) दिखता है।';

  @override
  String get adPrivacyOptions => 'विज्ञापन निजता विकल्प';

  @override
  String get adPrivacyError =>
      'निजता विकल्प उपलब्ध नहीं हैं। कृपया बाद में फिर कोशिश करें।';

  @override
  String get copyResultTooltip => 'परिणाम कॉपी करें';

  @override
  String get shareResultTooltip => 'परिणाम साझा करें';

  @override
  String get resultCopied => 'परिणाम कॉपी किया गया';

  @override
  String get tryExample => 'उदाहरण आज़माएँ';
}
