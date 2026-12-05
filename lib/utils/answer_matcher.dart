import 'kana_romaji.dart';

class AnswerMatcher {
  const AnswerMatcher._();

  static bool matches(String input, String expected) {
    final normalizedInput = normalize(input);
    if (normalizedInput.isEmpty) {
      return false;
    }
    return accepted(expected).any((value) => normalize(value) == normalizedInput);
  }

  static List<String> accepted(String expected) => <String>{
        expected,
        toRomaji(expected),
      }.toList();

  static String normalize(String value) {
    var result = value.toLowerCase().replaceAll(RegExp(r'\s+'), '').trim();

    const diacritics = <String, String>{
      'ą': 'a',
      'ć': 'c',
      'ę': 'e',
      'ł': 'l',
      'ń': 'n',
      'ó': 'o',
      'ś': 's',
      'ź': 'z',
      'ż': 'z',
    };
    for (final entry in diacritics.entries) {
      result = result.replaceAll(entry.key, entry.value);
    }

    return result.replaceAll(RegExp(r'[。、．,.!?！？]'), '');
  }
}
