import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/temple_model.dart';

class LocalStorageService {
  static const String keyTemples = 'temple_master_data';
  static const String keyLastFetch = 'last_fetch_time';
  static const String keySeniorMode = 'senior_mode';

  // Save Temples
  Future<void> saveTemples(List<Temple> temples) async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(temples.map((t) => t.toJson()).toList());
    await prefs.setString(keyTemples, jsonString);
    await prefs.setString(keyLastFetch, DateTime.now().toIso8601String());
  }

  // Get Temples
  Future<List<Temple>> getTemples() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(keyTemples);
    if (jsonString == null) return [];

    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => Temple.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  // Check Cache Validity (24 hours)
  Future<bool> isCacheValid() async {
    final prefs = await SharedPreferences.getInstance();
    final String? lastFetchStr = prefs.getString(keyLastFetch);
    if (lastFetchStr == null) return false;

    final DateTime lastFetch = DateTime.parse(lastFetchStr);
    final DateTime now = DateTime.now();
    return now.difference(lastFetch).inHours < 24;
  }

  // Clear Cache
  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyTemples);
    await prefs.remove(keyLastFetch);
  }

  // Senior Mode
  Future<void> setSeniorMode(bool isEnabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keySeniorMode, isEnabled);
  }

  Future<bool> getSeniorMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keySeniorMode) ?? false;
  }
}
