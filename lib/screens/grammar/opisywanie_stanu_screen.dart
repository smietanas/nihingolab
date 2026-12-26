import 'package:flutter/material.dart';

import '../../data/topic_lessons.dart';
import '../general/lesson_layout.dart';

class OpisywanieStanuScreen extends StatelessWidget {
  const OpisywanieStanuScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);

  static const Color _mainNoun = Color(0xFF7986CB);
  static const Color _particle = Color(0xFF546E7A);
  static const Color _teForm = Color(0xFF4DB6AC);
  static const Color _ending = Color(0xFF5588A8);

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: opisywanieStanuTopicLesson,
      lessonId: 'opisywanie_stanu',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Opisywanie stanu',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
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
                        _block('czasownik\nw formie て', _teForm),
                        const SizedBox(width: 6),
                        _block('います / いません', _ending),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFF00897B).withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Czynność ciągła / nawyk – ～ています',
                    style: TextStyle(
                      color: Color(0xFF00897B),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Opisuje czynność w chwili obecnej, trwający stan '
                    'oraz nawyki. Czasownik w formie て + います.',
                    style: TextStyle(
                      color: Color(0xFF5C4632),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: const [
                      _InfoChip('czasownik', 'forma て', Color(0xFF5C6BC0)),
                      _InfoChip('', 'います / いません', Color(0xFF00897B)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFEF6C00).withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mieć coś / posiadać – を もっています',
                    style: TextStyle(
                      color: Color(0xFFEF6C00),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'もっています to także czynność ciągła i opis stanu '
                    '– „mam / posiadam” albo „trzymam przy sobie”.',
                    style: TextStyle(
                      color: Color(0xFF5C4632),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: const [
                      _InfoChip('rzeczownik', 'temat', Color(0xFF5C6BC0)),
                      _InfoChip('', 'は', Color(0xFF546E7A)),
                      _InfoChip('rzeczownik', 'posiadany', Color(0xFF00897B)),
                      _InfoChip('', 'を', Color(0xFF546E7A)),
                      _InfoChip('', 'もっています', Color(0xFFEF6C00)),
                    ],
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

class _InfoChip extends StatelessWidget {
  const _InfoChip(this.top, this.bottom, this.color);

  final String top;
  final String bottom;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (top.isNotEmpty)
            Text(
              top,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          Text(
            bottom,
            style: TextStyle(
              color: color,
              fontSize: top.isEmpty ? 13 : 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
