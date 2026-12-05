import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/translation_pair.dart';
import 'default_pairs.dart';
import 'sentences.dart';

class SentencesLibrary extends ChangeNotifier {
  SentencesLibrary._();

  static final SentencesLibrary instance = SentencesLibrary._();
  static const String _storageKey = 'sentences_v2';
  static const String _legacyStorageKey = 'sentences_v1';
  static const String _defaultsFlag = 'default_sentences_v2';

  final List<TranslationPair> _items = <TranslationPair>[...defaultSentences];

  List<TranslationPair> get items => List.unmodifiable(_items);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final current = prefs.getString(_storageKey);
      final legacy = current == null
          ? prefs.getString(_legacyStorageKey)
          : null;
       final loaded = <TranslationPair>[];
      final raw = current ?? legacy;
      if (raw != null) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          for (final entry in decoded) {
            if (entry is Map) {
              final japanese = entry['japanese'];
              final polish = entry['polish'];
              if (japanese is String && polish is String) {
                final kanji = entry['kanji'];
                loaded.add(
                  TranslationPair(
                    japanese: japanese,
                    polish: polish,
                    kanji: kanji is String ? kanji : null,
                  ),
                );
              }
            }
          }
        }
      }

      final items = legacy == null
          ? loaded
          : loaded
              .where(
                (item) => !sentenceBank.any(
                  (defaultItem) =>
                      defaultItem.japanese == item.japanese &&
                      defaultItem.polish == item.polish,
                ),
              )
              .toList();

      if (prefs.getBool(_defaultsFlag) != true) {
        for (final item in defaultSentences) {
          final exists = items.any(
            (current) =>
                current.japanese == item.japanese &&
                current.polish == item.polish,
          );
          if (!exists) {
            items.add(item);
          }
        }
        await prefs.setBool(_defaultsFlag, true);
        _items
          ..clear()
          ..addAll(items);
        await _persist();
      } else if (raw != null) {
        _items
          ..clear()
          ..addAll(items);
      }

      notifyListeners();

      if (legacy != null) {
        await _persist();
      }
    } catch (_) {
      // Storage unavailable: keep the empty library.
    }
  }

  Future<void> flush() async {
    await _persist();
  }

  void add(TranslationPair item) {
    _items.add(item);
    notifyListeners();
    unawaited(_persist());
  }

  int addAll(List<TranslationPair> items) {
    var added = 0;
    for (final item in items) {
      final exists = _items.any(
        (existing) =>
            existing.japanese == item.japanese &&
            existing.polish == item.polish,
      );
      if (!exists) {
        _items.add(item);
        added++;
      }
    }

    if (added > 0) {
      notifyListeners();
      unawaited(_persist());
    }
    return added;
  }

  void remove(TranslationPair item) {
    _items.remove(item);
    notifyListeners();
    unawaited(_persist());
  }

  void removeAll(Iterable<TranslationPair> items) {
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
              'japanese': item.japanese,
              'polish': item.polish,
              if (item.kanji != null) 'kanji': item.kanji,
            },
        ]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
