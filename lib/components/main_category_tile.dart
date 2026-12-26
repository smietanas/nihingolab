import 'package:flutter/material.dart';

import '../components/flip_category_tile.dart';
import '../components/square_category_tile.dart';
import '../data/main_categories.dart';

class MainCategoryTile extends StatelessWidget {
  const MainCategoryTile({super.key, required this.category});

  final MainCategory category;

  @override
  Widget build(BuildContext context) {
    void onPressed() {
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => category.screen()));
    }

    final back = category.back?.call();
    if (back != null) {
      return FlipCategoryTile(
        label: category.label,
        icon: category.icon,
        back: back,
        onPressed: onPressed,
      );
    }

    return SquareCategoryTile(
      label: category.label,
      icon: category.icon,
      onPressed: onPressed,
    );
  }
}
