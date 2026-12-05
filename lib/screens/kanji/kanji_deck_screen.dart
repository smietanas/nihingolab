import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/search_field.dart';
import '../../data/kanji_library.dart';
import '../../models/kanji_entry.dart';
import '../../theme/app_theme.dart';
import 'kanji_detail_screen.dart';

class KanjiDeckScreen extends StatefulWidget {
  const KanjiDeckScreen({
    super.key,
    required this.title,
    this.listId,
    this.hardcodedEntries,
  });

  final String title;
  final String? listId;
  final List<KanjiEntry>? hardcodedEntries;

  @override
  State<KanjiDeckScreen> createState() => _KanjiDeckScreenState();
}

class _KanjiDeckScreenState extends State<KanjiDeckScreen> {
  final KanjiLibrary _library = KanjiLibrary.instance;
  final TextEditingController _searchController = TextEditingController();

  String _query = '';

  List<KanjiEntry> _entries() {
    final hardcoded = widget.hardcodedEntries;
    if (hardcoded != null) {
      return hardcoded;
    }
    final listId = widget.listId;
    if (listId == null) {
      return const <KanjiEntry>[];
    }
    return _library.entriesIn(listId);
  }

  List<KanjiEntry> get _visibleEntries {
    final entries = _entries();
    final query = _query.toLowerCase().trim();
    if (query.isEmpty) {
      return entries;
    }
    return entries.where((entry) {
      return entry.character.toLowerCase().contains(query) ||
          entry.meaning.toLowerCase().contains(query);
    }).toList();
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
                    Expanded(
                      child: Text(
                        widget.title,
                        style: const TextStyle(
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
                  hintText: 'Szukaj kanji lub tłumaczenia...',
                  onChanged: (value) => setState(() => _query = value),
                  onClear: () => setState(() => _query = ''),
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _library,
                  builder: (context, _) {
                    final entries = _visibleEntries;
                    if (entries.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            _query.isEmpty
                                ? 'Ta talia nie ma jeszcze kanji.'
                                : 'Brak kanji pasujących do "$_query".',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    }
                    return _buildGrid(entries);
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

  Widget _buildGrid(List<KanjiEntry> entries) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      itemCount: entries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final entry = entries[index];
        return Material(
          color: Colors.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(20),
          elevation: 2,
          shadowColor: Colors.brown.withValues(alpha: 0.15),
          child: InkWell(
            onTap: () => _openDetail(entry),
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
                      entry.character,
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    entry.meaning,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
