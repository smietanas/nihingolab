import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/kana_word.dart';

const List<KanaWord> defaultKanaWords = [
  KanaWord(
    hiragana: 'くるま',
    katakana: 'クルマ',
    romaji: 'kuruma',
    polish: 'samochód',
  ),
  KanaWord(hiragana: 'ねこ', katakana: 'ネコ', romaji: 'neko', polish: 'kot'),
  KanaWord(hiragana: 'ほん', katakana: 'ホン', romaji: 'hon', polish: 'książka'),
  KanaWord(hiragana: 'いぬ', katakana: 'イヌ', romaji: 'inu', polish: 'pies'),
  KanaWord(hiragana: 'さかな', katakana: 'サカナ', romaji: 'sakana', polish: 'ryba'),
  KanaWord(hiragana: 'みず', katakana: 'ミズ', romaji: 'mizu', polish: 'woda'),
];

class KanaWordLibrary extends ChangeNotifier {
  KanaWordLibrary._();

  static final KanaWordLibrary instance = KanaWordLibrary._();
  static const String _storageKey = 'kana_words_v1';

  final List<KanaWord> _items = List<KanaWord>.from(defaultKanaWords);

  List<KanaWord> get items => List.unmodifiable(_items);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null) {
        await _persist();
        return;
      }

      final decoded = jsonDecode(raw);
      if (decoded is! List) return;

      final loaded = <KanaWord>[];
      for (final entry in decoded) {
        if (entry is! Map) continue;
        final hiragana = entry['hiragana'];
        final katakana = entry['katakana'];
        final romaji = entry['romaji'];
        final polish = entry['polish'];
        if (hiragana is String &&
            katakana is String &&
            romaji is String &&
            polish is String &&
            hiragana.trim().isNotEmpty &&
            polish.trim().isNotEmpty) {
          loaded.add(
            KanaWord(
              hiragana: hiragana.trim(),
              katakana: katakana.trim(),
              romaji: romaji.trim(),
              polish: polish.trim(),
            ),
          );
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

  bool add(KanaWord word) {
    if (_items.any((item) => item.id == word.id)) {
      return false;
    }
    _items.add(word);
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  int addAll(Iterable<KanaWord> words) {
    var added = 0;
    for (final word in words) {
      if (add(word)) added++;
    }
    return added;
  }

  void remove(KanaWord word) {
    if (_items.remove(word)) {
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
              'hiragana': item.hiragana,
              'katakana': item.katakana,
              'romaji': item.romaji,
              'polish': item.polish,
            },
        ]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
