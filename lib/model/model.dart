
import 'package:flutter/material.dart';

class Session {
  final String title;
  final String description;
  final DateTime date;
  final TimeOfDay time;
  bool done;

  Session({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.done = false,
  });

  DateTime get dateTime =>
      DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  const days = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];

  return '${days[d.weekday - 1]}, ${d.day} ${months[d.month - 1]}';
}
