// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Trình kiểm tra bản ghi độ rộng cố định';

  @override
  String get appDescription =>
      'Xem trước các trường và tìm hàng không khớp bố cục độ rộng cố định, hoàn toàn ngoại tuyến.';

  @override
  String get languageTooltip => 'Chọn ngôn ngữ';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get appearanceTooltip => 'Chọn giao diện';

  @override
  String get appearanceMaterial => 'Vật liệu';

  @override
  String get appearanceFlat => 'Phẳng';

  @override
  String get appearanceSoft => 'Mềm';

  @override
  String get recordTextLabel => 'Văn bản bản ghi';

  @override
  String get recordTextHint => 'Dán hoặc nhập các hàng có độ rộng cố định';

  @override
  String get fieldWidthsLabel => 'Độ rộng trường';

  @override
  String get fieldWidthsHint => 'Ví dụ: 3,5,4';

  @override
  String get inspectRecords => 'Kiểm tra bản ghi';

  @override
  String get clearInput => 'Xóa dữ liệu nhập';

  @override
  String get inspectionResult => 'Kết quả kiểm tra';

  @override
  String rows(int count) {
    return 'Số hàng: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Độ dài dự kiến: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Số hàng khớp: $count';
  }

  @override
  String get allRowsMatch => 'Tất cả các hàng đều khớp';

  @override
  String get needsReview => 'Cần xem lại';

  @override
  String get fieldPreview => 'Xem trước hàng đầu tiên';

  @override
  String fieldValue(int index, String value) {
    return 'Trường $index: $value';
  }

  @override
  String get emptyValue => '(trống)';

  @override
  String overflowValue(String value) {
    return 'Phần dư: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Hàng $row · độ dài $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Thiếu $count';
  }

  @override
  String longBy(int count) {
    return 'Thừa $count';
  }

  @override
  String moreMismatches(int count) {
    return 'Còn $count hàng không khớp';
  }

  @override
  String get recordRequired => 'Hãy nhập văn bản bản ghi.';

  @override
  String get widthsRequired => 'Hãy nhập độ rộng trường.';

  @override
  String get widthsMalformed =>
      'Dùng các số nguyên dương phân cách bằng dấu phẩy.';

  @override
  String get widthCountInvalid => 'Nhập từ 1 đến 50 độ rộng trường.';

  @override
  String get widthOutOfRange => 'Mỗi độ rộng trường phải từ 1 đến 1000.';

  @override
  String get widthTotalTooLarge =>
      'Tổng độ rộng trường không được vượt quá 10000.';

  @override
  String get tooManyRows => 'Văn bản bản ghi không được vượt quá 1000 hàng.';

  @override
  String get textTooLarge =>
      'Văn bản bản ghi không được vượt quá 100000 ký tự.';

  @override
  String get helpTooltip => 'Trợ giúp & Hướng dẫn';

  @override
  String get helpTitle => 'Hướng dẫn kiểm tra bản ghi độ rộng cố định';

  @override
  String get helpProblemSolvedTitle => 'Vấn đề giải quyết';

  @override
  String get helpProblemSolvedContent =>
      'Đối chiếu các bản ghi văn bản có độ rộng cố định (ví dụ dữ liệu xuất từ ngân hàng, EDI hoặc hệ thống cũ) với danh sách độ rộng trường: đếm các hàng có độ dài bằng tổng độ rộng và cho xem hàng đầu tiên được chia thành các trường như thế nào.';

  @override
  String get helpHowToUseTitle => 'Cách sử dụng';

  @override
  String get helpHowToUseContent =>
      'Dán hoặc nhập các hàng vào Văn bản bản ghi, mỗi dòng một bản ghi. Nhập Độ rộng trường dưới dạng các số nguyên cách nhau bằng dấu phẩy (ví dụ 3,5,4), rồi nhấn Kiểm tra bản ghi. Xóa dữ liệu nhập làm trống cả hai ô và xóa kết quả.';

  @override
  String get helpReadingResultsTitle => 'Đọc kết quả';

  @override
  String get helpReadingResultsContent =>
      'Kết quả hiển thị Số hàng, Độ dài dự kiến (tổng các độ rộng) và Số hàng khớp, kèm Tất cả các hàng đều khớp hoặc Cần xem lại. Mỗi hàng không khớp được liệt kê cùng độ dài và số ký tự thiếu hoặc thừa (hiển thị 20 hàng đầu tiên). Xem trước hàng đầu tiên hiển thị các ký tự của từng trường; phần văn bản vượt quá độ rộng cuối cùng hiển thị là Phần dư.';

  @override
  String get helpExampleTitle => 'Ví dụ';

  @override
  String get helpExampleContent =>
      'Văn bản bản ghi:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nĐộ rộng trường: 3,5,4\nKết quả kiểm tra: Cần xem lại\nSố hàng: 3 · Độ dài dự kiến: 12 · Số hàng khớp: 2\nHàng 3 · độ dài 10 · Thiếu 2\nTrường 1: ABC\nTrường 2: 12345\nTrường 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Xác thực & Giới hạn';

  @override
  String get helpLimitsContent =>
      'Nhập từ 1 đến 50 độ rộng, mỗi độ rộng từ 1 đến 1000, tổng không quá 10000. Văn bản bản ghi có thể có tối đa 1000 hàng và 100000 ký tự; dấu xuống dòng cuối cùng được bỏ qua. Độ dài được tính theo ký tự, kể cả dấu cách. Ứng dụng chỉ kiểm tra vị trí và độ dài, không kiểm tra ý nghĩa, định dạng hay mã hóa của giá trị.';

  @override
  String get helpDataAndPrivacyTitle => 'Dữ liệu cục bộ & Quảng cáo';

  @override
  String get helpDataAndPrivacyContent =>
      'Văn bản bản ghi và độ rộng trường chỉ được xử lý trên thiết bị của bạn và không bao giờ được tải lên hay chia sẻ. Dữ liệu nhập và kết quả gần nhất được lưu trên thiết bị này và được khôi phục khi bạn mở lại ứng dụng; Xóa dữ liệu nhập sẽ xóa chúng. Ứng dụng cũng lưu ngôn ngữ và giao diện bạn chọn trên thiết bị này. Một biểu ngữ quảng cáo tiêu chuẩn (Google AdMob) hiển thị ở cuối màn hình.';

  @override
  String get adPrivacyOptions => 'Tùy chọn quyền riêng tư quảng cáo';

  @override
  String get adPrivacyError =>
      'Tùy chọn quyền riêng tư hiện không khả dụng. Vui lòng thử lại sau.';

  @override
  String get copyResultTooltip => 'Sao chép kết quả';

  @override
  String get shareResultTooltip => 'Chia sẻ kết quả';

  @override
  String get resultCopied => 'Đã sao chép kết quả';

  @override
  String get tryExample => 'Dùng thử ví dụ';
}
