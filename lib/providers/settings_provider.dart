import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class SettingsProvider with ChangeNotifier {
  final LocalStorageService _localStorageService = LocalStorageService();
  bool _isSeniorMode = false;

  bool get isSeniorMode => _isSeniorMode;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _isSeniorMode = await _localStorageService.getSeniorMode();
    notifyListeners();
  }

  Future<void> toggleSeniorMode(bool value) async {
    _isSeniorMode = value;
    await _localStorageService.setSeniorMode(value);
    notifyListeners();
  }
}
