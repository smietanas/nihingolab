import 'package:flutter/material.dart';

import '../components/bottom_menu.dart';
import '../components/main_category_tile.dart';
import '../components/responsive_grid.dart';
import '../components/search_field.dart';
import '../components/update_gate.dart';
import '../data/main_categories.dart';
import 'category_group_screen.dart';
import 'welcome_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _green = Color(0xFF2E7D32);

  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _searchVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UpdateGate.requestCheck();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _searchVisible = !_searchVisible;
      if (!_searchVisible) {
        _query = '';
        _searchController.clear();
      }
    });
  }

  void _openGroup({
    required String title,
    required String description,
    required List<MainCategory> categories,
    required Color color,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryGroupScreen(
          title: title,
          description: description,
          categories: categories,
          color: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.toLowerCase();
    final results = allCategories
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
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const WelcomeScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: _toggleSearch,
                      icon: Icon(
                        _searchVisible
                            ? Icons.close_rounded
                            : Icons.search_rounded,
                      ),
                      color: _accent,
                      tooltip: _searchVisible ? 'Ukryj wyszukiwanie' : 'Szukaj',
                    ),
                  ],
                ),
              ),
              if (_searchVisible)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 4),
                  child: SearchField(
                    controller: _searchController,
                    hintText: 'Szukaj kategorii...',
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
                              child: _searchGrid(results),
                            )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _groupCard(
                              title: 'Nauka',
                              description:
                                  'Tutaj nauczysz się wszystkich partykuł, '
                                  'rzeczy związanych z liczbami, '
                                  'klasyfikatorami, różnych gramatyk '
                                  'oraz znaków hiragany, katakany i Kanji.',
                              icon: Icons.school_rounded,
                              color: _accent,
                              onPressed: () => _openGroup(
                                title: 'Nauka',
                                description: 'Wybierz dział, którego chcesz się nauczyć.',
                                categories: learningCategories,
                                color: _accent,
                              ),
                            ),
                            const SizedBox(height: 18),
                            _groupCard(
                              title: 'Ćwiczenia',
                              description:
                                  'Tutaj przećwiczysz zdania, pytania, '
                                  'gramatyki, jak również hiraganę '
                                  'i katakanę.',
                              icon: Icons.fitness_center_rounded,
                              color: _green,
                              onPressed: () => _openGroup(
                                title: 'Ćwiczenia',
                                description:
                                    'Wybierz ćwiczenie, które chcesz wykonać.',
                                categories: practiceCategories,
                                color: _green,
                              ),
                            ),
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

  Widget _groupCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.white.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(26),
      elevation: 3,
      shadowColor: color.withValues(alpha: 0.2),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(26),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: color,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        color: Color(0xFF5C4632),
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right_rounded, color: color, size: 26),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchGrid(List<MainCategory> categories) {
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
            for (final category in categories)
              MainCategoryTile(category: category),
          ],
        );
      },
    );
  }
}
