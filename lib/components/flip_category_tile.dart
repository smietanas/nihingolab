import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FlipCategoryTile extends StatefulWidget {
  const FlipCategoryTile({
    super.key,
    required this.label,
    required this.icon,
    required this.back,
    this.onPressed,
    this.maxLines = 2,
  });

  final String label;
  final IconData icon;
  final Widget back;
  final VoidCallback? onPressed;
  final int maxLines;

  @override
  State<FlipCategoryTile> createState() => _FlipCategoryTileState();
}

class _FlipCategoryTileState extends State<FlipCategoryTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  bool _showBack = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    setState(() => _showBack = !_showBack);
    if (_showBack) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final angle = _controller.value * math.pi;
        final showingBack = _controller.value >= 0.5;
        final child = showingBack
            ? Transform(
                transform: Matrix4.rotationY(math.pi),
                alignment: Alignment.center,
                child: _backTile,
              )
            : _frontTile;

        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle),
          alignment: Alignment.center,
          child: child,
        );
      },
    );
  }

  Widget get _frontTile {
    final borderRadius = BorderRadius.circular(24);

    return Material(
      color: Colors.white.withValues(alpha: 0.9),
      elevation: 3,
      shadowColor: Colors.brown.withValues(alpha: 0.2),
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: widget.onPressed,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tileWidth = constraints.maxWidth;
                final fontSize = (tileWidth / 9).clamp(12.5, 18.0).toDouble();
                final iconSize = (tileWidth / 5).clamp(22.0, 34.0).toDouble();
                final badgeSize = iconSize / 2.4;

                return FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: tileWidth - 16,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: _flip,
                          borderRadius: BorderRadius.circular(24),
                          splashColor: AppColors.accent.withValues(
                            alpha: 0.25,
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: iconSize,
                                height: iconSize,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColors.creamDark,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.accent.withValues(
                                      alpha: 0.35,
                                    ),
                                  ),
                                ),
                                child: Icon(
                                  widget.icon,
                                  color: AppColors.accent,
                                  size: iconSize / 2,
                                ),
                              ),
                              Positioned(
                                right: -2,
                                bottom: -2,
                                child: Container(
                                  width: badgeSize,
                                  height: badgeSize,
                                  decoration: BoxDecoration(
                                    color: AppColors.accent,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.autorenew_rounded,
                                    size: badgeSize * 0.6,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: iconSize / 5),
                        Text(
                          widget.label,
                          textAlign: TextAlign.center,
                          maxLines: widget.maxLines,
                          style: TextStyle(
                            color: AppColors.accent,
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

  Widget get _backTile {
    final borderRadius = BorderRadius.circular(24);

    return Material(
      color: AppColors.creamDark,
      elevation: 3,
      shadowColor: Colors.brown.withValues(alpha: 0.2),
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: _flip,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Center(
            child: LayoutBuilder(
              builder: (context, constraints) => FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: constraints.maxWidth - 20,
                  child: widget.back,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
