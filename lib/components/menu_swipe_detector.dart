import 'package:flutter/material.dart';

import 'bottom_menu.dart';

class MenuSwipeDetector extends StatefulWidget {
  const MenuSwipeDetector({super.key, required this.child});

  final Widget child;

  @override
  State<MenuSwipeDetector> createState() => _MenuSwipeDetectorState();
}

class _MenuSwipeDetectorState extends State<MenuSwipeDetector> {
  double? _startX;
  double? _endX;
  double? _startY;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: (details) {
        _startX = details.globalPosition.dx;
        _endX = _startX;
        _startY = details.globalPosition.dy;
      },
      onHorizontalDragUpdate: (details) {
        _endX = details.globalPosition.dx;
      },
      onHorizontalDragEnd: (details) {
        final startX = _startX;
        final endX = _endX;
        final startY = _startY;
        _startX = null;
        _endX = null;
        _startY = null;

        if (startX == null || endX == null || startY == null) return;
        if (ModalRoute.of(context)?.settings.name == '/guide') return;

        final height = MediaQuery.of(context).size.height;
        if (startY < height - 150) return;

        final delta = endX - startX;
        final velocity = details.primaryVelocity ?? 0;
        if (delta.abs() < 24 && velocity.abs() < 200) return;

        final movement = velocity.abs() >= 200 ? velocity : delta;
        BottomMenu.requestSwitch(movement < 0 ? 1 : -1);
      },
      child: widget.child,
    );
  }
}
