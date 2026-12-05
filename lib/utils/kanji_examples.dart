import '../models/kanji_entry.dart';
import 'kana_romaji.dart';

const Map<String, String> _toVoiced = <String, String>{
  'か': 'が', 'き': 'ぎ', 'く': 'ぐ', 'け': 'げ', 'こ': 'ご',
  'さ': 'ざ', 'し': 'じ', 'す': 'ず', 'せ': 'ぜ', 'そ': 'ぞ',
  'た': 'だ', 'ち': 'ぢ', 'つ': 'づ', 'て': 'で', 'と': 'ど',
  'は': 'ば', 'ひ': 'び', 'ふ': 'ぶ', 'へ': 'べ', 'ほ': 'ぼ',
  'あ': 'ぁ', 'い': 'ぃ', 'う': 'ぅ', 'え': 'ぇ', 'お': 'ぉ',
};

const Map<String, String> _toUnvoiced = <String, String>{
  'が': 'か', 'ぎ': 'き', 'ぐ': 'く', 'げ': 'け', 'ご': 'こ',
  'ざ': 'さ', 'じ': 'し', 'ず': 'す', 'ぜ': 'せ', 'ぞ': 'そ',
  'だ': 'た', 'ぢ': 'ち', 'づ': 'つ', 'で': 'て', 'ど': 'と',
  'ば': 'は', 'び': 'ひ', 'ぶ': 'ふ', 'べ': 'へ', 'ぼ': 'ほ',
};

String _variant(String text, Map<String, String> map) =>
    text.split('').map((character) => map[character] ?? character).join();

KanjiExample? findExampleFor(KanjiEntry entry, String reading) {
  final base = normalizeKana(reading);
  final variants = <String>{
    base,
    _variant(base, _toVoiced),
    _variant(base, _toUnvoiced),
    base.replaceAll('に', 'じ'),
    base.replaceAll('じ', 'に'),
  }..remove('');

  for (final example in entry.examples) {
    final value = normalizeKana(example.reading);
    if (variants.any(value.contains)) {
      return example;
    }
  }
  return null;
}

List<({KanjiEntry entry, String reading})> missingReadingExamples(
  Iterable<KanjiEntry> entries,
) {
  final missing = <({KanjiEntry entry, String reading})>[];
  for (final entry in entries) {
    for (final reading in entry.readings) {
      if (findExampleFor(entry, reading) == null) {
        missing.add((entry: entry, reading: reading));
      }
    }
  }
  return missing;
}
