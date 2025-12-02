import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  final String title;
  final String timestamp;

  const ActivityCard({super.key, required this.title, required this.timestamp});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(timestamp),
      ),
    );
  }
}
