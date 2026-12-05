import 'dart:convert';

import '../models/kanji_entry.dart';

List<KanjiInput> parseKanjiFile(String source, {String? listId}) {
  final text = source
      .replaceAll('\ufeff', '')
      .replaceAll('\r\n', '\n')
      .replaceAll('\r', '\n')
      .trim();
  if (text.isEmpty) {
    throw const FormatException('Plik lub wklejony tekst jest pusty.');
  }

  final items = text.startsWith('[') || text.startsWith('{')
      ? _parseJson(text, listId)
      : _parseTable(text, listId);

  if (items.isEmpty) {
    throw const FormatException(
      'Nie znaleziono kanji. Oczekiwany format: znak, znaczenie, '
      'onyomi, kunyomi, liczba kresek, przykłady.',
    );
  }
  return items;
}

List<KanjiInput> _parseTable(String text, String? listId) {
  final items = <KanjiInput>[];
  for (final line in text.split('\n')) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || _isHeader(trimmed)) {
      continue;
    }
    final separator = trimmed.contains('、')
        ? '、'
        : trimmed.contains('\t')
        ? '\t'
        : trimmed.contains(';')
        ? ';'
        : ',';
    final fields = trimmed.split(separator).map(_clean).toList();
    if (fields.isEmpty || fields.first.isEmpty) {
      continue;
    }
    items.add(_entry(fields, listId));
  }
  return items;
}

List<KanjiInput> _parseJson(String text, String? listId) {
  dynamic decoded;
  try {
    decoded = jsonDecode(text);
  } on FormatException {
    final fixed = text
        .replaceAllMapped(
          RegExp(r'([{,]\s*)([A-Za-z_][A-Za-z0-9_]*)\s*:'),
          (match) => '${match[1]}"${match[2]}":',
        )
        .replaceAll(RegExp(r',\s*([}\]])'), r'$1');
    decoded = jsonDecode(fixed);
  }

  final entries = decoded is List
      ? decoded
      : decoded is Map
      ? (decoded['items'] is List ? decoded['items'] as List : [decoded])
      : <dynamic>[];

  final items = <KanjiInput>[];
  for (final entry in entries) {
    if (entry is! Map) {
      continue;
    }
    final examples = _jsonExamples(entry['examples']);
    final fields = <String>[
      _stringValue(entry['character'] ?? entry['kanji']),
      _stringValue(entry['meaning'] ?? entry['polish']),
      _stringValue(entry['onyomi']),
      _stringValue(entry['kunyomi']),
      _stringValue(entry['strokes'] ?? 0),
      examples.isEmpty ? '' : examples.map((item) => item.word).join(','),
    ].map(_clean).toList();
    if (fields.first.isNotEmpty) {
      items.add(
        _entry(fields, listId, parsedExamples: examples.isEmpty ? null : examples),
      );
    }
  }
  return items;
}

KanjiInput _entry(
  List<String> fields,
  String? listId, {
  List<KanjiExample>? parsedExamples,
}) {
  String value(int index) => fields.length > index ? fields[index] : '';
  return (
    character: value(0),
    meaning: value(1),
    onyomi: _split(value(2)),
    kunyomi: _split(value(3)),
    strokes: int.tryParse(value(4)) ?? 0,
    examples: parsedExamples ??
        _split(value(5)).map((word) => KanjiExample(word: word)).toList(),
    listId: listId,
  );
}

List<KanjiExample> _jsonExamples(dynamic raw) {
  final examples = <KanjiExample>[];
  if (raw is List) {
    for (final entry in raw) {
      if (entry is Map) {
        examples.add(
          KanjiExample(
            word: (entry['word'] ?? entry['kanji'] ?? '').toString(),
            reading: (entry['reading'] ?? '').toString(),
            meaning: (entry['meaning'] ?? '').toString(),
          ),
        );
      } else if (entry is String && entry.isNotEmpty) {
        examples.add(KanjiExample(word: entry));
      }
    }
  }
  return examples;
}

List<String> _split(String value) {
  return value
      .split(RegExp(r'[,、;/\s]+'))
      .map(_clean)
      .where((item) => item.isNotEmpty)
      .toList();
}

String _stringValue(dynamic value) {
  if (value == null) {
    return '';
  }
  if (value is List) {
    return value.map((item) => item.toString().trim()).join(', ');
  }
  return value.toString();
}

String _clean(String value) {
  var text = value.trim();
  if (text.length >= 2 && text.startsWith('"') && text.endsWith('"')) {
    text = text.substring(1, text.length - 1);
  }
  return text.replaceAll(RegExp(r'\s+'), ' ').trim();
}

bool _isHeader(String line) {
  final lower = line.toLowerCase();
  return lower.contains('kanji') && lower.contains('znaczenie') ||
      lower.contains('character') && lower.contains('meaning');
}
