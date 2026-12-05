import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ParticleText extends StatelessWidget {
  const ParticleText({super.key, required this.text, required this.style});

  final String text;
  final TextStyle style;

  static final RegExp _pattern = RegExp(
    r'(から|は|の|も|に|で|と|が|へ|を)(?=[\s\u3000。、！？.,]|$)',
  );
  static const Color _particleColor = AppColors.particle;

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var lastIndex = 0;

    for (final match in _pattern.allMatches(text)) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: const TextStyle(
            color: _particleColor,
            fontWeight: FontWeight.w800,
          ),
        ),
      );
      lastIndex = match.end;
    }

    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex)));
    }

    return Text.rich(TextSpan(style: style, children: spans));
  }
}
