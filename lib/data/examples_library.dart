import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/lesson.dart';
import 'default_examples.dart';

const Map<String, String> _legacyJapaneseFixes = {
  '馬に乗った　ことが　あります。': 'うまにのった　ことが　あります。',
  '土曜日に　家をそうじしたり、勉強したり　しました。':
      'どようびに　いえをそうじしたり、べんきょうしたり　しました。',
  '日本語を勉強したり、サッカーの練習をしたり　しました。':
      'にほんごをべんきょうしたり、サッカーのれんしゅうをしたり　しました。',
};
const Map<String, String> _legacyTranslations = {
  'Mam rok lat.': 'Mam 1 rok.',
  'Mam 2 lata lat.': 'Mam 2 lata.',
  'Mam 3 lata lat.': 'Mam 3 lata.',
  'Mam 4 lata lat.': 'Mam 4 lata.',
  'Mam 5 lat lat.': 'Mam 5 lat.',
  'Mam 6 lat lat.': 'Mam 6 lat.',
  'Mam 7 lat lat.': 'Mam 7 lat.',
  'Mam 8 lat lat.': 'Mam 8 lat.',
  'Mam 9 lat lat.': 'Mam 9 lat.',
  'Mam 10 lat lat.': 'Mam 10 lat.',
  'Yoshikawa-san ma założone okulary.':
      'Yoshikawa-san nie ma założonych okularów.',
  'たべる (jeść) – forma て': 'たべる (jeść)',
  'みる (oglądać) – forma て': 'みる (oglądać)',
  'つくる (robić) – forma て': 'つくる (robić)',
  'まつ (czekać) – forma て': 'まつ (czekać)',
  'つかう (używać) – forma て': 'つかう (używać)',
  'かく (pisać) – forma て': 'かく (pisać)',
  'およぐ (pływać) – forma て': 'およぐ (pływać)',
  'よぶ (wołać) – forma て': 'よぶ (wołać)',
  'のむ (pić) – forma て': 'のむ (pić)',
  'しぬ (umierać) – forma て': 'しぬ (umierać)',
  'はなす (mówić) – forma て': 'はなす (mówić)',
  'する (robić) – forma て': 'する (robić)',
  'くる (przychodzić) – forma て': 'くる (przychodzić)',
  'いく (iść) – forma て': 'いく (iść)',
};
const Map<String, String> _legacyNumberIds = {
  'num_0': 'numbers',
  'num_1': 'age',
  'num_2': 'hours',
  'num_3': 'minutes',
  'num_4': 'monthDay',
  'num_5': 'monthName',
  'num_6': 'hourCount',
  'num_7': 'weekCount',
  'num_8': 'monthCount',
  'num_9': 'yearCount',
  'num_10': 'classMachines',
  'num_11': 'classFlat',
  'num_12': 'classLong',
  'num_13': 'classPeople',
  'num_14': 'classRound',
  'num_15': 'classSquare',
  'num_16': 'dayCount',
  'num_17': 'classDrinks',
  'gen_4': 'sukiKirai',
  'gen_5': 'imasuArimasu',
  'gen_6': 'pytania',
  'gen_8': 'totemoAmari',
  'gen_9': 'cosKiedys',
  'gen_10': 'days',
  'gen_11': 'months',
  'gen_12': 'demonstratives',
};
class ExamplesLibrary extends ChangeNotifier {
  ExamplesLibrary._();

  static final ExamplesLibrary instance = ExamplesLibrary._();
  static const String _storageKey = 'examples_v1';
  static const String _initializedKey = 'examples_initialized_v1';

  final Map<String, List<LessonExample>> _byLesson = {
    for (final entry in defaultExamples.entries)
      entry.key: [...entry.value],
  };
  Future<void>? _pendingPersist;

  List<LessonExample> forLesson(String lessonId) {
    return List.unmodifiable(_byLesson[lessonId] ?? const <LessonExample>[]);
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null) {
        await prefs.setBool(_initializedKey, true);
        await _persist();
        return;
      }

      final decoded = jsonDecode(raw);
      if (decoded is! Map) {
        return;
      }

      _byLesson.clear();
      decoded.forEach((key, value) {
        if (key is! String || value is! List) {
          return;
        }
        final examples = <LessonExample>[];
        for (final entry in value) {
          if (entry is Map) {
            final japanese = entry['japanese'];
            final romaji = entry['romaji'];
            final translation = entry['translation'];
            if (japanese is String &&
                romaji is String &&
                translation is String) {
              examples.add(
                LessonExample(
                  japanese: _legacyJapaneseFixes[japanese] ?? japanese,
                  romaji: romaji,
                  translation: _legacyTranslations[translation] ?? translation,
                ),
              );
            }
          }
        }
        final mappedKey = _legacyNumberIds[key] ?? key;
        _byLesson
            .putIfAbsent(mappedKey, () => <LessonExample>[])
            .addAll(examples);
      });

      final firstRun = prefs.getBool(_initializedKey) != true;

      _applyStoredFixes();

      if (firstRun) {
        for (final entry in defaultExamples.entries) {
          _byLesson.putIfAbsent(entry.key, () => [...entry.value]);
        }
        _ensureKaraMadeExamples();
        _ensureYoriExamples();
        _ensureYoriHougaExamples();
        _ensureGrammarExamples();
        _ensureRecentExamples();
        await prefs.setBool(_initializedKey, true);
        await _persist();
      }

      if (prefs.getBool('recent_examples_v1') != true) {
        _ensureRecentExamples();
        await prefs.setBool('recent_examples_v1', true);
        await _persist();
      }

      if (prefs.getBool('particle_examples_v3') != true) {
        _ensureParticleExamples();
        await prefs.setBool('particle_examples_v3', true);
        await _persist();
      }

      notifyListeners();
    } catch (_) {
      // Keep the empty library when storage is unavailable.
    }
  }

  void resetToDefaults() {
    _byLesson
      ..clear()
      ..addAll({
        for (final entry in defaultExamples.entries)
          entry.key: [...entry.value],
      });
    notifyListeners();
    unawaited(_persist());
  }

  void _ensureYoriHougaExamples() {
    final list = _byLesson.putIfAbsent('yori', () => <LessonExample>[]);
    const additions = [
      LessonExample(
        japanese: 'あさのほうが すきです。',
        romaji: 'asanohouga sukidesu.',
        translation: 'Bardziej lubię poranki.',
      ),
      LessonExample(
        japanese: 'ひとりのほうが すきです。',
        romaji: 'hitorinohouga sukidesu.',
        translation: 'Wolę być sam.',
      ),
      LessonExample(
        japanese: 'うちにいるほうが すきです。',
        romaji: 'uchiniiruhouga sukidesu.',
        translation: 'Wolę być w domu.',
      ),
    ];

    for (final addition in additions) {
      final exists = list.any(
        (item) =>
            item.japanese == addition.japanese &&
            item.translation == addition.translation,
      );
      if (!exists) {
        list.add(addition);
      }
    }
  }
  void _ensureYoriExamples() {
    final list = _byLesson.putIfAbsent('yori', () => <LessonExample>[]);
    const additions = [
      LessonExample(
        japanese: 'コーヒーのほうが すきです。',
        romaji: 'koohiinohouga sukidesu.',
        translation: 'Bardziej lubię kawę.',
      ),
      LessonExample(
        japanese: 'ポップの ほうが すきです。',
        romaji: 'popuno houga sukidesu.',
        translation: 'Bardziej lubię pop.',
      ),
      LessonExample(
        japanese: 'コーヒーより おちゃのほうが すきです。',
        romaji: 'koohiiyorichanohouga sukidesu.',
        translation: 'Bardziej lubię herbatę niż kawę.',
      ),
      LessonExample(
        japanese: 'いぬより ねこのほうが すきです。',
        romaji: 'inuyori nekonohouga sukidesu.',
        translation: 'Bardziej lubię koty niż psy.',
      ),
      LessonExample(
        japanese: 'なつより ふゆのほうが すきです。',
        romaji: 'natsuyori fuyunohouga sukidesu.',
        translation: 'Bardziej lubię zimę niż lato.',
      ),
    ];

    for (final addition in additions) {
      final exists = list.any(
        (item) =>
            item.japanese == addition.japanese &&
            item.translation == addition.translation,
      );
      if (!exists) {
        list.add(addition);
      }
    }
  }
  void _ensureKaraMadeExamples() {
    final list = _byLesson.putIfAbsent('karaMade', () => <LessonExample>[]);
    const additions = [
      LessonExample(
        japanese: 'かいしゃの ひるやすみ は じゅうにじ から いちじ まで です。',
        romaji: 'Kaisha no hiruyasumi wa juu-ni-ji kara ichi-ji made desu.',
        translation: 'Przerwa obiadowa w pracy jest od 12 do 1.',
      ),
      LessonExample(
        japanese: 'きょうと から なら まで でんしゃで にじかん かかります。',
        romaji: 'Kyouto kara Nara made densha de ni-jikan kakarimasu.',
        translation: 'Podróż z Kioto do Nary trwa 2 godziny.',
      ),
    ];

    for (final addition in additions) {
      final exists = list.any(
        (item) =>
            item.japanese == addition.japanese &&
            item.translation == addition.translation,
      );
      if (!exists) {
        list.add(addition);
      }
    }
  }
  static const Set<String> _grammarExampleMigrationIds = <String>{
    'mashou',
    'hoshi',
    'masenka',
    'kute',
    'kata',
    'doswiadczenie',
    'forma_te',
    'teKara',
    'teIkenai',
    'naideKudasai',
    'narimasu',
    'opisywanie_stanu',
    'tatari',
  };

  static const Set<String> _recentExampleKeys = <String>{
    'adjectives',
    'demonstratives',
    'totemoAmari',
    'poniewazKara',
  };

  void _ensureRecentExamples() {
    for (final key in _recentExampleKeys) {
      final stored = _byLesson.putIfAbsent(key, () => <LessonExample>[]);
      for (final example in defaultExamples[key] ?? const <LessonExample>[]) {
        final exists = stored.any(
          (item) =>
              item.japanese == example.japanese &&
              item.translation == example.translation,
        );
        if (!exists) {
          stored.add(example);
        }
      }
    }
  }

  void _ensureParticleExamples() {
    final stored = _byLesson.putIfAbsent('particles', () => <LessonExample>[]);
    for (final example in defaultExamples['particles'] ?? const <LessonExample>[]) {
      final exists = stored.any(
        (item) =>
            item.japanese == example.japanese &&
            item.translation == example.translation,
      );
      if (!exists) {
        stored.add(example);
      }
    }
  }

  void _ensureGrammarExamples() {
    for (final id in _grammarExampleMigrationIds) {
      final stored = _byLesson.putIfAbsent(id, () => <LessonExample>[]);
      for (final example in defaultExamples[id] ?? const <LessonExample>[]) {
        final exists = stored.any(
          (item) =>
              item.japanese == example.japanese &&
              item.translation == example.translation,
        );
        if (!exists) {
          stored.add(example);
        }
      }
    }
  }

  void _applyStoredFixes() {
    final list = _byLesson['karaMade'];
    if (list == null) {
      return;
    }

    for (var index = 0; index < list.length; index++) {
      final example = list[index];
      if (example.japanese == 'しちじ から じゅうじ まで です。') {
        list[index] = const LessonExample(
          japanese: 'しちじ から じゅうじ まで',
          romaji: 'Shichi-ji kara juu-ji made',
          translation: 'Od 7 do 10.',
        );
      } else if (example.japanese == 'おおさか から しぶや まで です。') {
        list[index] = const LessonExample(
          japanese: 'おおさか から しぶや まで',
          romaji: 'Osaka kara shibuya made',
          translation: 'Z Osaki do Shibuyi.',
        );
      } else if (example.japanese ==
          'じゅう ページ から にじゅう ページ まで よんで ください。') {
        list[index] = LessonExample(
          japanese: example.japanese,
          romaji: 'Juu peeji kara nijuu peeji made yonde kudasai.',
          translation: example.translation,
        );
      }
    }
  }
  void _schedulePersist() {
    _pendingPersist = _persist();
  }

  Future<void> flush() async {
    await _pendingPersist;
  }

  bool add(String lessonId, LessonExample example) {
    final examples = _byLesson.putIfAbsent(lessonId, () => <LessonExample>[]);
    final exists = examples.any(
      (item) =>
          item.japanese == example.japanese &&
          item.romaji == example.romaji &&
          item.translation == example.translation,
    );
    if (exists) {
      return false;
    }

    examples.add(example);
    notifyListeners();
    _schedulePersist();
    return true;
  }

  void remove(String lessonId, LessonExample example) {
    final examples = _byLesson[lessonId];
    if (examples == null) {
      return;
    }

    examples.remove(example);
    notifyListeners();
    _schedulePersist();
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode({
          for (final entry in _byLesson.entries)
            entry.key: [
              for (final example in entry.value)
                {
                  'japanese': example.japanese,
                  'romaji': example.romaji,
                  'translation': example.translation,
                },
            ],
        }),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
