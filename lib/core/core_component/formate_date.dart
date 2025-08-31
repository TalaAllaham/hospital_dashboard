import 'package:intl/intl.dart';

String formatDate(String dateString) {
  try {
    final date = DateTime.parse(dateString);
    return DateFormat('HH:mm - d/M/y').format(date);
  } catch (e) {
    return dateString;
  }
}
  String formatTime(String? timeString) {
    if (timeString == null || timeString.isEmpty) return "";
    try {
      final date = DateFormat.Hms().parse(timeString);
      return DateFormat.Hm().format(date);
    } catch (e) {
      return timeString;
    }
  }