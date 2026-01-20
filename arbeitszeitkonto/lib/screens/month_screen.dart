import 'package:flutter/material.dart';
import '../models/work_day.dart';
import '../widgets/day_row.dart';

class MonthScreen extends StatelessWidget {
  const MonthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final days = List.generate(
      DateTime(now.year, now.month + 1, 0).day,
      (i) {
        final date = DateTime(now.year, now.month, i + 1);
        final weekend = date.weekday >= 6;
        return WorkDay(
          date: date,
          targetHours: weekend ? 0 : 8,
        );
      },
    );

    final worked = days.fold(0.0, (s, d) => s + d.workedHours);
    final target = days.fold(0.0, (s, d) => s + d.targetHours);

    return Scaffold(
      appBar: AppBar(title: const Text('Arbeitszeitkonto')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Soll: ${target.toStringAsFixed(2)} h'),
                Text('Ist: ${worked.toStringAsFixed(2)} h'),
                Text(
                  'Differenz: ${(worked - target).toStringAsFixed(2)} h',
                  style: TextStyle(
                    color: worked >= target ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView(
              children: days.map((d) => DayRow(day: d)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
