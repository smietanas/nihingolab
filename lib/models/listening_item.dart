class ListeningItem {
  const ListeningItem({
    required this.word,
    required this.meaning,
    required this.audioPath,
  });

  /// Suggested answer in Japanese.
  final String word;

  /// What the word means (Polish).
  final String meaning;

  final String audioPath;
}
