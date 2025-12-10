import 'package:flutter/material.dart';
import 'package:flutter_application/models/setting_model.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsModel settings = SettingsModel();

  final _storage = StorageService();

  void toggle(String key) {
    switch (key) {
      case "sound":
        settings.sound = !settings.sound;
        break;
      case "vibration":
        settings.vibration = !settings.vibration;
        break;
      case "banner":
        settings.banner = !settings.banner;
        break;
      case "critical":
        settings.criticalMode = !settings.criticalMode;
        break;
    }
    saveSettings();
    notifyListeners();
  }

  Future<void> loadSettings() async {
    final data = await _storage.loadSettings();
    if (data != null) settings = SettingsModel.fromMap(data);
    notifyListeners();
  }

  void saveSettings() => _storage.saveSettings(settings.toMap());
}
