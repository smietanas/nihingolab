import 'dart:convert';

import '../models/flashcard.dart';

const List<String> _frontKeys = [
  'front',
  'Front',
  'word',
  'Word',
  'question',
  'Question',
  'japanese',
  'jp',
  'słowo',
  'slowo',
];

const List<String> _backKeys = [
  'back',
  'Back',
  'answer',
  'Answer',
  'translation',
  'Translation',
  'polish',
  'pl',
  'tłumaczenie',
  'tlumaczenie',
];

const Set<String> _frontHeaders = {
  'front',
  'word',
  'question',
  'japanese',
  'słowo',
  'slowo',
};

const Set<String> _backHeaders = {
  'back',
  'answer',
  'translation',
  'polish',
  'tłumaczenie',
  'tlumaczenie',
};

List<FlashcardInput> parseAnkiExport(String source) {
  final text = source
      .replaceAll('\ufeff', '')
      .replaceAll('\r\n', '\n')
      .replaceAll('\r', '\n')
      .trim();
  if (text.isEmpty) {
    throw const FormatException('Plik lub wklejony tekst jest pusty.');
  }

  final items = text.startsWith('[') || text.startsWith('{')
      ? _parseJson(text)
      : _parseTable(text);

  if (items.isEmpty) {
    throw const FormatException(
      'Nie znaleziono par słowo–tłumaczenie. '
      'Eksport Anki powinien mieć słowo w pierwszej kolumnie, '
      'a tłumaczenie w drugiej.',
    );
  }
  return items;
}

List<FlashcardInput> _parseTable(String text) {
  final lines = text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  final separator = lines.any((line) => line.contains('\t'))
      ? '\t'
      : lines.any((line) => line.contains(';'))
      ? ';'
      : ',';

  final items = <FlashcardInput>[];
  for (final line in lines) {
    final fields = _splitLine(line, separator);
    if (fields.length < 2) {
      continue;
    }

    var index = 0;
    if (separator == '\t' &&
        fields.length > 2 &&
        RegExp(r'^[0-9]{10,}$').hasMatch(fields[0].trim())) {
      index = 1;
    }

    final word = _clean(fields[index]);
    final translation = _clean(fields[index + 1]);
    if (_isHeader(word, translation) ||
        word.isEmpty ||
        translation.isEmpty) {
      continue;
    }
    items.add((word: word, translation: translation));
  }
  return items;
}

List<String> _splitLine(String line, String separator) {
  if (separator == '\t') {
    return line.split('\t');
  }

  final fields = <String>[];
  final buffer = StringBuffer();
  var quoted = false;
  for (var index = 0; index < line.length; index++) {
    final character = line[index];
    if (character == '"') {
      if (quoted &&
          index + 1 < line.length &&
          line[index + 1] == '"') {
        buffer.write('"');
        index++;
      } else {
        quoted = !quoted;
      }
    } else if (character == separator && !quoted) {
      fields.add(buffer.toString());
      buffer.clear();
    } else {
      buffer.write(character);
    }
  }
  fields.add(buffer.toString());
  return fields;
}

List<FlashcardInput> _parseJson(String text) {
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

  final List<dynamic> entries;
  if (decoded is List) {
    entries = decoded;
  } else if (decoded is Map) {
    final nested = decoded['items'] ?? decoded['cards'] ?? decoded['notes'];
    entries = nested is List ? nested : [decoded];
  } else {
    throw const FormatException('Oczekiwano listy fiszek w formacie JSON.');
  }

  final items = <FlashcardInput>[];
  for (final entry in entries) {
    if (entry is! Map) {
      continue;
    }
    Map<dynamic, dynamic> fields = entry;
    final nested = entry['fields'];
    if (nested is Map) {
      fields = nested;
    }

    final word = _pick(fields, _frontKeys);
    final translation = _pick(fields, _backKeys);
    if (word == null || translation == null) {
      continue;
    }
    final cleanWord = _clean(word);
    final cleanTranslation = _clean(translation);
    if (!_isHeader(cleanWord, cleanTranslation) &&
        cleanWord.isNotEmpty &&
        cleanTranslation.isNotEmpty) {
      items.add((word: cleanWord, translation: cleanTranslation));
    }
  }
  return items;
}

String? _pick(Map<dynamic, dynamic> entry, List<String> keys) {
  for (final key in keys) {
    final value = entry[key];
    if (value != null && value.toString().trim().isNotEmpty) {
      return value.toString();
    }
  }
  return null;
}

String _clean(String value) {
  return value
      .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), ' ')
      .replaceAll(RegExp(r'<[^>]+>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

bool _isHeader(String word, String translation) {
  return _frontHeaders.contains(word.toLowerCase()) &&
      _backHeaders.contains(translation.toLowerCase());
}
