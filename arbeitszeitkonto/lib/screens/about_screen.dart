import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Über diese App')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Diese App basiert funktional auf dem Open-Source-Projekt '
          '„Arbeitszeitkonto“.\n\n'
          'Lizenz: GNU GPL v3',
        ),
      ),
    );
  }
}
