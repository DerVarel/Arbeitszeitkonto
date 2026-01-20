class WorkEntry {
  DateTime start;
  DateTime end;
  double breakHours;

  WorkEntry({
    required this.start,
    required this.end,
    this.breakHours = 0,
  });

  double get workedHours =>
      end.difference(start).inMinutes / 60 - breakHours;

  Map<String, dynamic> toJson() => {
    'start': start.toIso8601String(),
    'end': end.toIso8601String(),
    'break': breakHours,
  };

  factory WorkEntry.fromJson(Map<String, dynamic> json) {
    return WorkEntry(
      start: DateTime.parse(json['start']),
      end: DateTime.parse(json['end']),
      breakHours: json['break'],
    );
  }
}
