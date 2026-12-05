import 'package:flutter/material.dart';

int categoryGridColumns(double width) {
  final columns = (width / 170).round();
  if (columns < 3) return 3;
  if (columns > 7) return 7;
  return columns;
}

class ResponsiveCategoryGrid extends StatelessWidget {
  const ResponsiveCategoryGrid({
    super.key,
    required this.children,
    this.shrinkWrap = true,
    this.physics,
    this.mainAxisSpacing = 16,
    this.crossAxisSpacing = 16,
    this.childAspectRatio = 1,
  });

  final List<Widget> children;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => GridView.count(
        crossAxisCount: categoryGridColumns(constraints.maxWidth),
        shrinkWrap: shrinkWrap,
        physics: physics,
        mainAxisSpacing: mainAxisSpacing,
        crossAxisSpacing: crossAxisSpacing,
        childAspectRatio: childAspectRatio,
        children: children,
      ),
    );
  }
}
