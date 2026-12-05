class TranslationPair {
  const TranslationPair({
    required this.japanese,
    required this.polish,
    this.kanji,
  });

  final String japanese;
  final String polish;

  /// Optional kanji version of [japanese], used to match speech recognition
  /// results that come back with kanji instead of hiragana.
  final String? kanji;
}
