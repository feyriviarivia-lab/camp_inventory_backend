import 'package:intl/intl.dart';

/// Helper format tanggal untuk tampilan Indonesia.
class DateFormatter {
  DateFormatter._();

  static final DateFormat _displayFormat = DateFormat('EEEE, d MMMM yyyy', 'id_ID');
  static final DateFormat _shortFormat = DateFormat('d MMM yyyy', 'id_ID');
  static final DateFormat _apiFormat = DateFormat('yyyy-MM-dd');

  /// Format tanggal lengkap untuk dashboard.
  static String formatToday() {
    return _displayFormat.format(DateTime.now());
  }

  /// Format tanggal singkat.
  static String formatShort(DateTime? date) {
    if (date == null) return '-';
    return _shortFormat.format(date);
  }

  /// Parse tanggal dari API.
  static DateTime? parseApi(String? value) {
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  /// Format tanggal untuk API.
  static String formatApi(DateTime date) {
    return _apiFormat.format(date);
  }
}

/// Helper format mata uang Rupiah.
String formatCurrency(num value) {
  final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  return formatter.format(value);
}
