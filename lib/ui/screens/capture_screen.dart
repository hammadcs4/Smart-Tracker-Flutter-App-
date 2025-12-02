import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/camera_service.dart';
import '../../services/location_service.dart';
import '../../providers/activity_provider.dart';
import '../../models/activity.dart';

class CaptureScreen extends StatefulWidget {
  const CaptureScreen({super.key});

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  final CameraService _cameraService = CameraService();
  String? imagePath;

  @override
  void initState() {
    super.initState();
    _cameraService.initCamera();
  }

  @override
  void dispose() {
    _cameraService.dispose();
    super.dispose();
  }

  void takePicture() async {
    imagePath = await _cameraService.takePicture();
    setState(() {});
  }

  void saveActivity() async {
    final position = await LocationService().getCurrentPosition();

    final activity = Activity(
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: DateTime.now(),
      localImagePath: imagePath,
    );

    // Save using Provider
    await Provider.of<ActivityProvider>(context, listen: false)
        .addActivity(activity);

    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Activity saved successfully!')));

    Navigator.pop(context); // Go back to Home Screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Capture Activity')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          imagePath == null
              ? const Text('No image taken yet')
              : Image.file(File(imagePath!)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: takePicture,
            child: const Text('Take Picture'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: imagePath == null ? null : saveActivity,
            child: const Text('Save Activity'),
          ),
        ],
      ),
    );
  }
}
