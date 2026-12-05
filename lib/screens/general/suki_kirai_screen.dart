import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import 'lesson_layout.dart';

class SukiKiraiScreen extends StatelessWidget {
  const SukiKiraiScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const Color _green = Color(0xFF2E7D32);
  static const Color _amber = Color(0xFFF9A825);
  static const Color _red = Color(0xFFC62828);

  static const List<_ScaleRow> _rows = [
    _ScaleRow('だいすきです', 'daisuki desu', 'bardzo lubię', Color(0xFF1B5E20), 'とても すきです'),
    _ScaleRow('すきです', 'suki desu', 'lubię', Color(0xFF2E7D32), null),
    _ScaleRow('まあまあ すきです', 'maa maa suki desu', 'całkiem lubię', Color(0xFF7CB342), null),
    _ScaleRow('ふつうです', 'futsuu desu', 'jest tak sobie', Color(0xFFF9A825), null),
    _ScaleRow('あまり すきじゃありません', 'amari suki ja arimasen', 'niezbyt lubię', Color(0xFFF57C00), null),
    _ScaleRow('すきじゃありません', 'suki ja arimasen', 'nie lubię', Color(0xFFF4511E), null),
    _ScaleRow('ぜんぜん すきじゃありません', 'zenzen suki ja arimasen', 'w ogóle nie lubię', Color(0xFFE53935), null),
    _ScaleRow('きらいです', 'kirai desu', 'nie lubię', Color(0xFFC62828), null),
    _ScaleRow('だいきらいです', 'daikirai desu', 'bardzo nie lubię', Color(0xFF8E0000), null),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'すき / きらい',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'sukiKirai',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'すき / きらい – stopniowanie',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFFE6CFA8)),
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 28,
                      child: Column(
                        children: [
                          const Icon(
                            Icons.arrow_drop_up_rounded,
                            color: _green,
                            size: 30,
                          ),
                          Expanded(
                            child: Container(
                              width: 4,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [_green, _amber, _red],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_drop_down_rounded,
                            color: _red,
                            size: 30,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'positive',
                            style: TextStyle(
                              color: _green,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          for (var index = 0; index < _rows.length; index++)
                            _scaleTile(_rows[index], index.isEven),
                          const SizedBox(height: 2),
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'negative',
                              style: TextStyle(
                                color: _red,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scaleTile(_ScaleRow row, bool shaded) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: shaded
            ? row.color.withValues(alpha: 0.06)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: row.color.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 150),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: row.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: row.color.withValues(alpha: 0.4)),
            ),
            child: Text(
              row.japanese,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: row.color,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.romaji,
                  style: const TextStyle(
                    color: _text,
                    fontSize: 13.5,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  row.polish,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.65),
                    fontSize: 11.5,
                    height: 1.3,
                  ),
                ),
                if (row.alternative != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    row.alternative!,
                    style: TextStyle(
                      color: row.color.withValues(alpha: 0.85),
                      fontSize: 11,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScaleRow {
  const _ScaleRow(
    this.japanese,
    this.romaji,
    this.polish,
    this.color,
    this.alternative,
  );

  final String japanese;
  final String romaji;
  final String polish;
  final Color color;
  final String? alternative;
}
