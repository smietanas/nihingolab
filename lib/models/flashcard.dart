const String defaultDeckId = 'default';

typedef FlashcardInput = ({String word, String translation});

class FlashcardDeck {
  const FlashcardDeck({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  final String id;
  final String name;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'createdAt': createdAt.toIso8601String(),
  };

  factory FlashcardDeck.fromJson(Map<String, dynamic> json) {
    return FlashcardDeck(
      id: json['id'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}

class Flashcard {
  const Flashcard({
    required this.id,
    required this.word,
    required this.translation,
    required this.createdAt,
    required this.nextReview,
    this.repetitions = 0,
    this.intervalDays = 0,
    this.easeFactor = 2.5,
    this.deckId = defaultDeckId,
  });

  final String id;
  final String word;
  final String translation;
  final DateTime createdAt;
  final DateTime nextReview;
  final int repetitions;
  final int intervalDays;
  final double easeFactor;
  final String deckId;

  Flashcard copyWith({
    String? word,
    String? translation,
    int? repetitions,
    int? intervalDays,
    double? easeFactor,
    DateTime? nextReview,
    String? deckId,
  }) {
    return Flashcard(
      id: id,
      word: word ?? this.word,
      translation: translation ?? this.translation,
      createdAt: createdAt,
      nextReview: nextReview ?? this.nextReview,
      repetitions: repetitions ?? this.repetitions,
      intervalDays: intervalDays ?? this.intervalDays,
      easeFactor: easeFactor ?? this.easeFactor,
      deckId: deckId ?? this.deckId,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'word': word,
    'translation': translation,
    'createdAt': createdAt.toIso8601String(),
    'nextReview': nextReview.toIso8601String(),
    'repetitions': repetitions,
    'intervalDays': intervalDays,
    'easeFactor': easeFactor,
    'deckId': deckId,
  };

  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      id: json['id'] as String,
      word: json['word'] as String,
      translation: json['translation'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      nextReview: DateTime.parse(json['nextReview'] as String),
      repetitions: json['repetitions'] as int? ?? 0,
      intervalDays: json['intervalDays'] as int? ?? 0,
      easeFactor: (json['easeFactor'] as num?)?.toDouble() ?? 2.5,
      deckId: json['deckId'] as String? ?? defaultDeckId,
    );
  }
}
