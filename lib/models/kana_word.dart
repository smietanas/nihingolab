enum KanaScript { hiragana, katakana }

class KanaWord {
  const KanaWord({
    required this.hiragana,
    required this.katakana,
    required this.romaji,
    required this.polish,
  });

  final String hiragana;
  final String katakana;
  final String romaji;
  final String polish;

  String get id => '$hiragana|$polish';

  String scriptText(bool useKatakana) => useKatakana ? katakana : hiragana;
}
