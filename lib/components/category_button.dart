import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CategoryButton extends StatelessWidget {
  const CategoryButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  static const Color _accent = AppColors.accent;
  static const Color _border = AppColors.border;
  static const Color _iconBackground = AppColors.creamDark;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(24);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Material(
        color: Colors.white.withValues(alpha: 0.9),
        elevation: 3,
        shadowColor: Colors.brown.withValues(alpha: 0.25),
        borderRadius: borderRadius,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onPressed,
          child: Container(
            height: 68,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              border: Border.all(color: _border, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: _iconBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: _accent, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: _accent,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: _accent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
