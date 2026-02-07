import 'package:flutter/material.dart';
import '../models/temple_model.dart';
import '../services/firestore_service.dart';
import '../services/local_storage_service.dart';
import '../data/static_temples.dart';

class TempleProvider with ChangeNotifier {
  // final FirestoreService _firestoreService = FirestoreService();
  final LocalStorageService _localStorageService = LocalStorageService();

  List<Temple> _temples = [];
  bool _isLoading = false;
  String? _error;

  List<Temple> get temples => _temples;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> initAppData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final bool isCacheValid = await _localStorageService.isCacheValid();
      final List<Temple> cachedTemples = await _localStorageService.getTemples();

      if (isCacheValid && cachedTemples.isNotEmpty) {
        _temples = cachedTemples;
      } else {
        // Fetch from Firestore if cache is invalid or empty
        try {
          // final List<Temple> freshTemples = await _firestoreService.fetchTemples();
          // _temples = freshTemples;
          // await _localStorageService.saveTemples(freshTemples);
          throw Exception("Firebase disabled for static test");
        } catch (e) {
          debugPrint("Firestore fetch failed: $e");
          // Fallback to cache if network fails, even if expired
          if (cachedTemples.isNotEmpty) {
            _temples = cachedTemples;
            _error = "Showing offline data. Could not update.";
          } else {
            // Fallback to static data if no cache and no network
            _temples = staticTemples;
            _error = "Showing static demo data. No internet connection.";
          }
        }
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearCache() async {
    await _localStorageService.clearCache();
    _temples = [];
    notifyListeners();
  }
}
