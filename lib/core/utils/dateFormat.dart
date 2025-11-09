import 'package:intl/intl.dart';

String formatCustomDate(DateTime date) {
  final formatter = DateFormat('EEEE, d MMMM');
  return formatter.format(date);
}

String formatTimeDate(String str){
  final original = DateTime.parse(str);
  final formatted = DateFormat("EEEE, d MMMM h:mm a").format(original);
  return formatted;
}