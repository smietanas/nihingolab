import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {
  AppSettings._();

  static final AppSettings instance = AppSettings._();

  static const String _showRomajiKey = 'show_romaji';

  bool _showRomaji = true;

  bool get showRomaji => _showRomaji;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _showRomaji = prefs.getBool(_showRomajiKey) ?? true;
    } catch (_) {
      _showRomaji = true;
    }
    notifyListeners();
  }

  Future<void> setShowRomaji(bool value, {bool persist = true}) async {
    if (_showRomaji == value) {
      return;
    }
    _showRomaji = value;
    notifyListeners();
    if (persist) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_showRomajiKey, value);
      } catch (_) {
        // Keep the in-memory setting when storage is unavailable.
      }
    }
  }
}
