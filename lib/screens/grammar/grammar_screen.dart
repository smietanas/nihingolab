import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/search_field.dart';
import '../../components/responsive_grid.dart';
import '../../components/square_category_tile.dart';
import '../../data/grammar_sections.dart';
import 'grammar_section_screen.dart';
import 'grammar_topic_route.dart';

class GrammarScreen extends StatefulWidget {
  const GrammarScreen({super.key});

  @override
  State<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends State<GrammarScreen> {
  static const Color _accent = Color(0xFF8C5A2B);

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
    final sections = <GrammarSection>[];
    final topics = <GrammarTopic>[];
    for (final section in grammarSections) {
      final sectionMatches = section.title.toLowerCase().contains(query);
      for (final topic in section.topics) {
        if (sectionMatches || topic.label.toLowerCase().contains(query)) {
          topics.add(topic);
        }
      }
      if (sectionMatches) {
        sections.add(section);
      }
    }
    final showTopics = query.isNotEmpty;
    final hasResults = showTopics ? topics.isNotEmpty : sections.isNotEmpty;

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
                    const Expanded(
                      child: Text(
                        'Gramatyki',
                        style: TextStyle(
                          color: _accent,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 4),
                child: SearchField(
                  controller: _searchController,
                  hintText: 'Szukaj działu lub tematu...',
                  onChanged: (value) => setState(() => _query = value),
                  onClear: () => setState(() => _query = ''),
                ),
              ),
              Expanded(
                child: !hasResults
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
                            if (showTopics)
                              for (final topic in topics)
                                SquareCategoryTile(
                                  label: topic.label,
                                  icon: topic.icon,
                                  maxLines: 3,
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            buildGrammarTopicScreen(topic),
                                      ),
                                    );
                                  },
                                )
                            else
                              for (final section in sections)
                                SquareCategoryTile(
                                  label: section.title,
                                  icon: section.icon,
                                  maxLines: 3,
                                  onPressed: () {
                                    final topic = section.topics.length == 1
                                        ? section.topics.first
                                        : null;
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => topic != null
                                            ? buildGrammarTopicScreen(topic)
                                            : GrammarSectionScreen(
                                                section: section,
                                              ),
                                      ),
                                    );
                                  },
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
