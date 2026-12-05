import 'package:flutter/material.dart';

class KanaScrollRail extends StatelessWidget {
  const KanaScrollRail({
    super.key,
    required this.onBasic,
    required this.onVoiced,
    required this.onCombined,
    required this.onTop,
  });

  final VoidCallback onBasic;
  final VoidCallback onVoiced;
  final VoidCallback onCombined;
  final VoidCallback onTop;

  static const Color _accent = Color(0xFF8C5A2B);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _RailButton(
          icon: Icons.abc_rounded,
          tooltip: 'Podstawowe',
          onTap: onBasic,
        ),
        const SizedBox(height: 8),
        _RailButton(
          icon: Icons.blur_on_rounded,
          tooltip: 'Dakuten i handakuten',
          onTap: onVoiced,
        ),
        const SizedBox(height: 8),
        _RailButton(
          icon: Icons.merge_rounded,
          tooltip: 'Połączone',
          onTap: onCombined,
        ),
        const SizedBox(height: 16),
        _RailButton(
          icon: Icons.vertical_align_top_rounded,
          tooltip: 'Na górę',
          onTap: onTop,
        ),
      ],
    );
  }
}

class _RailButton extends StatelessWidget {
  const _RailButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.brown.withValues(alpha: 0.2),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(
              icon,
              size: 18,
              color: KanaScrollRail._accent,
            ),
          ),
        ),
      ),
    );
  }
}
