import 'package:flutter/material.dart';

import '../components/bottom_menu.dart';
import '../components/main_category_tile.dart';
import '../components/responsive_grid.dart';
import '../components/search_field.dart';
import '../data/main_categories.dart';

class CategoryGroupScreen extends StatefulWidget {
  const CategoryGroupScreen({
    super.key,
    required this.title,
    required this.description,
    required this.categories,
    required this.color,
  });

  final String title;
  final String description;
  final List<MainCategory> categories;
  final Color color;

  @override
  State<CategoryGroupScreen> createState() => _CategoryGroupScreenState();
}

class _CategoryGroupScreenState extends State<CategoryGroupScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.toLowerCase();
    final results = widget.categories
        .where((category) => category.label.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF4),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBF4), Color(0xFFF3E2C6)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 24, 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: widget.color,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          color: widget.color,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
                child: Text(
                  widget.description,
                  style: const TextStyle(
                    color: Color(0xFF5C4632),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                child: SearchField(
                  controller: _searchController,
                  hintText: 'Szukaj w ${widget.title.toLowerCase()}...',
                  onChanged: (value) => setState(() => _query = value),
                  onClear: () => setState(() => _query = ''),
                ),
              ),
              Expanded(
                child: query.isNotEmpty
                    ? results.isEmpty
                          ? const Center(
                              child: Text(
                                'Brak pasujących kategorii',
                                style: TextStyle(
                                  color: Color(0xFF5C4632),
                                  fontSize: 15,
                                ),
                              ),
                            )
                          : SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                              child: _grid(results),
                            )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (
                              var start = 0;
                              start < widget.categories.length;
                              start += 3
                            ) ...[
                              if (start > 0) _divider(),
                              _grid(
                                widget.categories.skip(start).take(3).toList(),
                                padToThree:
                                    start + 3 >= widget.categories.length,
                              ),
                            ],
                          ],
                        ),
                      ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _grid(List<MainCategory> items, {bool padToThree = false}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = categoryGridColumns(constraints.maxWidth);
        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1,
          children: [
            for (final category in items) MainCategoryTile(category: category),
            if (padToThree)
              for (var index = items.length; index < columns; index++)
                const SizedBox.shrink(),
          ],
        );
      },
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.color.withValues(alpha: 0.05),
                    widget.color.withValues(alpha: 0.3),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: Color(0xFFC0392B),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.color.withValues(alpha: 0.3),
                    widget.color.withValues(alpha: 0.05),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
