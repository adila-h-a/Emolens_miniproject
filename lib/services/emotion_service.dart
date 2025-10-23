import 'dart:convert';
import 'package:flutter/services.dart';

class EmotionService {
  Future<Map<String, dynamic>> getSuggestions(String emotion, List<String> selectedPreferences) async {
    try {
      print("Loading suggestions for emotion: $emotion");
      print("Selected preferences: $selectedPreferences");

      // Load JSON data
      final String jsonString = await rootBundle.loadString('assets/preferences/suggestions.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      final emotionData = jsonData['emotions'][emotion.toLowerCase()];
      print("Emotion data found: ${emotionData != null}");

      if (emotionData == null) {
        return {
          'base': 'No suggestions available for $emotion.',
          'suggestions': []
        };
      }

      // Get suggestions for selected preferences
      List<String> personalizedSuggestions = [];
      for (String preference in selectedPreferences) {
        // Extract preference key from image path (e.g., "assets/images/beach.jpg" -> "beach")
        String preferenceKey = preference.split('/').last.split('.').first;
        print("Checking preference key: $preferenceKey");

        if (emotionData['suggestions'][preferenceKey] != null) {
          personalizedSuggestions.add(emotionData['suggestions'][preferenceKey]);
          print("Added suggestion for $preferenceKey");
        } else {
          print("No suggestion found for key: $preferenceKey");
        }
      }

      print("Final suggestions count: ${personalizedSuggestions.length}");

      return {
        'base': emotionData['base'],
        'suggestions': personalizedSuggestions,
      };
    } catch (e) {
      print("Error in getSuggestions: $e");
      return {
        'base': 'Error loading suggestions.',
        'suggestions': ['Please try again.']
      };
    }
  }

  // Mock emotion detection - replace with your actual ML model
  Future<String> detectEmotion(String imagePath) async {
    await Future.delayed(const Duration(seconds: 1));
    // Mock - replace with real detection
    List<String> emotions = ['happy'];
    String emotion = emotions[DateTime.now().millisecond % 1];
    print("Detected emotion: $emotion");
    return emotion;
  }
}