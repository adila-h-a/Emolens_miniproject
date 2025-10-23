class PreferenceService {
  static final PreferenceService _instance = PreferenceService._internal();
  factory PreferenceService() => _instance;
  PreferenceService._internal();

  List<String> selectedPreferences = [];

  void setPreferences(List<String> preferences) {
    selectedPreferences = preferences;
  }

  List<String> getPreferences() => selectedPreferences;
}