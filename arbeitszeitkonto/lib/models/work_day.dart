import 'work_entry.dart';

class WorkDay {
  DateTime date;
  double targetHours;
  List<WorkEntry> entries;

  WorkDay({
    required this.date,
    required this.targetHours,
    List<WorkEntry>? entries,
  }) : entries = entries ?? [];

  double get workedHours =>
      entries.fold(0, (s, e) => s + e.workedHours);

  double get difference => workedHours - targetHours;

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'target': targetHours,
    'entries': entries.map((e) => e.toJson()).toList(),
  };

  factory WorkDay.fromJson(Map<String, dynamic> json) {
    return WorkDay(
      date: DateTime.parse(json['date']),
      targetHours: json['target'],
      entries: (json['entries'] as List)
          .map((e) => WorkEntry.fromJson(e))
          .toList(),
    );
  }
}
