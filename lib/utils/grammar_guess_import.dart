import 'dart:convert';

import '../data/grammar_guess_library.dart';

List<GrammarGuessItem> parseGrammarGuesses(String source) {
  final dynamic decoded;
  try {
    decoded = jsonDecode(source);
  } on FormatException {
    throw const FormatException(
      'Niepoprawny JSON. Oczekiwano np. [["tekst", "の, に"]].',
    );
  }

  if (decoded is! List) {
    throw const FormatException(
      'Oczekiwano listy par [tekst, gramatyki].',
    );
  }

  final items = <GrammarGuessItem>[];
  for (final entry in decoded) {
    if (entry is! List || entry.length < 2) {
      continue;
    }
    final sentence = entry[0];
    final hasTranslation = entry.length >= 3;
    final translation = hasTranslation ? entry[1] : '';
    final grammar = hasTranslation ? entry[2] : entry[1];
    if (sentence is! String || sentence.trim().isEmpty) {
      continue;
    }
    if (grammar is! String || grammar.trim().isEmpty) {
      continue;
    }
    if (hasTranslation && translation is! String) {
      continue;
    }
    items.add(
      GrammarGuessItem(
        sentence: sentence.trim(),
        translation: hasTranslation ? translation.trim() : '',
        grammar: grammar
            .split(',')
            .map((part) => part.trim())
            .where((part) => part.isNotEmpty)
            .join(', '),
      ),
    );
  }

  if (items.isEmpty) {
    throw const FormatException(
      'Nie znaleziono poprawnych trójek [tekst, tłumaczenie, gramatyki].',
    );
  }

  return items;
}
