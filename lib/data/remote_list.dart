import 'dart:convert';

class RemotePair {
  const RemotePair({required this.japanese, required this.polish});

  final String japanese;
  final String polish;
}

List<RemotePair> parseRemoteList(String body) {
  final decoded = jsonDecode(body);
  final dynamic raw = decoded is Map && decoded['record'] is List
      ? decoded['record']
      : decoded;

  if (raw is! List) {
    throw const FormatException('Oczekiwano listy obiektów');
  }

  final pairs = <RemotePair>[];
  for (final entry in raw) {
    if (entry is List && entry.length >= 2) {
      final japanese = entry[0];
      final polish = entry.last;
      if (japanese is String &&
          polish is String &&
          japanese.trim().isNotEmpty &&
          polish.trim().isNotEmpty) {
        pairs.add(RemotePair(japanese: japanese.trim(), polish: polish.trim()));
      }
      continue;
    }

    if (entry is! Map) continue;

    final japanese = entry['jp'] ?? entry['japanese'] ?? entry['ja'];
    final polish = entry['pl'] ?? entry['polish'] ?? entry['translation'];

    if (japanese is String &&
        polish is String &&
        japanese.trim().isNotEmpty &&
        polish.trim().isNotEmpty) {
      pairs.add(RemotePair(japanese: japanese.trim(), polish: polish.trim()));
    }
  }

  if (pairs.isEmpty) {
    throw const FormatException('Brak pozycji z polami jp i pl');
  }

  return pairs;
}
