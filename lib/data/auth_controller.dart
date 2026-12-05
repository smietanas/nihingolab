import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends ChangeNotifier {
  AuthController._();

  static final AuthController instance = AuthController._();
  static const String _storageKey = 'auth_logged_in';

  bool _loggedIn = false;

  bool get isLoggedIn => _loggedIn;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _loggedIn = prefs.getBool(_storageKey) ?? false;
      notifyListeners();
    } catch (_) {
      // Stay logged out when storage is unavailable.
    }
  }

  Future<bool> login(String username, String password) async {
    if (username.trim() == 'admin' && password == 'admin') {
      _setLoggedIn(true);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _setLoggedIn(false);
  }

  void _setLoggedIn(bool value) {
    if (_loggedIn == value) {
      return;
    }
    _loggedIn = value;
    notifyListeners();
    unawaited(_persist(value));
  }

  Future<void> _persist(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_storageKey, value);
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
