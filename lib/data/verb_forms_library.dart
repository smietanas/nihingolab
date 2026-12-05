import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/verb_form_entry.dart';
import 'default_verb_forms.dart';

class VerbFormsLibrary extends ChangeNotifier {
  VerbFormsLibrary._();

  static final VerbFormsLibrary instance = VerbFormsLibrary._();
  static const String _storageKey = 'verb_forms_v1';
  static const String _defaultsFlag = 'default_verb_forms_v1';

  final List<VerbFormEntry> _items = <VerbFormEntry>[...defaultVerbForms];

  List<VerbFormEntry> get items => List.unmodifiable(_items);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      final loaded = <VerbFormEntry>[];
      if (raw != null) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          for (final entry in decoded) {
            if (entry is Map<String, dynamic>) {
              loaded.add(VerbFormEntry.fromJson(entry));
            }
          }
        }
      }

      if (prefs.getBool(_defaultsFlag) != true) {
        for (final item in defaultVerbForms) {
          final exists = loaded.any(
            (current) =>
                current.polish.toLowerCase() == item.polish.toLowerCase() &&
                current.plain == item.plain,
          );
          if (!exists) {
            loaded.add(item);
          }
        }
        await prefs.setBool(_defaultsFlag, true);
        _items
          ..clear()
          ..addAll(loaded);
        await _persist();
      } else if (raw != null) {
        _items
          ..clear()
          ..addAll(loaded);
      }

      notifyListeners();
    } catch (_) {
      // Keep the empty library when storage is unavailable.
    }
  }

  Future<void> flush() async {
    await _persist();
  }

  bool add({
    required String polish,
    required String plain,
    VerbGroup? group,
    String masu = '',
    String te = '',
    String nai = '',
    String mashita = '',
    String masen = '',
    String masendeshita = '',
    String tai = '',
  }) {
    final normalizedPolish = polish.trim();
    final normalizedPlain = plain.trim();
    if (normalizedPolish.isEmpty || normalizedPlain.isEmpty) {
      return false;
    }

    final exists = _items.any(
      (item) =>
          item.polish.toLowerCase() == normalizedPolish.toLowerCase() &&
          item.plain == normalizedPlain,
    );
    if (exists) {
      return false;
    }

    _items.add(
      VerbFormEntry(
        id: '${DateTime.now().microsecondsSinceEpoch}_${_items.length}',
        polish: normalizedPolish,
        plain: normalizedPlain,
        group: group,
        masu: masu.trim(),
        te: te.trim(),
        nai: nai.trim(),
        mashita: mashita.trim(),
        masen: masen.trim(),
        masendeshita: masendeshita.trim(),
        tai: tai.trim(),
      ),
    );
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  int addMany(Iterable<VerbFormInput> items) {
    var added = 0;
    for (final item in items) {
      final polish = item.polish.trim();
      final plain = item.plain.trim();
      if (polish.isEmpty || plain.isEmpty) {
        continue;
      }
      final exists = _items.any(
        (existing) =>
            existing.polish.toLowerCase() == polish.toLowerCase() &&
            existing.plain == plain,
      );
      if (exists) {
        continue;
      }
      _items.add(
        VerbFormEntry(
          id: '${DateTime.now().microsecondsSinceEpoch}_${_items.length}',
          polish: polish,
          plain: plain,
          group: item.group,
          masu: item.masu.trim(),
          te: item.te.trim(),
          nai: item.nai.trim(),
          mashita: item.mashita.trim(),
          masen: item.masen.trim(),
          masendeshita: item.masendeshita.trim(),
          tai: item.tai.trim(),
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

  void remove(VerbFormEntry entry) {
    _items.removeWhere((item) => item.id == entry.id);
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode([for (final entry in _items) entry.toJson()]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
