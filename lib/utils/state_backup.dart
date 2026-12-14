import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/examples_library.dart';
import '../data/flashcard_library.dart';
import '../data/grammar_guess_library.dart';
import '../data/kanji_library.dart';
import '../data/listening_library.dart';
import '../data/pin_library.dart';
import '../data/questions_library.dart';
import '../data/review_groups_library.dart';
import '../data/sentences_library.dart';
import '../data/verb_forms_library.dart';

const List<String> _stringKeys = <String>[
  'examples_v1',
  'questions_v1',
  'sentences_v2',
  'sentences_v1',
  'grammar_guess_v1',
  'listening_v1',
  'kana_words_hiragana_v1',
  'kana_words_katakana_v1',
  'flashcards_v1',
  'flashcard_decks_v1',
  'verb_forms_v1',
  'pins_v1',
  'review_groups_v1',
  'kanji_entries_v1',
  'kanji_lists_v1',
];

const List<String> _boolKeys = <String>[
  'examples_initialized_v1',
  'grammar_guess_initialized_v1',
  'default_questions_v1',
  'default_sentences_v2',
  'default_verb_forms_v1',
  'default_flashcard_decks_v1',
];

const String _snapshotIndexKey = 'state_snapshot_index';

String _snapshotKey(String id) => 'state_snapshot_$id';

class StateSnapshot {
  const StateSnapshot({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  final String id;
  final String name;
  final DateTime createdAt;
}

Future<File> exportState({Directory? directory}) async {
  final prefs = await SharedPreferences.getInstance();
  final values = _collectValues(prefs);
  final now = DateTime.now();
  final stamp =
      '${now.year}${_two(now.month)}${_two(now.day)}-'
      '${_two(now.hour)}${_two(now.minute)}';
  Directory targetDirectory;
  if (directory != null) {
    targetDirectory = directory;
  } else {
    try {
      targetDirectory = await getApplicationDocumentsDirectory();
    } catch (_) {
      targetDirectory = Directory.systemTemp;
    }
  }
  final file = File('${targetDirectory.path}/nihingolab-backup-$stamp.json');
  await file.writeAsString(
    jsonEncode(<String, dynamic>{
      'format': 'nihingolab-state',
      'version': 1,
      'exportedAt': now.toIso8601String(),
      'values': values,
    }),
  );
  return file;
}

Future<void> importState(File file) async =>
    importStateText(await file.readAsString());

Future<void> importStateText(String source) async {
  final decoded = jsonDecode(source);
  if (decoded is! Map || decoded['values'] is! Map) {
    throw const FormatException('To nie jest plik kopii zapasowej NihingoLab.');
  }
  await _applyValues(decoded['values'] as Map);
}

Future<List<StateSnapshot>> listSnapshots() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_snapshotIndexKey);
  if (raw == null) {
    return const <StateSnapshot>[];
  }
  final decoded = jsonDecode(raw);
  if (decoded is! List) {
    return const <StateSnapshot>[];
  }
  final items = <StateSnapshot>[];
  for (final entry in decoded) {
    if (entry is! Map) {
      continue;
    }
    final id = entry['id'];
    final name = entry['name'];
    final createdAt = entry['createdAt'];
    if (id is! String || name is! String || createdAt is! String) {
      continue;
    }
    items.add(
      StateSnapshot(
        id: id,
        name: name,
        createdAt:
            DateTime.tryParse(createdAt) ??
            DateTime.fromMillisecondsSinceEpoch(0),
      ),
    );
  }
  return items;
}

Future<StateSnapshot> saveSnapshot(String name) async {
  final prefs = await SharedPreferences.getInstance();
  final now = DateTime.now();
  final snapshot = StateSnapshot(
    id: now.microsecondsSinceEpoch.toString(),
    name: name.trim().isEmpty
        ? 'Stan ${now.year}-${_two(now.month)}-${_two(now.day)} ${_two(now.hour)}:${_two(now.minute)}'
        : name.trim(),
    createdAt: now,
  );

  await prefs.setString(
    _snapshotKey(snapshot.id),
    jsonEncode(<String, dynamic>{
      'name': snapshot.name,
      'createdAt': now.toIso8601String(),
      'values': _collectValues(prefs),
    }),
  );

  final items = List<StateSnapshot>.from(await listSnapshots());
  items.add(snapshot);
  await _saveSnapshotIndex(prefs, items);
  return snapshot;
}

Future<void> restoreSnapshot(String id) async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_snapshotKey(id));
  if (raw == null) {
    throw const FormatException('Nie znaleziono zapisanego stanu.');
  }
  final decoded = jsonDecode(raw);
  final values = decoded is Map ? decoded['values'] : null;
  if (values is! Map) {
    throw const FormatException('Zapisany stan jest uszkodzony.');
  }
  await _applyValues(values);
}

Future<void> deleteSnapshot(String id) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(_snapshotKey(id));
  final items = List<StateSnapshot>.from(await listSnapshots());
  items.removeWhere((item) => item.id == id);
  await _saveSnapshotIndex(prefs, items);
}

Future<void> _saveSnapshotIndex(
  SharedPreferences prefs,
  List<StateSnapshot> items,
) async {
  await prefs.setString(
    _snapshotIndexKey,
    jsonEncode([
      for (final item in items)
        {
          'id': item.id,
          'name': item.name,
          'createdAt': item.createdAt.toIso8601String(),
        },
    ]),
  );
}

Map<String, dynamic> _collectValues(SharedPreferences prefs) {
  final values = <String, dynamic>{};
  for (final key in _stringKeys) {
    final value = prefs.getString(key);
    if (value != null) {
      values[key] = value;
    }
  }
  for (final key in _boolKeys) {
    final value = prefs.getBool(key);
    if (value != null) {
      values[key] = value;
    }
  }
  return values;
}

Future<void> _applyValues(Map values) async {
  final prefs = await SharedPreferences.getInstance();
  for (final key in [..._stringKeys, ..._boolKeys]) {
    await prefs.remove(key);
  }
  for (final entry in values.entries) {
    if (entry.key is! String) {
      continue;
    }
    final key = entry.key as String;
    if (_boolKeys.contains(key) && entry.value is bool) {
      await prefs.setBool(key, entry.value as bool);
    } else if (_stringKeys.contains(key) && entry.value is String) {
      await prefs.setString(key, entry.value as String);
    }
  }
  await reloadAfterImport();
}

Future<void> reloadAfterImport() async {
  await SentencesLibrary.instance.load();
  await QuestionsLibrary.instance.load();
  await ListeningLibrary.instance.load();
  await ExamplesLibrary.instance.load();
  await GrammarGuessLibrary.instance.load();
  await PinLibrary.instance.load();
  await ReviewGroupsLibrary.instance.load();
  await FlashcardLibrary.instance.load();
  await VerbFormsLibrary.instance.load();
  await KanjiLibrary.instance.load();
}

String _two(int value) => value.toString().padLeft(2, '0');
