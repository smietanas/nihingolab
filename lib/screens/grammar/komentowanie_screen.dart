import 'package:flutter/material.dart';

import '../../data/topic_lessons.dart';
import '../general/lesson_layout.dart';

class KomentowanieScreen extends StatelessWidget {
  const KomentowanieScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);

  static const Color _mainNoun = Color(0xFF7986CB);
  static const Color _particle = Color(0xFF546E7A);
  static const Color _secondNoun = Color(0xFF4DB6AC);
  static const Color _adjective = Color(0xFF5588A8);

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: komentowanieTopicLesson,
      lessonId: 'komentowanie',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Komentowanie wyglądu',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Konstrukcja służąca do opisywania cechy, wyglądu lub '
              'właściwości osoby albo rzeczy.',
              style: TextStyle(
                color: Color(0xFF5C4632),
                fontSize: 13,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.brown.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Struktura zdania',
                    style: TextStyle(
                      color: _accent,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _block('Rzeczownik główny\n(temat zdania)', _mainNoun),
                        const SizedBox(width: 6),
                        _particleChip('は'),
                        const SizedBox(width: 6),
                        _block(
                          'Rzeczownik 2\n(rzecz, którą\nkomentujemy)',
                          _secondNoun,
                        ),
                        const SizedBox(width: 6),
                        _particleChip('が'),
                        const SizedBox(width: 6),
                        _block('przymiotnik', _adjective),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _block(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
      ),
    );
  }

  Widget _particleChip(String particle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _particle,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        particle,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
