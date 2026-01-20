import 'package:flutter/material.dart';
import 'screens/month_screen.dart';

void main() {
  runApp(const ArbeitszeitkontoApp());
}

class ArbeitszeitkontoApp extends StatelessWidget {
  const ArbeitszeitkontoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arbeitszeitkonto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const MonthScreen(),
    );
  }
}
