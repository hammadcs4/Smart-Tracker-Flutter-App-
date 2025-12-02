import 'package:flutter/material.dart';
import '../widgets/map_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example coordinates (Karachi, Pakistan)
    double latitude = 24.8607;
    double longitude = 67.0011;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Tracker Home'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Your Current Location',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            MapWidget(latitude: latitude, longitude: longitude),
          ],
        ),
      ),
    );
  }
}
