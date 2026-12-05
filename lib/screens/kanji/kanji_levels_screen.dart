import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/search_field.dart';
import '../../components/square_category_tile.dart';
import '../../data/kanji_catalog.dart';
import '../../models/kanji_entry.dart';
import '../../theme/app_theme.dart';
import '../../utils/kana_romaji.dart';
import 'kanji_deck_screen.dart';
import 'kanji_detail_screen.dart';

class KanjiLevelsScreen extends StatefulWidget {
  const KanjiLevelsScreen({super.key});

  @override
  State<KanjiLevelsScreen> createState() => _KanjiLevelsScreenState();
}

class _KanjiLevelsScreenState extends State<KanjiLevelsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  List<({KanjiEntry entry, String title})> get _results {
    final query = _query.toLowerCase().trim();
    if (query.isEmpty) {
      return const <({KanjiEntry entry, String title})>[];
    }

    final results = <({KanjiEntry entry, String title})>[];
    for (final level in kanjiCatalog) {
      for (final entry in level.entries) {
        final values = <String>[
          entry.character,
          entry.meaning,
          ...entry.readings,
          ...entry.readings.map(toRomaji),
        ];
        if (values.any((value) => value.toLowerCase().contains(query))) {
          results.add((entry: entry, title: level.title));
        }
      }
    }
    return results;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(KanjiEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KanjiDetailScreen(entry: entry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.cream, AppColors.creamDark],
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
                      color: AppColors.accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        'Kanji JLPT',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                child: SearchField(
                  controller: _searchController,
                  hintText: 'Szukaj kanji, czytania lub znaczenia...',
                  onChanged: (value) => setState(() => _query = value),
                  onClear: () => setState(() => _query = ''),
                ),
              ),
              Expanded(
                child: _query.trim().isEmpty
                    ? SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                        child: GridView.count(
                          crossAxisCount: 3,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.9,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            for (final level in kanjiCatalog)
                              SquareCategoryTile(
                                label: level.title,
                                icon: Icons.auto_stories_outlined,
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => KanjiDeckScreen(
                                        title: level.title,
                                        hardcodedEntries: level.entries,
                                      ),
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
                      )
                    : results.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            'Brak kanji pasujących do "$_query".',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                        itemCount: results.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),
                        itemBuilder: (context, index) {
                          final result = results[index];
                          return Material(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(20),
                            elevation: 2,
                            shadowColor: Colors.brown.withValues(alpha: 0.15),
                            child: InkWell(
                              onTap: () => _openDetail(result.entry),
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        result.entry.character,
                                        style: const TextStyle(
                                          color: AppColors.accent,
                                          fontSize: 38,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      result.entry.meaning,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: AppColors.text,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      result.title,
                                      style: TextStyle(
                                        color: AppColors.text.withValues(
                                          alpha: 0.6,
                                        ),
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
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
