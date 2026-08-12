import 'package:intl/intl.dart';

class ActivityFormatter {
  ActivityFormatter._();

  /// ₹50,000
  static String currency(dynamic amount) {
    final value = num.tryParse(
      amount?.toString() ?? "0",
    ) ??
        0;

    return NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    ).format(value);
  }

  /// DAY_WAGE -> Day Wage
  static String title(dynamic text) {
    if (text == null) return "-";

    return text
        .toString()
        .replaceAll("_", " ")
        .split(" ")
        .map((e) {
      if (e.isEmpty) return e;

      return e[0].toUpperCase() +
          e.substring(1).toLowerCase();
    }).join(" ");
  }

  /// null -> "-"
  static String value(dynamic value) {
    if (value == null) return "-";

    if (value.toString().trim().isEmpty) {
      return "-";
    }

    return value.toString();
  }
}