import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/flashcard.dart';
import 'default_flashcard_decks.dart';
import 'sm2.dart';

class FlashcardLibrary extends ChangeNotifier {
  FlashcardLibrary._() {
    _decks.add(
      FlashcardDeck(
        id: defaultDeckId,
        name: 'Domyślna',
        createdAt: DateTime.now(),
      ),
    );
  }

  static final FlashcardLibrary instance = FlashcardLibrary._();
  static const String _storageKey = 'flashcards_v1';
  static const String _deckStorageKey = 'flashcard_decks_v1';
  static const String _defaultDecksFlag = 'default_flashcard_decks_v1';

  final List<Flashcard> _cards = <Flashcard>[];
  final List<FlashcardDeck> _decks = <FlashcardDeck>[];

  List<Flashcard> get cards => List.unmodifiable(_cards);
  List<FlashcardDeck> get decks => List.unmodifiable(_decks);

  List<Flashcard> cardsForDeck(String deckId) =>
      List.unmodifiable(_cards.where((card) => card.deckId == deckId));

  int cardCountForDeck(String deckId) =>
      _cards.where((card) => card.deckId == deckId).length;

  bool hasDeck(String deckId) => _decks.any((deck) => deck.id == deckId);

  List<Flashcard> dueCards(DateTime now, {String? deckId}) {
    final source = deckId == null
        ? _cards
        : _cards.where((card) => card.deckId == deckId);
    final due = source
        .where((card) => !card.nextReview.isAfter(now))
        .toList()
      ..sort((a, b) => a.nextReview.compareTo(b.nextReview));
    return due;
  }

  List<Flashcard> sessionCards(DateTime now, {String? deckId}) {
    final source = deckId == null
        ? _cards
        : _cards.where((card) => card.deckId == deckId).toList();
    if (source.isEmpty) {
      return const <Flashcard>[];
    }

    final limit = (source.length / 3).round().clamp(1, source.length);

    final unseen = source
        .where(
          (card) => card.repetitions == 0 && !card.nextReview.isAfter(now),
        )
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final due = source
        .where(
          (card) =>
              card.repetitions > 0 && !card.nextReview.isAfter(now),
        )
        .toList()
      ..sort((a, b) {
        final byInterval = a.intervalDays.compareTo(b.intervalDays);
        if (byInterval != 0) {
          return byInterval;
        }
        final byEase = a.easeFactor.compareTo(b.easeFactor);
        return byEase != 0 ? byEase : a.nextReview.compareTo(b.nextReview);
      });

    final upcoming = source
        .where(
          (card) => card.repetitions > 0 && card.nextReview.isAfter(now),
        )
        .toList()
      ..sort((a, b) {
        final byInterval = a.intervalDays.compareTo(b.intervalDays);
        return byInterval != 0
            ? byInterval
            : a.nextReview.compareTo(b.nextReview);
      });

    final picked = <Flashcard>[];
    final ids = <String>{};
    for (final card in [...unseen, ...due, ...upcoming]) {
      if (picked.length >= limit) {
        break;
      }
      if (ids.add(card.id)) {
        picked.add(card);
      }
    }
    return picked;
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final rawDecks = prefs.getString(_deckStorageKey);
      if (rawDecks != null) {
        final decodedDecks = jsonDecode(rawDecks);
        if (decodedDecks is List) {
          final loaded = <FlashcardDeck>[];
          for (final entry in decodedDecks) {
            if (entry is Map<String, dynamic>) {
              final deck = FlashcardDeck.fromJson(entry);
              if (deck.id != defaultDeckId &&
                  !loaded.any((item) => item.id == deck.id)) {
                loaded.add(deck);
              }
            }
          }
          final defaultDeck = _decks.firstWhere(
            (deck) => deck.id == defaultDeckId,
          );
          _decks
            ..clear()
            ..add(defaultDeck)
            ..addAll(loaded);
        }
      }

      final raw = prefs.getString(_storageKey);
      if (raw != null) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          _cards.clear();
          for (final entry in decoded) {
            if (entry is Map<String, dynamic>) {
              var card = Flashcard.fromJson(entry);
              if (!hasDeck(card.deckId)) {
                card = card.copyWith(deckId: defaultDeckId);
              }
              _cards.add(card);
            }
          }
        }
      }

      if (prefs.getBool(_defaultDecksFlag) != true) {
        final now = DateTime.now();
        for (final deck in defaultFlashcardDecks) {
          if (!hasDeck(deck.id)) {
            _decks.add(
              FlashcardDeck(
                id: deck.id,
                name: deck.name,
                createdAt: now,
              ),
            );
          }
          final items = deck.items();
          var index = 0;
          for (final item in items) {
            final word = item.word.trim();
            final translation = item.translation.trim();
            if (word.isEmpty || translation.isEmpty) {
              continue;
            }
            final exists = _cards.any(
              (card) =>
                  card.deckId == deck.id &&
                  card.word == word &&
                  card.translation == translation,
            );
            if (exists) {
              continue;
            }
            _cards.add(
              Flashcard(
                id: 'seed_${deck.id}_${index++}',
                word: word,
                translation: translation,
                createdAt: now,
                nextReview: now,
                deckId: deck.id,
              ),
            );
          }
        }
        await prefs.setBool(_defaultDecksFlag, true);
        await _persist();
      }

      notifyListeners();
    } catch (_) {
      // Keep the empty library when storage is unavailable.
    }
  }

  Future<void> flush() async {
    await _persist();
  }

  bool add(String word, String translation, {DateTime? now, String? deckId}) {
    final normalizedWord = word.trim();
    final normalizedTranslation = translation.trim();
    final targetDeck = deckId ?? defaultDeckId;
    if (normalizedWord.isEmpty ||
        normalizedTranslation.isEmpty ||
        !hasDeck(targetDeck)) {
      return false;
    }

    final exists = _cards.any(
      (card) =>
          card.deckId == targetDeck &&
          card.word == normalizedWord &&
          card.translation == normalizedTranslation,
    );
    if (exists) {
      return false;
    }

    final date = now ?? DateTime.now();
    _cards.add(
      Flashcard(
        id: '${date.microsecondsSinceEpoch}_${_cards.length}',
        word: normalizedWord,
        translation: normalizedTranslation,
        createdAt: date,
        nextReview: date,
        deckId: targetDeck,
      ),
    );
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  int addMany(
    Iterable<FlashcardInput> items, {
    required String deckId,
    DateTime? now,
  }) {
    if (!hasDeck(deckId)) {
      return 0;
    }

    final date = now ?? DateTime.now();
    var added = 0;
    for (final item in items) {
      final word = item.word.trim();
      final translation = item.translation.trim();
      if (word.isEmpty || translation.isEmpty) {
        continue;
      }
      final exists = _cards.any(
        (card) =>
            card.deckId == deckId &&
            card.word == word &&
            card.translation == translation,
      );
      if (exists) {
        continue;
      }
      _cards.add(
        Flashcard(
          id: '${date.microsecondsSinceEpoch}_${_cards.length}',
          word: word,
          translation: translation,
          createdAt: date,
          nextReview: date,
          deckId: deckId,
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

  bool update(
    Flashcard card, {
    String? word,
    String? translation,
    String? deckId,
  }) {
    final index = _cards.indexWhere((item) => item.id == card.id);
    if (index < 0) {
      return false;
    }

    final newWord = (word ?? card.word).trim();
    final newTranslation = (translation ?? card.translation).trim();
    final newDeckId = deckId ?? card.deckId;
    if (newWord.isEmpty ||
        newTranslation.isEmpty ||
        !hasDeck(newDeckId)) {
      return false;
    }

    final duplicate = _cards.any(
      (item) =>
          item.id != card.id &&
          item.deckId == newDeckId &&
          item.word == newWord &&
          item.translation == newTranslation,
    );
    if (duplicate) {
      return false;
    }

    _cards[index] = card.copyWith(
      word: newWord,
      translation: newTranslation,
      deckId: newDeckId,
    );
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  FlashcardDeck? createDeck(String name) {
    final normalized = name.trim();
    if (normalized.isEmpty ||
        _decks.any(
          (deck) => deck.name.toLowerCase() == normalized.toLowerCase(),
        )) {
      return null;
    }

    final now = DateTime.now();
    final deck = FlashcardDeck(
      id: 'deck_${now.microsecondsSinceEpoch}',
      name: normalized,
      createdAt: now,
    );
    _decks.add(deck);
    notifyListeners();
    unawaited(_persist());
    return deck;
  }

  bool renameDeck(String deckId, String name) {
    final normalized = name.trim();
    if (normalized.isEmpty) {
      return false;
    }
    final index = _decks.indexWhere((deck) => deck.id == deckId);
    if (index < 0) {
      return false;
    }
    if (_decks.any(
      (deck) =>
          deck.id != deckId &&
          deck.name.toLowerCase() == normalized.toLowerCase(),
    )) {
      return false;
    }
    final deck = _decks[index];
    _decks[index] = FlashcardDeck(
      id: deck.id,
      name: normalized,
      createdAt: deck.createdAt,
    );
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  bool removeDeck(String deckId) {
    if (deckId == defaultDeckId) {
      return false;
    }
    final before = _decks.length;
    _decks.removeWhere((deck) => deck.id == deckId);
    if (_decks.length == before) {
      return false;
    }
    _cards.removeWhere((card) => card.deckId == deckId);
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  void remove(Flashcard card) {
    _cards.removeWhere((item) => item.id == card.id);
    notifyListeners();
    unawaited(_persist());
  }

  void review(Flashcard card, int quality, {DateTime? now}) {
    final index = _cards.indexWhere((item) => item.id == card.id);
    if (index < 0) {
      return;
    }

    _cards[index] = applySm2(card, quality, now ?? DateTime.now());
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode([for (final card in _cards) card.toJson()]),
      );
      await prefs.setString(
        _deckStorageKey,
        jsonEncode([for (final deck in _decks) deck.toJson()]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
