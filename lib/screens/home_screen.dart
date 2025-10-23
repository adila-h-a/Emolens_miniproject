import 'package:flutter/material.dart';
import 'dart:io';
import '../widgets/upload_button.dart';
import '../widgets/image_grid.dart';
import '../services/preference_service.dart';
import '../services/emotion_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> selectedImages = [];
  String? capturedImagePath;
  final EmotionService _emotionService = EmotionService();

  void _handleImageSelected(String? imagePath) {
    setState(() {
      capturedImagePath = imagePath;
    });
  }

  Future<void> _processAndShowResults() async {
    // 1. Detect emotion
    final emotion = await _emotionService.detectEmotion(capturedImagePath!);

    // 2. Get suggestions
    final result = await _emotionService.getSuggestions(emotion, selectedImages);

    // 3. Show popup
    _showResultPopup(emotion, result, capturedImagePath!);
  }

  void _showResultPopup(String emotion, Map<String, dynamic> result, String imagePath) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Your Emotional Well-being Suggestions'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              // Face image
              Image.file(File(imagePath), height: 100, width: 100),
              SizedBox(height: 10),
              // Emotion
              Text('Detected Emotion: ${emotion.toUpperCase()}',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              // Base message
              Text(result['base'] ?? ''),
              SizedBox(height: 10),
              // Suggestions
              ...(result['suggestions'] as List<dynamic>).map<Widget>((suggestion) =>
                  ListTile(
                    leading: Icon(Icons.check, color: Colors.green),
                    title: Text(suggestion.toString()),
                  )
              ).toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Close')
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emotion Well-being')),
      body: Column(
        children: [
          // Top Container - Upload Button
          Expanded(
            flex: 1,
            child: UploadButton(onImageSelected: _handleImageSelected),
          ),

          // Bottom Container - Image Grid
          Expanded(
            flex: 3,
            child: ImageGrid(
              onSelectionChanged: (selected) {
                setState(() {
                  selectedImages = selected;
                });
              },
            ),
          ),

          // Submit Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: (selectedImages.isEmpty || capturedImagePath == null) ? null : _processAndShowResults,
              child: const Text('Get Personalized Suggestions'),
            ),
          ),
        ],
      ),
    );
  }
}