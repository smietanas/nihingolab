import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/search_field.dart';
import '../../components/responsive_grid.dart';
import '../../components/square_category_tile.dart';
import '../../data/grammar_sections.dart';
import 'grammar_topic_route.dart';

class GrammarSectionScreen extends StatefulWidget {
  const GrammarSectionScreen({super.key, required this.section});

  final GrammarSection section;

  @override
  State<GrammarSectionScreen> createState() => _GrammarSectionScreenState();
}

class _GrammarSectionScreenState extends State<GrammarSectionScreen> {
  static const Color _accent = Color(0xFF8C5A2B);

  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _searchVisible = false;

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

  void _openTopic(GrammarTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => buildGrammarTopicScreen(topic)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.toLowerCase();
    final topics = widget.section.topics
        .where((topic) => topic.label.toLowerCase().contains(query))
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
                padding: const EdgeInsets.fromLTRB(8, 8, 24, 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.section.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _toggleSearch,
                      icon: Icon(
                        _searchVisible
                            ? Icons.close_rounded
                            : Icons.search_rounded,
                      ),
                      color: _accent,
                      tooltip: _searchVisible
                          ? 'Ukryj wyszukiwanie'
                          : 'Szukaj',
                    ),
                  ],
                ),
              ),
              if (_searchVisible)
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 4),
                  child: SearchField(
                    controller: _searchController,
                    hintText: 'Szukaj tematu...',
                    onChanged: (value) => setState(() => _query = value),
                    onClear: () => setState(() => _query = ''),
                  ),
                ),
              Expanded(
                child: topics.isEmpty
                    ? const Center(
                        child: Text(
                          'Brak pasujących tematów',
                          style: TextStyle(
                            color: Color(0xFF5C4632),
                            fontSize: 15,
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 12,
                        ),
                        child: ResponsiveCategoryGrid(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1,
                          children: [
                            for (final topic in topics)
                              SquareCategoryTile(
                                label: topic.label,
                                icon: topic.icon,
                                maxLines: 3,
                                onPressed: () => _openTopic(topic),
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
}
