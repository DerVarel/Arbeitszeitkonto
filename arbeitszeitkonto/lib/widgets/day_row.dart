import 'package:flutter/material.dart';
import '../models/work_day.dart';
import '../screens/day_screen.dart';

class DayRow extends StatelessWidget {
  final WorkDay day;

  const DayRow({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    Color color = Colors.black;
    if (day.date.weekday == 6) color = Colors.orange;
    if (day.date.weekday == 7) color = Colors.red;

    return ListTile(
      title: Text(
        '${day.date.day}.${day.date.month}.${day.date.year}',
        style: TextStyle(color: color),
      ),
      trailing: Text(
        day.workedHours.toStringAsFixed(2),
        style: TextStyle(color: color),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DayScreen(day: day),
          ),
        );
      },
    );
  }
}
