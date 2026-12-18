import 'package:flutter/material.dart';

import '../../data/remote_list_catalog.dart';

class RemoteListsAdminPanel extends StatelessWidget {
  const RemoteListsAdminPanel({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);

  static const Map<String, _ListInfo> _info = {
    'conversation_questions': _ListInfo(
      count: 143,
      format: 'pl / jp',
      sample:
          '{"pl":"O której się obudziłeś?",'
          '"jp":"なんじに　おきましたか"}',
    ),
    'no_sentences': _ListInfo(
      count: 260,
      format: 'pl / jp',
      sample:
          '{"pl":"To jest książka Suzukiego.",'
          '"jp":"kore wa suzuki-san no hon desu."}',
    ),
    'hiragana_words': _ListInfo(
      count: 413,
      format: 'hiragana / romaji / polskie',
      sample: '{"jp":"くるま","romaji":"kuruma","pl":"samochód"}',
    ),
    'katakana_words': _ListInfo(
      count: 134,
      format: 'katakana / romaji / polskie',
      sample: '{"jp":"クルマ","romaji":"kuruma","pl":"samochód"}',
    ),
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Listy z internetu',
            style: TextStyle(
              color: _accent,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Informacje o gotowych listach. Pobierania dokonujesz '
            'w panelach: Pytania, Zdania oraz w dodawaniu słówek '
            'hiragany i katakany.',
            style: TextStyle(color: _text, fontSize: 13, height: 1.45),
          ),
          const SizedBox(height: 16),
          for (final preset in remoteListPresets) _presetCard(preset),
        ],
      ),
    );
  }

  Widget _presetCard(RemoteListPreset preset) {
    final info = _info[preset.id] ?? const _ListInfo();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white.withValues(alpha: 0.94),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: _border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFF3E2C6),
                  child: Icon(
                    preset.id.startsWith('hiragana') ||
                            preset.id.startsWith('katakana')
                        ? Icons.abc_rounded
                        : Icons.chat_bubble_outline_rounded,
                    color: _accent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    preset.name,
                    style: const TextStyle(
                      color: _accent,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${info.count} elementów',
                    style: const TextStyle(
                      color: Color(0xFF2E7D32),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              preset.description,
              style: const TextStyle(color: _text, fontSize: 13),
            ),
            const SizedBox(height: 8),
            const Text(
              'Format:',
              style: TextStyle(
                color: _accent,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              info.format,
              style: const TextStyle(color: _text, fontSize: 12.5),
            ),
            const SizedBox(height: 8),
            const Text(
              'Przykład:',
              style: TextStyle(
                color: _accent,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E2C6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                info.sample,
                style: const TextStyle(
                  color: _text,
                  fontSize: 12,
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              preset.url,
              style: TextStyle(
                color: _text.withValues(alpha: 0.6),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListInfo {
  const _ListInfo({this.count = 0, this.format = '—', this.sample = '—'});

  final int count;
  final String format;
  final String sample;
}
