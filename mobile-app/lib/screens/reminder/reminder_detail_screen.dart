import 'package:flutter/material.dart';

class ReminderDetailScreen extends StatelessWidget {
  final String reminderId;

  const ReminderDetailScreen({super.key, required this.reminderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reminder Details')),
      body: const Center(child: Text('Reminder Detail - To be implemented')),
    );
  }
}
