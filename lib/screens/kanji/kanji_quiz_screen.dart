import 'dart:math';

import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../data/kanji_catalog.dart';
import '../../data/kanji_library.dart';
import '../../models/kanji_entry.dart';
import '../../theme/app_theme.dart';

class KanjiQuizScreen extends StatefulWidget {
  const KanjiQuizScreen({super.key});

  @override
  State<KanjiQuizScreen> createState() => _KanjiQuizScreenState();
}

class _KanjiQuizScreenState extends State<KanjiQuizScreen> {
  final _random = Random();
  String _source = 'n5';
  KanjiEntry? _entry;
  List<String> _options = const <String>[];
  String? _selected;

  List<KanjiEntry> get _pool {
    if (_source == 'n5') return kanjiCatalog[0].entries;
    if (_source == 'n4') return kanjiCatalog[1].entries;
    if (_source == 'basic300') return kanjiCatalog[2].entries;
    final listId = _source.substring(5);
    return KanjiLibrary.instance.entriesIn(listId);
  }

  List<KanjiEntry> get _allEntries => <KanjiEntry>[
    ...kanjiCatalog.expand((level) => level.entries),
    ...KanjiLibrary.instance.entries,
  ];

  @override
  void initState() {
    super.initState();
    _next();
  }

  void _next() {
    final pool = _pool;
    if (pool.isEmpty) {
      setState(() {
        _entry = null;
        _options = const <String>[];
        _selected = null;
      });
      return;
    }

    final entry = pool[_random.nextInt(pool.length)];
    final distractors = <String>[];
    final candidates = _allEntries
        .where(
          (item) =>
              item.meaning.trim().toLowerCase() !=
              entry.meaning.trim().toLowerCase(),
        )
        .toList();
    candidates.shuffle(_random);

    for (final candidate in candidates) {
      if (distractors.length >= 3) break;
      final meaning = candidate.meaning.trim();
      if (meaning.isNotEmpty && !distractors.contains(meaning)) {
        distractors.add(meaning);
      }
    }

    final options = <String>[entry.meaning.trim(), ...distractors];
    options.shuffle(_random);

    setState(() {
      _entry = entry;
      _options = List<String>.unmodifiable(options);
      _selected = null;
    });
  }

  void _changeSource(String? value) {
    if (value == null) return;
    setState(() => _source = value);
    _next();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.cream),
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
                        'Odgadnij kanji',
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
              Expanded(
                child: AnimatedBuilder(
                  animation: KanjiLibrary.instance,
                  builder: (context, _) {
                    final entry = _entry;
                    if (entry == null) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            'Brak kanji w wybranym zestawie.\n'
                            'Dodaj znaki do własnej talii '
                            'lub wybierz N5/N4/Podstawowe 300.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _sourcePicker(),
                          const SizedBox(height: 16),
                          _characterCard(entry),
                          const SizedBox(height: 16),
                          const Text(
                            'Co znaczy ten znak?',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          for (final option in _options)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _option(option, entry),
                            ),
                          if (_selected != null) ...[
                            const SizedBox(height: 8),
                            _answerCard(entry),
                          ],
                          const SizedBox(height: 14),
                          FilledButton.icon(
                            onPressed: _next,
                            icon: const Icon(Icons.shuffle_rounded),
                            label: const Text('Losuj następne'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.accent,
                              foregroundColor: Colors.white,
                              minimumSize: const Size.fromHeight(52),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ],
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

  Widget _sourcePicker() {
    final lists = KanjiLibrary.instance.lists;
    return DropdownButtonFormField<String>(
      initialValue: _source,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: 'Zestaw',
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.9),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      items: [
        const DropdownMenuItem(value: 'n5', child: Text('Kanji N5')),
        const DropdownMenuItem(value: 'n4', child: Text('Kanji N4')),
        const DropdownMenuItem(
          value: 'basic300',
          child: Text('Podstawowe 300'),
        ),
        for (final list in lists)
          DropdownMenuItem(
            value: 'list:${list.id}',
            child: Text('Moja talia: ${list.name}'),
          ),
      ],
      onChanged: _changeSource,
    );
  }

  Widget _characterCard(KanjiEntry entry) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            entry.character,
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 88,
              fontWeight: FontWeight.w600,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${entry.strokes} kresek',
            style: const TextStyle(color: AppColors.text, fontSize: 12.5),
          ),
        ],
      ),
    );
  }

  Widget _option(String option, KanjiEntry entry) {
    final picked = _selected == option;
    final correct = option == entry.meaning.trim();
    final revealed = _selected != null;
    final color = revealed && correct
        ? Colors.green
        : revealed && picked
        ? Colors.redAccent
        : AppColors.accent;

    return OutlinedButton(
      onPressed: revealed ? null : () => setState(() => _selected = option),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withValues(alpha: 0.6)),
        backgroundColor: revealed && correct
            ? Colors.green.withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.9),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
      ),
      child: Text(option),
    );
  }

  Widget _exampleText(
    String word,
    String character,
    String reading,
    String meaning,
    List<String> readings,
  ) {
    final spans = <TextSpan>[];
    if (character.isNotEmpty && word.contains(character)) {
      final parts = word.split(character);
      for (var index = 0; index < parts.length; index++) {
        spans.add(TextSpan(text: parts[index]));
        if (index < parts.length - 1) {
          spans.add(
            TextSpan(
              text: character,
              style: const TextStyle(
                color: Color(0xFF7B1FA2),
                fontWeight: FontWeight.w800,
              ),
            ),
          );
        }
      }
    } else {
      spans.add(TextSpan(text: word));
    }

    final normalizedReading = _toHiragana(reading);
    final matchedReading = readings
        .map(_toHiragana)
        .where((item) => item.isNotEmpty && normalizedReading.contains(item))
        .toList();

    spans.add(const TextSpan(text: ' ('));
    if (matchedReading.isNotEmpty) {
      final segment = matchedReading.first;
      final start = normalizedReading.indexOf(segment);
      spans.add(TextSpan(text: reading.substring(0, start)));
      spans.add(
        TextSpan(
          text: reading.substring(start, start + segment.length),
          style: const TextStyle(
            color: Color(0xFF7B1FA2),
            fontWeight: FontWeight.w800,
          ),
        ),
      );
      spans.add(TextSpan(text: reading.substring(start + segment.length)));
    } else if (word.length == 1) {
      spans.add(
        TextSpan(
          text: reading,
          style: const TextStyle(
            color: Color(0xFF7B1FA2),
            fontWeight: FontWeight.w800,
          ),
        ),
      );
    } else {
      spans.add(TextSpan(text: reading));
    }
    spans.add(TextSpan(text: ') – $meaning'));

    return Text.rich(
      TextSpan(
        style: const TextStyle(
          color: AppColors.text,
          fontSize: 13,
          height: 1.4,
        ),
        children: spans,
      ),
    );
  }

  String _toHiragana(String text) {
    final buffer = StringBuffer();
    for (final unit in text.codeUnits) {
      if (unit >= 0x30A1 && unit <= 0x30F6) {
        buffer.writeCharCode(unit - 0x60);
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }

  Widget _answerCard(KanjiEntry entry) {
    final correct = _selected == entry.meaning.trim();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: correct ? Colors.green : Colors.redAccent,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            correct ? 'Poprawnie!' : 'Nie tym razem',
            style: TextStyle(
              color: correct ? Colors.green : Colors.redAccent,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${entry.character} – ${entry.meaning}',
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Czytania: ${entry.readings.join(' · ')}',
            style: const TextStyle(color: AppColors.text, fontSize: 13.5),
          ),
          Text(
            'Liczba kresek: ${entry.strokes}',
            style: const TextStyle(color: AppColors.text, fontSize: 13.5),
          ),
          for (final example in entry.examples.take(2)) ...[
            const SizedBox(height: 6),
            _exampleText(
              example.word,
              entry.character,
              example.reading,
              example.meaning,
              entry.readings,
            ),
          ],
        ],
      ),
    );
  }
}
