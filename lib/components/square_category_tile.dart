import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SquareCategoryTile extends StatelessWidget {
  const SquareCategoryTile({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
    this.maxLines = 2,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final int maxLines;

  static const Color _accent = AppColors.accent;
  static const Color _border = AppColors.border;
  static const Color _iconBackground = AppColors.creamDark;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(24);

    return Material(
      color: Colors.white.withValues(alpha: 0.9),
      elevation: 3,
      shadowColor: Colors.brown.withValues(alpha: 0.2),
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: _border, width: 1.5),
          ),
          child: Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tileWidth = constraints.maxWidth;
                final fontSize = (tileWidth / 9).clamp(12.5, 18.0).toDouble();
                final iconSize = (tileWidth / 5).clamp(22.0, 34.0).toDouble();

                return FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: tileWidth - 16,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: iconSize,
                          height: iconSize,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: _iconBackground,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            icon,
                            color: _accent,
                            size: iconSize / 2,
                          ),
                        ),
                        SizedBox(height: iconSize / 5),
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: maxLines,
                          style: TextStyle(
                            color: _accent,
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
