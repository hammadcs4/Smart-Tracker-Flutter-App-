import 'package:flutter/material.dart';
import '../widgets/activity_card.dart';

class ActivityListScreen extends StatelessWidget {
  const ActivityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data
    final activities = [
      {'title': 'Walked in park', 'timestamp': '2025-11-30 10:00'},
      {'title': 'Visited shop', 'timestamp': '2025-11-30 12:30'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Activity History')),
      body: ListView.builder(
        itemCount: activities.length,
        itemBuilder: (context, index) {
          return ActivityCard(
            title: activities[index]['title']!,
            timestamp: activities[index]['timestamp']!,
          );
        },
      ),
    );
  }
}
