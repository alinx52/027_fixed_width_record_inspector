// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pemeriksa Rekaman Lebar Tetap';

  @override
  String get appDescription =>
      'Pratinjau potongan bidang dan temukan baris yang tidak sesuai tata letak lebar tetap secara luring.';

  @override
  String get languageTooltip => 'Pilih bahasa';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get appearanceTooltip => 'Pilih tampilan';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Datar';

  @override
  String get appearanceSoft => 'Lembut';

  @override
  String get recordTextLabel => 'Teks rekaman';

  @override
  String get recordTextHint => 'Tempel atau ketik baris lebar tetap';

  @override
  String get fieldWidthsLabel => 'Lebar bidang';

  @override
  String get fieldWidthsHint => 'Contoh: 3,5,4';

  @override
  String get inspectRecords => 'Periksa rekaman';

  @override
  String get clearInput => 'Hapus masukan';

  @override
  String get inspectionResult => 'Hasil pemeriksaan';

  @override
  String rows(int count) {
    return 'Baris: $count';
  }

  @override
  String expectedLength(int count) {
    return 'Panjang yang diharapkan: $count';
  }

  @override
  String matchingRows(int count) {
    return 'Baris yang cocok: $count';
  }

  @override
  String get allRowsMatch => 'Semua baris cocok';

  @override
  String get needsReview => 'Perlu ditinjau';

  @override
  String get fieldPreview => 'Pratinjau baris pertama';

  @override
  String fieldValue(int index, String value) {
    return 'Bidang $index: $value';
  }

  @override
  String get emptyValue => '(kosong)';

  @override
  String overflowValue(String value) {
    return 'Kelebihan: $value';
  }

  @override
  String mismatchRow(int row, int actual, String status) {
    return 'Baris $row · panjang $actual · $status';
  }

  @override
  String shortBy(int count) {
    return 'Kurang $count';
  }

  @override
  String longBy(int count) {
    return 'Lebih $count';
  }

  @override
  String moreMismatches(int count) {
    return '$count baris tidak cocok lainnya';
  }

  @override
  String get recordRequired => 'Masukkan teks rekaman.';

  @override
  String get widthsRequired => 'Masukkan lebar bidang.';

  @override
  String get widthsMalformed =>
      'Gunakan bilangan bulat positif yang dipisahkan koma.';

  @override
  String get widthCountInvalid => 'Masukkan 1 sampai 50 lebar bidang.';

  @override
  String get widthOutOfRange => 'Setiap lebar bidang harus antara 1 dan 1000.';

  @override
  String get widthTotalTooLarge =>
      'Total lebar bidang tidak boleh melebihi 10000.';

  @override
  String get tooManyRows => 'Teks rekaman tidak boleh melebihi 1000 baris.';

  @override
  String get textTooLarge =>
      'Teks rekaman tidak boleh melebihi 100000 karakter.';

  @override
  String get helpTooltip => 'Bantuan & Panduan';

  @override
  String get helpTitle => 'Panduan Pemeriksa Rekam Lebar Tetap';

  @override
  String get helpProblemSolvedTitle => 'Masalah yang Diatasi';

  @override
  String get helpProblemSolvedContent =>
      'Mencocokkan rekaman teks lebar tetap (misalnya ekspor bank, EDI, atau sistem lama) dengan daftar lebar bidang: menghitung baris yang panjangnya sama dengan total lebar dan menampilkan cara baris pertama dibagi menjadi bidang.';

  @override
  String get helpHowToUseTitle => 'Cara Penggunaan';

  @override
  String get helpHowToUseContent =>
      'Tempel atau ketik baris di Teks rekaman, satu rekaman per baris. Masukkan Lebar bidang sebagai bilangan bulat yang dipisahkan koma (misalnya 3,5,4), lalu ketuk Periksa rekaman. Hapus masukan mengosongkan kedua kolom dan menghapus hasil.';

  @override
  String get helpReadingResultsTitle => 'Membaca Hasil';

  @override
  String get helpReadingResultsContent =>
      'Hasil menampilkan Baris, Panjang yang diharapkan (jumlah semua lebar), dan Baris yang cocok, disertai Semua baris cocok atau Perlu ditinjau. Setiap baris yang tidak cocok dicantumkan beserta panjangnya dan berapa karakter yang kurang atau lebih (20 baris pertama ditampilkan). Pratinjau baris pertama menampilkan karakter setiap bidang; teks setelah lebar terakhir muncul sebagai Kelebihan.';

  @override
  String get helpExampleTitle => 'Contoh';

  @override
  String get helpExampleContent =>
      'Teks rekaman:\nABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ\nLebar bidang: 3,5,4\nHasil pemeriksaan: Perlu ditinjau\nBaris: 3 · Panjang yang diharapkan: 12 · Baris yang cocok: 2\nBaris 3 · panjang 10 · Kurang 2\nBidang 1: ABC\nBidang 2: 12345\nBidang 3: WXYZ';

  @override
  String get helpLimitsTitle => 'Validasi & Batasan';

  @override
  String get helpLimitsContent =>
      'Masukkan 1 sampai 50 lebar, masing-masing 1 sampai 1000, dengan total paling banyak 10000. Teks rekaman boleh berisi hingga 1000 baris dan 100000 karakter; jeda baris terakhir diabaikan. Panjang dihitung dalam karakter, termasuk spasi. Aplikasi hanya memeriksa posisi dan panjang, bukan arti, format, atau pengodean nilai.';

  @override
  String get helpDataAndPrivacyTitle => 'Data Lokal & Iklan';

  @override
  String get helpDataAndPrivacyContent =>
      'Teks rekaman dan lebar bidang hanya diproses di perangkat Anda dan tidak pernah diunggah atau dibagikan. Masukan dan hasil terakhir Anda disimpan di perangkat ini dan dipulihkan saat Anda membuka aplikasi lagi; Hapus masukan akan menghapusnya. Aplikasi juga menyimpan pilihan bahasa dan tampilan Anda di perangkat ini. Banner iklan standar (Google AdMob) ditampilkan di bagian bawah layar.';

  @override
  String get adPrivacyOptions => 'Opsi privasi iklan';

  @override
  String get adPrivacyError => 'Opsi privasi tidak tersedia. Coba lagi nanti.';

  @override
  String get copyResultTooltip => 'Salin hasil';

  @override
  String get shareResultTooltip => 'Bagikan hasil';

  @override
  String get resultCopied => 'Hasil disalin';

  @override
  String get tryExample => 'Coba contoh';
}
