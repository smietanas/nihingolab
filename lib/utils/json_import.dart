import 'dart:convert';

import '../models/translation_pair.dart';

dynamic _decode(String source) {
  try {
    return jsonDecode(source);
  } on FormatException {
    var fixed = source.replaceAllMapped(
      RegExp(r'([{,]\s*)([A-Za-z_][A-Za-z0-9_]*)\s*:'),
      (match) => '${match[1]}"${match[2]}":',
    );
    fixed = fixed.replaceAll(RegExp(r',\s*([}\]])'), r'$1');

    try {
      return jsonDecode(fixed);
    } on FormatException {
      throw const FormatException(
        'Niepoprawny JSON. Nazwy pól muszą być w cudzysłowach, '
        'np. {"sentencePL": "...", "sentenceJP": "..."}.',
      );
    }
  }
}

const Set<String> _pairImportHeaders = <String>{
  'zdanie po polsku',
  'zdanie po japońsku',
  'pytanie po polsku',
  'pytanie po japońsku',
};

/// Parses pairs written as alternating lines: Polish, then Japanese.
///
/// Blank lines and optional header labels are ignored, so several pairs can
/// be separated by an empty line.
List<TranslationPair> parsePairsFromLines(String source) {
  final lines = source
      .split(RegExp(r'\r?\n'))
      .map((line) => line.trim())
      .where(
        (line) =>
            line.isNotEmpty && !_pairImportHeaders.contains(line.toLowerCase()),
      )
      .toList();

  if (lines.length < 2 || lines.length.isOdd) {
    throw const FormatException(
      'Wpisz pary w dwóch liniach: najpierw tekst po polsku, '
      'potem po japońsku. Liczba linii musi być parzysta.',
    );
  }

  final items = <TranslationPair>[];
  for (var index = 0; index < lines.length; index += 2) {
    items.add(TranslationPair(polish: lines[index], japanese: lines[index + 1]));
  }
  return items;
}

/// Imports admin pairs from the two-line text format, with JSON fallback.
List<TranslationPair> parseAdminPairs(
  String source, {
  required bool forQuestions,
}) {
  final trimmed = source.trim();
  if (trimmed.startsWith('[') || trimmed.startsWith('{')) {
    return parsePairsFromJson(
      source,
      polishKeys: [forQuestions ? 'questionPL' : 'sentencePL'],
      japaneseKeys: [forQuestions ? 'questionJP' : 'sentenceJP'],
    );
  }
  return parsePairsFromLines(source);
}

/// Parses a JSON list (or a single object) of translation pairs.
///
/// Accepts either an array of objects, a single object, or an object with an
/// `items` array. Keys are matched using the provided names plus generic
/// fallbacks (`polish`/`pl` and `japanese`/`jp`).
List<TranslationPair> parsePairsFromJson(
  String source, {
  required List<String> polishKeys,
  required List<String> japaneseKeys,
}) {
  final decoded = _decode(source);

  final List<dynamic> entries;
  if (decoded is List) {
    entries = decoded;
  } else if (decoded is Map && decoded['items'] is List) {
    entries = decoded['items'] as List;
  } else if (decoded is Map) {
    entries = [decoded];
  } else {
    throw const FormatException('Oczekiwano listy obiektów JSON.');
  }

  String? pick(Map entry, List<String> keys) {
    for (final key in keys) {
      final value = entry[key];
      if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return null;
  }

  final items = <TranslationPair>[];
  for (final entry in entries) {
    if (entry is! Map) {
      continue;
    }

    final polish = pick(entry, [...polishKeys, 'polish', 'pl']);
    final japanese = pick(entry, [...japaneseKeys, 'japanese', 'jp']);
    if (polish != null && japanese != null) {
      items.add(TranslationPair(japanese: japanese, polish: polish));
    }
  }

  if (items.isEmpty) {
    throw const FormatException(
      'Nie znaleziono poprawnych par tłumaczeń w JSON.',
    );
  }

  return items;
}
