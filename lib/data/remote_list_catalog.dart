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
    url: 'https://api.jsonbin.io/v3/b/6b14054175de94618d452dbd/latest',
    description: '143 pytań po japońsku z polskim tłumaczeniem',
  ),
  RemoteListPreset(
    id: 'no_sentences',
    name: 'Zdania',
    url: 'https://api.jsonbin.io/v3/b/6b14025575de94618d4529ab/latest',
    description: '260 zdań z partykułą の i polskim tłumaczeniem',
  ),
];
