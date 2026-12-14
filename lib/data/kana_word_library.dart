import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/kana_word.dart';

const List<KanaWord> defaultHiraganaWords = [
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

const List<KanaWord> defaultKatakanaWords = [
  KanaWord(
    hiragana: 'コーヒー',
    katakana: 'コーヒー',
    romaji: 'koohii',
    polish: 'kawa',
  ),
  KanaWord(
    hiragana: 'テレビ',
    katakana: 'テレビ',
    romaji: 'terebi',
    polish: 'telewizor',
  ),
  KanaWord(
    hiragana: 'ガッコウ',
    katakana: 'ガッコウ',
    romaji: 'gakkou',
    polish: 'szkoła',
  ),
];

class KanaWordLibrary extends ChangeNotifier {
  KanaWordLibrary._();

  static final KanaWordLibrary instance = KanaWordLibrary._();
  static const String _hiraganaKey = 'kana_words_hiragana_v1';
  static const String _katakanaKey = 'kana_words_katakana_v1';

  final Map<KanaScript, List<KanaWord>> _items = {
    KanaScript.hiragana: List<KanaWord>.from(defaultHiraganaWords),
    KanaScript.katakana: List<KanaWord>.from(defaultKatakanaWords),
  };

  List<KanaWord> itemsFor(KanaScript script) =>
      List<KanaWord>.unmodifiable(_items[script]!);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      for (final script in KanaScript.values) {
        final raw = prefs.getString(_keyFor(script));
        if (raw == null) {
          await _persist(script);
          continue;
        }

        final decoded = jsonDecode(raw);
        if (decoded is! List) continue;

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

        _items[script]!
          ..clear()
          ..addAll(loaded);
      }
      notifyListeners();
    } catch (_) {
      // Ignore load errors.
    }
  }

  bool add(KanaWord word, KanaScript script) {
    final list = _items[script]!;
    if (list.any((item) => item.id == word.id)) {
      return false;
    }
    list.add(word);
    notifyListeners();
    unawaited(_persist(script));
    return true;
  }

  int addAll(Iterable<KanaWord> words, KanaScript script) {
    var added = 0;
    for (final word in words) {
      if (add(word, script)) added++;
    }
    return added;
  }

  void remove(KanaWord word, KanaScript script) {
    if (_items[script]!.remove(word)) {
      notifyListeners();
      unawaited(_persist(script));
    }
  }

  String _keyFor(KanaScript script) =>
      script == KanaScript.hiragana ? _hiraganaKey : _katakanaKey;

  Future<void> _persist(KanaScript script) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _keyFor(script),
        jsonEncode([
          for (final item in _items[script]!)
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
