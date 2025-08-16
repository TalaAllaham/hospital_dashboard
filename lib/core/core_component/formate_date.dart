import 'package:intl/intl.dart';

String formatDate(String dateString) {
  try {
    final date = DateTime.parse(dateString);
    return DateFormat('HH:mm - d/M/y').format(date);
  } catch (e) {
    return dateString;
  }
}