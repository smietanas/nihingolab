import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/listening_item.dart';

class ListeningLibrary extends ChangeNotifier {
  ListeningLibrary._();

  static final ListeningLibrary instance = ListeningLibrary._();
  static const String _storageKey = 'listening_v1';

  final List<ListeningItem> _items = <ListeningItem>[];

  List<ListeningItem> get items => List.unmodifiable(_items);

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

      final loaded = <ListeningItem>[];
      for (final entry in decoded) {
        if (entry is Map) {
          final word = entry['word'];
          final meaning = entry['meaning'];
          final audioPath = entry['audioPath'];
          if (word is String && meaning is String && audioPath is String) {
            loaded.add(
              ListeningItem(
                word: word,
                meaning: meaning,
                audioPath: audioPath,
              ),
            );
          }
        }
      }

      _items
        ..clear()
        ..addAll(loaded);
      notifyListeners();
    } catch (_) {
      // Ignore load errors.
    }
  }

  void add(ListeningItem item) {
    _items.add(item);
    notifyListeners();
    unawaited(_persist());
  }

  void update(ListeningItem old, ListeningItem updated) {
    final index = _items.indexOf(old);
    if (index < 0) {
      return;
    }
    _items[index] = updated;
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> flush() async {
    await _persist();
  }

  void remove(ListeningItem item) {
    _items.remove(item);
    notifyListeners();
    unawaited(_persist());
  }

  void removeAll(Iterable<ListeningItem> items) {
    final targets = items.toSet();
    final before = _items.length;
    _items.removeWhere(targets.contains);
    if (_items.length != before) {
      notifyListeners();
      unawaited(_persist());
    }
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode([
          for (final item in _items)
            {
              'word': item.word,
              'meaning': item.meaning,
              'audioPath': item.audioPath,
            },
        ]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
