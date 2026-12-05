import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../data/verbs_lesson.dart';
import 'lesson_layout.dart';

class VerbsScreen extends StatelessWidget {
  const VerbsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: verbsLesson,
      lessonId: 'verbs',
      lessonContent: const _VerbsContent(),
    );
  }
}

class _VerbsContent extends StatelessWidget {
  const _VerbsContent();

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<Color> _palette = [
    Color(0xFF5C6BC0),
    Color(0xFF00897B),
    Color(0xFFEF6C00),
    Color(0xFF8E24AA),
    Color(0xFF00838F),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Czasowniki',
            style: TextStyle(
              color: _accent,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          _card(
            color: _palette[0],
            title: 'Odmiana ichidan – たべる (jeść)',
            description:
                'Ichidan: kończy się na -iru / -eru. Odcinamy る i dodajemy '
                'końcówkę.',
            rows: const [
              _Row('forma prosta', 'たべる', 'taberu'),
              _Row('-masu (teraźn. twierdzący)', 'たべます', 'tabemasu'),
              _Row('-masen (teraźn. przeczący)', 'たべません', 'tabemasen'),
              _Row('-mashita (przeszły twierdzący)', 'たべました', 'tabemashita'),
              _Row(
                '-masen deshita (przeszły przeczący)',
                'たべませんでした',
                'tabemasen deshita',
              ),
            ],
          ),
          _card(
            color: _palette[1],
            title: 'Odmiana godan – のむ (pić)',
            description:
                'Godan: końcówka zmienia się z -mu na -mi, -ma itd.',
            rows: const [
              _Row('forma prosta', 'のむ', 'nomu'),
              _Row('-masu (teraźn. twierdzący)', 'のみます', 'nomimasu'),
              _Row('-masen (teraźn. przeczący)', 'のみません', 'nomimasen'),
              _Row('-mashita (przeszły twierdzący)', 'のみました', 'nomimashita'),
              _Row(
                '-masen deshita (przeszły przeczący)',
                'のみませんでした',
                'nomimasen deshita',
              ),
            ],
          ),
          _card(
            color: _palette[2],
            title: 'Ichidan wyglądające jak godan',
            description:
                'Kończą się na -iru / -eru, ale należą do grupy ichidan. '
                'Trzeba zapamiętać te wyjątki.',
            rows: const [
              _Row('はいる', 'hairu', 'wchodzić'),
              _Row('はしる', 'hashiru', 'biegać'),
              _Row('かえる', 'kaeru', 'wracać'),
              _Row('きる', 'kiru', 'ciąć'),
              _Row('しる', 'shiru', 'wiedzieć'),
              _Row('いる', 'iru', 'być, istnieć (ożywione)'),
              _Row('しゃべる', 'shaberu', 'rozmawiać'),
              _Row('すべる', 'suberu', 'ślizgać się'),
              _Row('へる', 'heru', 'zmniejszać się'),
              _Row('ける', 'keru', 'kopać'),
              _Row('にぎる', 'nigiru', 'ściskać, trzymać w dłoni'),
              _Row('ちる', 'chiru', 'opadać (np. kwiaty)'),
              _Row('まいる', 'mairu', 'iść / przybywać (pokornie)'),
              _Row('かぎる', 'kagiru', 'ograniczać'),
              _Row('あせる', 'aseru', 'niecierpliwić się'),
            ],
          ),
          _card(
            color: _palette[3],
            title: 'Czasowniki nieregularne',
            rows: const [
              _Row('suru', 'する', 'shimasu – robić'),
              _Row('kuru', 'くる', 'kimasu – przychodzić'),
            ],
          ),
          _sentenceCard(),
        ],
      ),
    );
  }

  Widget _sentenceCard() {
    const subjectColor = Color(0xFF5C6BC0);
    const objectColor = Color(0xFF00897B);
    const verbColor = Color(0xFFEF6C00);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _palette[4].withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: _palette[4].withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 30,
                  decoration: BoxDecoration(
                    color: _palette[4],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Tworzenie zdania',
                    style: TextStyle(
                      color: _accent,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Text(
              'Podmiot + dopełnienie + czasownik.',
              style: TextStyle(
                color: _text.withValues(alpha: 0.8),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _chip('podmiot', 'かりなさんは', subjectColor),
                const _Plus(),
                _chip('dopełnienie', 'バナナを', objectColor),
                const _Plus(),
                _chip('czasownik', 'たべます', verbColor),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: _palette[4].withValues(alpha: 0.2)),
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  Widget _chip(String label, String japanese, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            japanese,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: _text.withValues(alpha: 0.65),
              fontSize: 10.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({
    required Color color,
    required String title,
    String? description,
    required List<_Row> rows,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 30,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: _accent,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (description != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Text(
                description,
                style: TextStyle(
                  color: _text.withValues(alpha: 0.8),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          Container(height: 1, color: color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
            child: Column(
              children: [
                for (var index = 0; index < rows.length; index++)
                  _row(rows[index], color, index.isEven),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(_Row row, Color color, bool shaded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: shaded ? color.withValues(alpha: 0.05) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: color.withValues(alpha: 0.3)),
              ),
              child: AppSettings.instance.showRomaji
                  ? Text(
                      row.label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: color,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: color.withValues(alpha: 0.25)),
              ),
              child: Text(
                row.japanese,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _text,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 5,
            child: Text(
              row.note,
              style: TextStyle(
                color: _text.withValues(alpha: 0.65),
                fontSize: 11.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Row {
  const _Row(this.label, this.japanese, this.note);

  final String label;
  final String japanese;
  final String note;
}

class _Plus extends StatelessWidget {
  const _Plus();

  @override
  Widget build(BuildContext context) {
    return const Text(
      '+',
      style: TextStyle(
        color: Color(0xFF8C5A2B),
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
