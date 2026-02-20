import 'package:flutter/material.dart';

class ScheduleJobsScreen extends StatelessWidget {
  const ScheduleJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Schedule Jobs')),
      body: Center(child: Text('BCW Customer Schedule Jobs Screen')),
    );
  }
}
