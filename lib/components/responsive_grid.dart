import 'package:flutter/material.dart';

int categoryGridColumns(double width) {
  final columns = (width / 170).round();
  if (columns < 3) return 3;
  if (columns > 7) return 7;
  return columns;
}

class CenteredCategoryGrid extends StatelessWidget {
  const CenteredCategoryGrid({
    super.key,
    required this.children,
    this.mainAxisSpacing = 16,
    this.crossAxisSpacing = 16,
  });

  final List<Widget> children;
  final double mainAxisSpacing;
  final double crossAxisSpacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (children.isEmpty) return const SizedBox.shrink();
        final columns = categoryGridColumns(constraints.maxWidth)
            .clamp(1, children.length);
        final width =
            (constraints.maxWidth - crossAxisSpacing * (columns - 1)) / columns;
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: crossAxisSpacing,
          runSpacing: mainAxisSpacing,
          children: [
            for (final child in children)
              SizedBox(width: width, height: width, child: child),
          ],
        );
      },
    );
  }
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
