const String defaultKanjiListId = 'default';

class KanjiExample {
  const KanjiExample({
    required this.word,
    this.reading = '',
    this.meaning = '',
  });

  final String word;
  final String reading;
  final String meaning;

  Map<String, dynamic> toJson() => {
    'word': word,
    'reading': reading,
    'meaning': meaning,
  };

  factory KanjiExample.fromJson(Map<String, dynamic> json) {
    return KanjiExample(
      word: json['word'] as String? ?? '',
      reading: json['reading'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
    );
  }
}

typedef KanjiInput = ({
  String character,
  String meaning,
  List<String> onyomi,
  List<String> kunyomi,
  int strokes,
  List<KanjiExample> examples,
  String? listId,
});

class KanjiList {
  const KanjiList({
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

  factory KanjiList.fromJson(Map<String, dynamic> json) {
    return KanjiList(
      id: json['id'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}

class KanjiEntry {
  const KanjiEntry({
    required this.id,
    required this.character,
    required this.meaning,
    this.onyomi = const <String>[],
    this.kunyomi = const <String>[],
    this.strokes = 0,
    this.examples = const <KanjiExample>[],
    this.listId = defaultKanjiListId,
  });

  final String id;
  final String character;
  final String meaning;
  final List<String> onyomi;
  final List<String> kunyomi;
  final int strokes;
  final List<KanjiExample> examples;
  final String listId;

  List<String> get readings => [...onyomi, ...kunyomi];

  KanjiEntry copyWith({
    String? character,
    String? meaning,
    List<String>? onyomi,
    List<String>? kunyomi,
    int? strokes,
    List<KanjiExample>? examples,
    String? listId,
  }) {
    return KanjiEntry(
      id: id,
      character: character ?? this.character,
      meaning: meaning ?? this.meaning,
      onyomi: onyomi ?? this.onyomi,
      kunyomi: kunyomi ?? this.kunyomi,
      strokes: strokes ?? this.strokes,
      examples: examples ?? this.examples,
      listId: listId ?? this.listId,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'character': character,
    'meaning': meaning,
    'onyomi': onyomi,
    'kunyomi': kunyomi,
    'strokes': strokes,
    'examples': [for (final example in examples) example.toJson()],
    'listId': listId,
  };

  factory KanjiEntry.fromJson(Map<String, dynamic> json) {
    List<String> readStrings(String key) {
      final raw = json[key];
      if (raw is List) {
        return raw.map((item) => item.toString()).toList();
      }
      if (raw is String && raw.isNotEmpty) {
        return raw
            .split(RegExp(r'[,、;\s]+'))
            .where((item) => item.isNotEmpty)
            .toList();
      }
      return <String>[];
    }

    final rawExamples = json['examples'];
    final examples = <KanjiExample>[];
    if (rawExamples is List) {
      for (final entry in rawExamples) {
        if (entry is Map<String, dynamic>) {
          examples.add(KanjiExample.fromJson(entry));
        } else if (entry is String && entry.isNotEmpty) {
          examples.add(KanjiExample(word: entry));
        }
      }
    }

    return KanjiEntry(
      id: json['id'] as String,
      character: json['character'] as String,
      meaning: json['meaning'] as String? ?? '',
      onyomi: readStrings('onyomi'),
      kunyomi: readStrings('kunyomi'),
      strokes: json['strokes'] as int? ?? 0,
      examples: examples,
      listId: json['listId'] as String? ?? defaultKanjiListId,
    );
  }
}
