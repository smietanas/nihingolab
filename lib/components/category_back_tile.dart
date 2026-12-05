import 'package:flutter/material.dart';

import '../data/grammar_backs.dart';
import 'flip_category_tile.dart';
import 'square_category_tile.dart';

class CategoryBackTile extends StatelessWidget {
  const CategoryBackTile({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.maxLines = 2,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final displayLabel = grammarDisplayLabel(label);
    final back = grammarBackLabel(label);
    final backWidget = _backWidget(label, back);
    if (backWidget == null) {
      return SquareCategoryTile(
        label: displayLabel,
        icon: icon,
        maxLines: maxLines,
        onPressed: onPressed,
      );
    }

    return FlipCategoryTile(
      label: displayLabel,
      icon: icon,
      maxLines: maxLines,
      back: backWidget,
      onPressed: onPressed,
    );
  }

  Widget? _backWidget(String label, String? back) {
    if (label == 'Łączenie przymiotników – ～くて、～で') {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(
                color: Color(0xFF7B1FA2),
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
              children: [
                TextSpan(
                  text: 'い',
                  style: TextStyle(decoration: TextDecoration.lineThrough),
                ),
                TextSpan(text: ' → く、'),
              ],
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'な ＋ に',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF7B1FA2),
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'rzeczownik ＋ に',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF7B1FA2),
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      );
    }

    if (back == null) return null;

    return Text(
      back,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Color(0xFF7B1FA2),
        fontSize: 12.5,
        fontWeight: FontWeight.w800,
        height: 1.4,
      ),
    );
  }
}
