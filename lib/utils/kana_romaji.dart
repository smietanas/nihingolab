const Map<String, String> _hiragana = <String, String>{
  'あ': 'a',
  'い': 'i',
  'う': 'u',
  'え': 'e',
  'お': 'o',
  'か': 'ka',
  'き': 'ki',
  'く': 'ku',
  'け': 'ke',
  'こ': 'ko',
  'さ': 'sa',
  'し': 'shi',
  'す': 'su',
  'せ': 'se',
  'そ': 'so',
  'た': 'ta',
  'ち': 'chi',
  'つ': 'tsu',
  'て': 'te',
  'と': 'to',
  'な': 'na',
  'に': 'ni',
  'ぬ': 'nu',
  'ね': 'ne',
  'の': 'no',
  'は': 'ha',
  'ひ': 'hi',
  'ふ': 'fu',
  'へ': 'he',
  'ほ': 'ho',
  'ま': 'ma',
  'み': 'mi',
  'む': 'mu',
  'め': 'me',
  'も': 'mo',
  'や': 'ya',
  'ゆ': 'yu',
  'よ': 'yo',
  'ら': 'ra',
  'り': 'ri',
  'る': 'ru',
  'れ': 're',
  'ろ': 'ro',
  'わ': 'wa',
  'を': 'wo',
  'ん': 'n',
  'が': 'ga',
  'ぎ': 'gi',
  'ぐ': 'gu',
  'げ': 'ge',
  'ご': 'go',
  'ざ': 'za',
  'じ': 'ji',
  'ず': 'zu',
  'ぜ': 'ze',
  'ぞ': 'zo',
  'だ': 'da',
  'ぢ': 'ji',
  'づ': 'zu',
  'で': 'de',
  'ど': 'do',
  'ば': 'ba',
  'び': 'bi',
  'ぶ': 'bu',
  'べ': 'be',
  'ぼ': 'bo',
  'ぱ': 'pa',
  'ぴ': 'pi',
  'ぷ': 'pu',
  'ぺ': 'pe',
  'ぽ': 'po',
  'ぁ': 'a',
  'ぃ': 'i',
  'ぅ': 'u',
  'ぇ': 'e',
  'ぉ': 'o',
  'ゃ': 'ya',
  'ゅ': 'yu',
  'ょ': 'yo',
  'っ': '',
};

String _hiraganaOf(String character) {
  final code = character.codeUnitAt(0);
  if (code >= 0x30A1 && code <= 0x30F6) {
    return String.fromCharCode(code - 0x60);
  }
  return character;
}

String normalizeKana(String value) =>
    value.split('').map(_hiraganaOf).join();

String? _valueOf(String character) => _hiragana[_hiraganaOf(character)];

String toRomaji(String kana) {
  final buffer = StringBuffer();

  for (var index = 0; index < kana.length; index++) {
    final character = kana[index];

    if (character == 'ー') {
      final text = buffer.toString();
      if (text.isNotEmpty && 'aiueo'.contains(text[text.length - 1])) {
        buffer.write(text[text.length - 1]);
      }
      continue;
    }

    final value = _valueOf(character);
    if (value == null) {
      buffer.write(character);
      continue;
    }

    if (value.isEmpty) {
      if (index + 1 < kana.length) {
        final next = _valueOf(kana[index + 1]);
        if (next != null && next.isNotEmpty) {
          buffer.write(next[0]);
        }
      }
      continue;
    }

    final hira = _hiraganaOf(character);
    if (hira == 'ゃ' || hira == 'ゅ' || hira == 'ょ') {
      final text = buffer.toString();
      final vowel = value.substring(1);
      if (text.endsWith('shi')) {
        buffer.clear();
        buffer
          ..write(text.substring(0, text.length - 3))
          ..write('sh')
          ..write(vowel);
      } else if (text.endsWith('chi')) {
        buffer.clear();
        buffer
          ..write(text.substring(0, text.length - 3))
          ..write('ch')
          ..write(vowel);
      } else if (text.endsWith('ji')) {
        buffer.clear();
        buffer
          ..write(text.substring(0, text.length - 2))
          ..write('j')
          ..write(vowel);
      } else if (text.endsWith('i')) {
        buffer.clear();
        buffer.write(text.substring(0, text.length - 1));
        buffer.write(value);
      } else {
        buffer.write(value);
      }
      continue;
    }
    buffer.write(value);
  }

  return buffer.toString();
}
