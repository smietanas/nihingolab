import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../data/topic_lessons.dart';
import '../general/lesson_layout.dart';

class FormaTeScreen extends StatelessWidget {
  const FormaTeScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);

  static const Color _purple = Color(0xFF7B1FA2);
  static const Color _green = Color(0xFF2E7D32);
  static const Color _orange = Color(0xFFEF6C00);
  static const Color _blue = Color(0xFF1E88E5);
  static const Color _cyan = Color(0xFF00838F);

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: formaTeTopicLesson,
      lessonId: 'forma_te',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _card(
              title: 'Czasowniki I-stopniowe',
              children: [
                _endingChip('〜える / 〜いる', _green),
                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    style: const TextStyle(fontSize: 15, color: _text),
                    children: [
                      const TextSpan(text: 'たべる'),
                      TextSpan(
                        text: '  →  ',
                        style: TextStyle(
                          color: _text.withValues(alpha: 0.45),
                        ),
                      ),
                      const TextSpan(
                        text: 'たべる',
                        style: TextStyle(
                          color: _accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text: '  +  ',
                        style: TextStyle(
                          color: _text.withValues(alpha: 0.45),
                        ),
                      ),
                      const TextSpan(
                        text: 'て',
                        style: TextStyle(
                          color: _green,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: '  →  ',
                        style: TextStyle(
                          color: _text.withValues(alpha: 0.45),
                        ),
                      ),
                      const TextSpan(
                        text: 'たべて',
                        style: TextStyle(
                          color: _green,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            _card(
              title: 'Czasowniki V-stopniowe',
              subtitle:
                  'W zależności jak się kończą, będą mieć inne końcówki:',
              children: [
                const Text(
                  'FORMA PROSTA – czasowniki zakończone na:',
                  style: TextStyle(
                    color: _text,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 6),
                _ruleRow(
                  condition: '– TSU / – RU / – U',
                  romaji: 'TTE',
                  kana: 'って',
                  color: _purple,
                  examples:
                      'つくる → つくって, まつ → まって, '
                      'つかう → つかって',
                ),
                _ruleRow(
                  condition: '– KU',
                  romaji: 'ITE',
                  kana: 'いて',
                  color: _green,
                  examples: 'かく → かいて, さく → さいて',
                ),
                _ruleRow(
                  condition: '– BU / – MU / – NU',
                  romaji: 'NDE',
                  kana: 'んで',
                  color: _orange,
                  examples:
                      'よぶ → よんで, よむ → よんで, しぬ → しんで',
                ),
                _ruleRow(
                  condition: '– GU',
                  romaji: 'IDE',
                  kana: 'いで',
                  color: _blue,
                  examples: 'およぐ → およいで, いそぐ → いそいで',
                ),
                _ruleRow(
                  condition: '– SU',
                  romaji: 'SHITE',
                  kana: 'して',
                  color: _cyan,
                  examples: 'はなす → はなして, さす → さして',
                ),
              ],
            ),
            _card(
              title: 'Nieregularne',
              children: [
                _irregularRow('する', 'して', _blue, 'Robić'),
                _irregularRow('くる', 'きて', _green, 'Przyjść, przybyć'),
                _irregularRow('いく', 'いって', _orange, 'Iść, jechać'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required String title,
    String? subtitle,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          Text(
            title,
            style: const TextStyle(
              color: _accent,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                color: _text.withValues(alpha: 0.75),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _endingChip(String text, Color color) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _ruleRow({
    required String condition,
    required String romaji,
    required String kana,
    required Color color,
    required String examples,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        condition,
                        style: TextStyle(
                          color: color,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (AppSettings.instance.showRomaji) ...[
                        const SizedBox(width: 6),
                        Text(
                          '→',
                          style: TextStyle(
                            color: _text.withValues(alpha: 0.5),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          romaji,
                          style: TextStyle(
                            color: color,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      const SizedBox(width: 4),
                      Text(
                        '($kana)',
                        style: TextStyle(
                          color: color.withValues(alpha: 0.8),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            examples,
            style: TextStyle(color: color, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _irregularRow(
    String from,
    String to,
    Color color,
    String meaning,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(
            '$from → $to',
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              meaning,
              style: const TextStyle(
                color: _text,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
