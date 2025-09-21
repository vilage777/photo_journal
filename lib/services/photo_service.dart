import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';

class PhotoService {
  final ImagePicker _picker = ImagePicker();
  CameraController? _cameraController;

  Future<File?> pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    return pickedFile != null ? File(pickedFile.path) : null;
  }

  Future<File?> takePhoto() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    return pickedFile != null ? File(pickedFile.path) : null;
  }

  Future<void> initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isNotEmpty) {
      _cameraController = CameraController(cameras[0], ResolutionPreset.medium);
      await _cameraController!.initialize();
    }
  }

  CameraController? get cameraController => _cameraController;

  void disposeCamera() {
    _cameraController?.dispose();
  }
}