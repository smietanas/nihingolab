import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReviewGroup {
  const ReviewGroup({
    required this.id,
    required this.name,
    required this.pinnedIds,
  });

  final String id;
  final String name;
  final List<String> pinnedIds;
}

class ReviewGroupsLibrary extends ChangeNotifier {
  ReviewGroupsLibrary._();

  static final ReviewGroupsLibrary instance = ReviewGroupsLibrary._();
  static const String _storageKey = 'review_groups_v1';

  final List<ReviewGroup> _items = [];

  List<ReviewGroup> get items => List.unmodifiable(_items);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null) return;

      final decoded = jsonDecode(raw);
      if (decoded is! List) return;

      _items.clear();
      for (final entry in decoded) {
        if (entry is Map &&
            entry['id'] is String &&
            entry['name'] is String &&
            entry['pinnedIds'] is List) {
          _items.add(
            ReviewGroup(
              id: entry['id'],
              name: entry['name'],
              pinnedIds: List<String>.from(
                entry['pinnedIds'].where((item) => item is String),
              ),
            ),
          );
        }
      }
      notifyListeners();
    } catch (_) {}
  }

  void add(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    _items.add(
      ReviewGroup(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: trimmed,
        pinnedIds: const <String>[],
      ),
    );
    notifyListeners();
    unawaited(_persist());
  }

  void rename(String id, String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    final index = _items.indexWhere((group) => group.id == id);
    if (index < 0) return;

    final group = _items[index];
    _items[index] = ReviewGroup(
      id: group.id,
      name: trimmed,
      pinnedIds: group.pinnedIds,
    );
    notifyListeners();
    unawaited(_persist());
  }

  void remove(String id) {
    _items.removeWhere((group) => group.id == id);
    notifyListeners();
    unawaited(_persist());
  }

  void movePinned(String groupId, String pinnedId) {
    for (var index = 0; index < _items.length; index++) {
      final group = _items[index];
      final ids = group.pinnedIds.where((id) => id != pinnedId).toList();
      if (group.id == groupId) {
        ids.add(pinnedId);
      }
      _items[index] = ReviewGroup(
        id: group.id,
        name: group.name,
        pinnedIds: ids,
      );
    }
    notifyListeners();
    unawaited(_persist());
  }

  void removePinned(String pinnedId) {
    for (var index = 0; index < _items.length; index++) {
      final group = _items[index];
      _items[index] = ReviewGroup(
        id: group.id,
        name: group.name,
        pinnedIds:
            group.pinnedIds.where((id) => id != pinnedId).toList(),
      );
    }
    notifyListeners();
    unawaited(_persist());
  }

  String? groupFor(String pinnedId) {
    for (final group in _items) {
      if (group.pinnedIds.contains(pinnedId)) return group.name;
    }
    return null;
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode([
          for (final group in _items)
            {
              'id': group.id,
              'name': group.name,
              'pinnedIds': group.pinnedIds,
            },
        ]),
      );
    } catch (_) {}
  }
}
