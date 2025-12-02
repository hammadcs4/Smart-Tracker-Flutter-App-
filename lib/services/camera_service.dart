import 'dart:io';
import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;
  Future<void> initCamera() async {
    final cameras = await availableCameras();
    _controller = CameraController(cameras.first, ResolutionPreset.medium);
    await _controller?.initialize();
  }

  Future<String?> takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) return null;
    final file = await _controller!.takePicture();
    return file.path;
  }

  void dispose() {
    _controller?.dispose();
  }
}
