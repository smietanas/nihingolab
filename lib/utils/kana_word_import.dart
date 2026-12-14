import 'dart:convert';

import '../models/kana_word.dart';
import 'kana_romaji.dart';

List<KanaWord> parseKanaWords(String source) {
  final trimmed = source.trim();
  if (trimmed.isEmpty) {
    throw const FormatException('Wklej listę słówek lub wklej JSON.');
  }

  dynamic decoded;
  try {
    decoded = jsonDecode(trimmed);
  } on FormatException {
    return _parseLines(trimmed);
  }

  if (decoded is Map && decoded['record'] is List) {
    decoded = decoded['record'];
  }
  if (decoded is! List) {
    throw const FormatException(
      'Oczekiwano listy: [hiragana, katakana, romaji, polskie tłumaczenie].',
    );
  }

  final words = <KanaWord>[];
  for (final entry in decoded) {
    if (entry is List) {
      if (entry.length >= 4) {
        final word = _build(entry[0], entry[1], entry[2], entry[3]);
        if (word != null) words.add(word);
      } else if (entry.length == 3) {
        final word = _build(entry[0], null, entry[1], entry[2]);
        if (word != null) words.add(word);
      } else if (entry.length == 2) {
        final word = _build(entry[0], null, null, entry[1]);
        if (word != null) words.add(word);
      }
    } else if (entry is Map) {
      final word = _build(
        entry['hiragana'] ?? entry['hira'] ?? entry['kana'] ?? entry['jp'],
        entry['katakana'] ?? entry['kata'],
        entry['romaji'],
        entry['polish'] ?? entry['pl'] ?? entry['translation'],
      );
      if (word != null) words.add(word);
    }
  }

  if (words.isEmpty) {
    throw const FormatException(
      'Nie znaleziono poprawnych słówek (hiragana i polskie tłumaczenie).',
    );
  }
  return words;
}

List<KanaWord> _parseLines(String source) {
  final words = <KanaWord>[];
  for (final rawLine in source.split(RegExp(r'\r?\n'))) {
    final line = rawLine.trim();
    if (line.isEmpty) continue;

    final parts = line.contains('\t')
        ? line.split('\t').map((part) => part.trim()).toList()
        : line.contains(',')
        ? line.split(',').map((part) => part.trim()).toList()
        : line.split(RegExp(r'\s+')).toList();

    if (parts.length < 2) continue;
    String? hiragana;
    String? katakana;
    String? romaji;
    String polish;
    if (parts.length >= 4) {
      hiragana = parts[0];
      katakana = parts[1];
      romaji = parts[2];
      polish = parts.sublist(3).join(' ');
    } else if (parts.length == 3) {
      hiragana = parts[0];
      romaji = parts[1];
      polish = parts.sublist(2).join(' ');
    } else {
      hiragana = parts[0];
      polish = parts[1];
    }
    final word = _build(hiragana, katakana, romaji, polish);
    if (word != null) words.add(word);
  }

  if (words.isEmpty) {
    throw const FormatException(
      'Nie znaleziono poprawnych słówek (hiragana i polskie tłumaczenie).',
    );
  }
  return words;
}

KanaWord? _build(
  Object? hiragana,
  Object? katakana,
  Object? romaji,
  Object? polish,
) {
  if (hiragana is! String || polish is! String) return null;
  final hira = normalizeKana(hiragana.trim());
  final translation = polish.trim();
  if (hira.isEmpty || translation.isEmpty) return null;

  final kata = katakana is String && katakana.trim().isNotEmpty
      ? katakana.trim()
      : _toKatakana(hira);
  final reading = romaji is String && romaji.trim().isNotEmpty
      ? romaji.trim()
      : toRomaji(hira);

  return KanaWord(
    hiragana: hira,
    katakana: kata,
    romaji: reading,
    polish: translation,
  );
}

String _toKatakana(String value) {
  final buffer = StringBuffer();
  for (final character in value.split('')) {
    final code = character.codeUnitAt(0);
    if (code >= 0x3041 && code <= 0x3096) {
      buffer.write(String.fromCharCode(code + 0x60));
    } else {
      buffer.write(character);
    }
  }
  return buffer.toString();
}
