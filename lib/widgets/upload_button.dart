import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadButton extends StatelessWidget {
  final Function(String?) onImageSelected;

  const UploadButton({super.key, required this.onImageSelected});

  Future<void> _takePhoto() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
    );
    onImageSelected(image?.path);
  }

  Future<void> _pickFromGallery() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    onImageSelected(image?.path);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _takePhoto,
              icon: const Icon(Icons.camera_front),
              label: const Text('Scan Face'),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _pickFromGallery,
              icon: const Icon(Icons.photo_library),
              label: const Text('Upload from Gallery'),
            ),
          ],
        ),
      ),
    );
  }
}