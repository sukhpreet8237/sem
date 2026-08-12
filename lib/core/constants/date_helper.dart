import 'package:intl/intl.dart';

class DateHelper {
  static String formatDate(String date) {
    try {
      return DateFormat('dd MMM yyyy')
          .format(DateTime.parse(date).toLocal());
    } catch (_) {
      return date;
    }
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date.toLocal());
  }
}