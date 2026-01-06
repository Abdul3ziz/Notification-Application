import 'package:flutter/material.dart';

class ReminderFormScreen extends StatelessWidget {
  final String? reminderId;

  const ReminderFormScreen({super.key, this.reminderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create/Edit Reminder')),
      body: const Center(child: Text('Reminder Form - To be implemented')),
    );
  }
}
