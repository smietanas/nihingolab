import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../data/app_settings.dart';
import '../../data/kanji_library.dart';
import '../../models/kanji_entry.dart';
import '../../theme/app_theme.dart';
import '../../utils/kana_romaji.dart';
import '../../utils/kanji_examples.dart';

class KanjiDetailScreen extends StatelessWidget {
  const KanjiDetailScreen({super.key, required this.entry});

  final KanjiEntry entry;

  Future<void> _pinToList(BuildContext context) async {
    final library = KanjiLibrary.instance;
    if (library.lists.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Najpierw utwórz talię w panelu administratora.'),
        ),
      );
      return;
    }

    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.cream,
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Dodaj do talii',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: library.lists.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final list = library.lists[index];
                    return Material(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(16),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: AppColors.border),
                        ),
                        leading: const Icon(
                          Icons.push_pin_outlined,
                          color: AppColors.accent,
                        ),
                        title: Text(
                          list.name,
                          style: const TextStyle(
                            color: AppColors.accent,
                            fontSize: 15,
                          ),
                        ),
                        onTap: () => Navigator.of(sheetContext).pop(list.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (selected == null || !context.mounted) {
      return;
    }

    final added = library.add(
      (
        character: entry.character,
        meaning: entry.meaning,
        onyomi: entry.onyomi,
        kunyomi: entry.kunyomi,
        strokes: entry.strokes,
        examples: entry.examples,
        listId: selected,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          added
              ? 'Dodano ${entry.character} do talii.'
              : 'Ten kanji jest już w tej talii.',
        ),
      ),
    );
  }

  Widget _readingGroup(String label, List<String> values) {
    if (values.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label:',
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: [
              for (final reading in values)
                Builder(
                  builder: (context) {
                    final example = findExampleFor(entry, reading);
                    return ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 170),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: reading,
                                  style: const TextStyle(
                                    color: AppColors.accent,
                                    fontSize: 16,
                                  ),
                                ),
                                if (AppSettings.instance.showRomaji)
                                  TextSpan(
                                    text: ' ${toRomaji(reading)}',
                                    style: TextStyle(
                                      color: AppColors.text.withValues(
                                        alpha: 0.7,
                                      ),
                                      fontSize: 12.5,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            example == null
                                ? 'Brak przykładu'
                                : '${example.word}（${example.reading}）'
                                    ' — ${example.meaning}',
                            style: TextStyle(
                              color: AppColors.text.withValues(alpha: 0.7),
                              fontSize: 11.5,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  TextSpan _highlightedWord(String word, String character) {
    final normal = TextStyle(
      color: AppColors.accent,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    );
    final highlight = TextStyle(
      color: const Color(0xFF2E7D32),
      fontSize: 16,
      fontWeight: FontWeight.w800,
    );
    final index = word.indexOf(character);
    if (index < 0) {
      return TextSpan(text: word, style: normal);
    }
    return TextSpan(
      children: [
        TextSpan(text: word.substring(0, index), style: normal),
        TextSpan(text: character, style: highlight),
        TextSpan(
          text: word.substring(index + character.length),
          style: normal,
        ),
      ],
    );
  }

  TextSpan _highlightedReading(String reading) {
    final normal = TextStyle(
      color: AppColors.accent,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    );
    final highlight = TextStyle(
      color: const Color(0xFF2E7D32),
      fontSize: 16,
      fontWeight: FontWeight.w800,
    );
    final candidates = [...entry.onyomi, ...entry.kunyomi]
      ..sort((a, b) => b.length.compareTo(a.length));

    var found = -1;
    var match = '';
    for (final candidate in candidates) {
      final index = reading.indexOf(candidate);
      if (index >= 0) {
        found = index;
        match = candidate;
        break;
      }
    }
    if (found < 0) {
      found = 0;
      match = reading.isNotEmpty ? reading[0] : '';
    }

    return TextSpan(
      children: [
        TextSpan(text: reading.substring(0, found), style: normal),
        TextSpan(text: match, style: highlight),
        TextSpan(
          text: reading.substring(found + match.length),
          style: normal,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final examples = entry.examples;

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
                        'Szczegóły kanji',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _pinToList(context),
                      icon: const Icon(Icons.push_pin_outlined),
                      color: AppColors.accent,
                      tooltip: 'Dodaj do talii',
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        height: MediaQuery.sizeOf(context).height * 0.27,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.94),
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: AppColors.border),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.brown.withValues(alpha: 0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            entry.character,
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontSize: 170,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      _Section(
                        title: 'Tłumaczenie',
                        child: Text(
                          entry.meaning,
                          style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _Section(
                        title: 'Czytania',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _readingGroup('Onyomi', entry.onyomi),
                            _readingGroup('Kunyomi', entry.kunyomi),
                            if (entry.readings.isEmpty)
                              const Text(
                                'Brak czytań',
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontSize: 14,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _Section(
                        title: 'Przykłady wyrazów',
                        child: examples.isEmpty
                            ? const Text(
                                'Brak przykładów',
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontSize: 14,
                                ),
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (final example in examples)
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                _highlightedWord(
                                                  example.word,
                                                  entry.character,
                                                ),
                                                const TextSpan(text: '  '),
                                                _highlightedReading(
                                                  example.reading,
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          if (AppSettings.instance.showRomaji)
                                            Text(
                                              toRomaji(example.reading),
                                              style: TextStyle(
                                                color: AppColors.text.withValues(
                                                  alpha: 0.6,
                                                ),
                                                fontSize: 12,
                                              ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            example.meaning,
                                            style: const TextStyle(
                                              color: AppColors.text,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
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
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
