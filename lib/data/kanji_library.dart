import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/kanji_entry.dart';

class KanjiLibrary extends ChangeNotifier {
  KanjiLibrary._();

  static final KanjiLibrary instance = KanjiLibrary._();
  static const String _entriesKey = 'kanji_entries_v1';
  static const String _listsKey = 'kanji_lists_v1';

  final List<KanjiList> _lists = <KanjiList>[];
  final List<KanjiEntry> _entries = <KanjiEntry>[];

  List<KanjiList> get lists => List.unmodifiable(_lists);
  List<KanjiEntry> get entries => List.unmodifiable(_entries);

  bool hasList(String listId) => _lists.any((list) => list.id == listId);

  List<KanjiEntry> entriesIn(String listId) =>
      List.unmodifiable(_entries.where((entry) => entry.listId == listId));

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final rawLists = prefs.getString(_listsKey);
      if (rawLists != null) {
        final decoded = jsonDecode(rawLists);
        if (decoded is List) {
          _lists.clear();
          for (final entry in decoded) {
            if (entry is Map<String, dynamic>) {
              final list = KanjiList.fromJson(entry);
              if (!_lists.any((item) => item.id == list.id)) {
                _lists.add(list);
              }
            }
          }
        }
      }

      final rawEntries = prefs.getString(_entriesKey);
      if (rawEntries == null) {
        return;
      }

      final decoded = jsonDecode(rawEntries);
      if (decoded is! List) {
        return;
      }

      _entries.clear();
      for (final entry in decoded) {
        if (entry is Map<String, dynamic>) {
          var kanji = KanjiEntry.fromJson(entry);
          if (!hasList(kanji.listId) && _lists.isNotEmpty) {
            kanji = kanji.copyWith(listId: _lists.first.id);
          }
          _entries.add(kanji);
        }
      }
      notifyListeners();
    } catch (_) {
      // Keep the empty library when storage is unavailable.
    }
  }

  KanjiList? createList(String name) {
    final normalized = name.trim();
    if (normalized.isEmpty ||
        _lists.any(
          (list) => list.name.toLowerCase() == normalized.toLowerCase(),
        )) {
      return null;
    }

    final now = DateTime.now();
    final list = KanjiList(
      id: 'kanji_list_${now.microsecondsSinceEpoch}',
      name: normalized,
      createdAt: now,
    );
    _lists.add(list);
    notifyListeners();
    unawaited(_persist());
    return list;
  }

  bool renameList(String listId, String name) {
    final normalized = name.trim();
    if (normalized.isEmpty) {
      return false;
    }
    final index = _lists.indexWhere((list) => list.id == listId);
    if (index < 0) {
      return false;
    }
    if (_lists.any(
      (list) =>
          list.id != listId &&
          list.name.toLowerCase() == normalized.toLowerCase(),
    )) {
      return false;
    }
    final list = _lists[index];
    _lists[index] = KanjiList(
      id: list.id,
      name: normalized,
      createdAt: list.createdAt,
    );
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  bool removeList(String listId) {
    final before = _lists.length;
    _lists.removeWhere((list) => list.id == listId);
    if (_lists.length == before) {
      return false;
    }
    _entries.removeWhere((entry) => entry.listId == listId);
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  bool add(KanjiInput input) => addMany([input]) == 1;

  int addMany(Iterable<KanjiInput> inputs) {
    var added = 0;
    for (final input in inputs) {
      final character = input.character.trim();
      final listId = input.listId;
      if (character.isEmpty || listId == null || !hasList(listId)) {
        continue;
      }
      final exists = _entries.any(
        (entry) => entry.listId == listId && entry.character == character,
      );
      if (exists) {
        continue;
      }
      _entries.add(
        KanjiEntry(
          id: 'kanji_${DateTime.now().microsecondsSinceEpoch}_$_entriesLength',
          character: character,
          meaning: input.meaning.trim(),
          onyomi: input.onyomi,
          kunyomi: input.kunyomi,
          strokes: input.strokes,
          examples: input.examples,
          listId: listId,
        ),
      );
      added++;
    }

    if (added > 0) {
      notifyListeners();
      unawaited(_persist());
    }
    return added;
  }

  int get _entriesLength => _entries.length;

  void remove(KanjiEntry entry) {
    _entries.removeWhere((item) => item.id == entry.id);
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _entriesKey,
        jsonEncode([for (final entry in _entries) entry.toJson()]),
      );
      await prefs.setString(
        _listsKey,
        jsonEncode([for (final list in _lists) list.toJson()]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
