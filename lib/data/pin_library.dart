import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PinnedLesson {
  const PinnedLesson({required this.id, required this.title});

  final String id;
  final String title;
}

class PinLibrary extends ChangeNotifier {
  PinLibrary._();

  static final PinLibrary instance = PinLibrary._();
  static const String _storageKey = 'pins_v1';

  final List<PinnedLesson> _items = [];

  List<PinnedLesson> get items => List.unmodifiable(_items);

  bool isPinned(String id) {
    return _items.any((item) => item.id == id);
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null) {
        return;
      }

      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        return;
      }

      _items.clear();
      for (final entry in decoded) {
        if (entry is Map) {
          final id = entry['id'];
          final title = entry['title'];
          if (id is String && title is String) {
            _items.add(PinnedLesson(id: id, title: title));
          }
        }
      }
      notifyListeners();
    } catch (_) {
      // Ignore load errors.
    }
  }

  void toggle(PinnedLesson lesson) {
    final index = _items.indexWhere((item) => item.id == lesson.id);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.add(lesson);
    }
    notifyListeners();
    unawaited(_persist());
  }

  void remove(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode([
          for (final item in _items)
            {'id': item.id, 'title': item.title},
        ]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
