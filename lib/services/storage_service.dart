import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  Future<void> saveSettings(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("settings", jsonEncode(data));
  }

  Future<Map<String, dynamic>?> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString("settings");
    return raw == null ? null : jsonDecode(raw);
  }

  Future<void> saveEvents(List<Map<String, dynamic>> events) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("events", jsonEncode(events));
  }

  Future<List<Map<String, dynamic>>> loadEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString("events");
    return raw == null
        ? []
        : List<Map<String, dynamic>>.from(jsonDecode(raw));
  }
}
