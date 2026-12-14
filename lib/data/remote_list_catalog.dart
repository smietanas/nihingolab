class RemoteListPreset {
  const RemoteListPreset({
    required this.id,
    required this.name,
    required this.url,
    required this.description,
  });

  final String id;
  final String name;
  final String url;
  final String description;
}

const List<RemoteListPreset> remoteListPresets = [
  RemoteListPreset(
    id: 'conversation_questions',
    name: 'Pytania',
    url: 'https://smietanas.github.io/nihingolab/lists/pytania.json',
    description: '143 pytań po japońsku z polskim tłumaczeniem',
  ),
  RemoteListPreset(
    id: 'no_sentences',
    name: 'Zdania',
    url: 'https://smietanas.github.io/nihingolab/lists/zdania.json',
    description: '260 zdań z partykułą の i polskim tłumaczeniem',
  ),
  RemoteListPreset(
    id: 'hiragana_words',
    name: 'Hiragana',
    url: 'https://smietanas.github.io/nihingolab/lists/hiragana.json',
    description: 'Słowka: hiragana, romaji, polskie tłumaczenie',
  ),
  RemoteListPreset(
    id: 'katakana_words',
    name: 'Katakana',
    url: 'https://smietanas.github.io/nihingolab/lists/katakana.json',
    description: 'Słowka: katakana, romaji, polskie tłumaczenie',
  ),
  RemoteListPreset(
    id: 'hiragana_bin',
    name: 'Hiragana (bin)',
    url: 'https://api.jsonbin.io/v3/b/6b20340e9ae09061bbaf1691/latest',
    description: 'Pełna lista hiragany z JSONBin (wymaga klucza)',
  ),
  RemoteListPreset(
    id: 'katakana_bin',
    name: 'Katakana (bin)',
    url: 'https://api.jsonbin.io/v3/b/6b20345175de94618d5ac52f/latest',
    description: 'Pełna lista katakany z JSONBin (wymaga klucza)',
  ),
];
