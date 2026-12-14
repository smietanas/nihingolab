import 'package:flutter/material.dart';

import '../components/bottom_menu.dart';
import '../components/flip_category_tile.dart';
import '../components/update_gate.dart';
import '../components/search_field.dart';
import '../components/responsive_grid.dart';
import '../components/square_category_tile.dart';
import '../data/pin_library.dart';
import 'kanji/kanji_screen.dart';
import 'flashcards_screen.dart';
import 'general/general_screen.dart';
import 'grammar/grammar_screen.dart';
import 'kana/kana_menu_screen.dart';
import 'listening/listening_screen.dart';
import 'numbers/numbers_screen.dart';
import 'practice/grammar_guess_screen.dart';
import 'practice/questions_screen.dart';
import 'quick_review_screen.dart';
import 'practice/sentences_screen.dart';
import 'practice/verb_form_guess_screen.dart';
import 'welcome_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const Color _accent = Color(0xFF8C5A2B);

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

  List<({String label, IconData icon, Widget Function() screen})> get _tiles =>
      [
        (
          label: 'Ogólne',
          icon: Icons.menu_book_rounded,
          screen: () => const GeneralScreen(),
        ),
        (
          label: 'Liczbowe',
          icon: Icons.numbers_rounded,
          screen: () => const NumbersScreen(),
        ),
        (
          label: 'Gramatyki',
          icon: Icons.text_fields_rounded,
          screen: () => const GrammarScreen(),
        ),
        (
          label: 'Zdania',
          icon: Icons.brush_rounded,
          screen: () => const SentencesScreen(),
        ),
        (
          label: 'Pytania',
          icon: Icons.translate_rounded,
          screen: () => const QuestionsScreen(),
        ),
        (
          label: 'Odgadnij ze słuchu',
          icon: Icons.hearing_rounded,
          screen: () => const ListeningScreen(),
        ),
        (
          label: 'Odgadnij gramatyki',
          icon: Icons.psychology_rounded,
          screen: () => const GrammarGuessMenuScreen(),
        ),
        (
          label: 'Zgadnij formę czasownika',
          icon: Icons.edit_note_rounded,
          screen: () => const VerbFormGuessScreen(),
        ),
        (
          label: 'Fiszki',
          icon: Icons.auto_stories_rounded,
          screen: () => const FlashcardsScreen(),
        ),
        (
          label: 'Hiragana Katakana',
          icon: Icons.brush_rounded,
          screen: () => const KanaMenuScreen(),
        ),
        (
          label: 'Kanji',
          icon: Icons.font_download_rounded,
          screen: () => const KanjiScreen(),
        ),
        (
          label: 'Szybka powtórka',
          icon: Icons.bolt_rounded,
          screen: () => const QuickReviewScreen(),
        ),
      ];

  Widget _tileWidget(
    ({String label, IconData icon, Widget Function() screen}) tile,
  ) {
    void onPressed() {
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => tile.screen()));
    }

    final back = switch (tile.label) {
      'Hiragana Katakana' => const Text(
        'あ い う え お\nア イ ウ エ オ',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xFF7B1FA2),
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          height: 1.5,
        ),
      ),
      'Kanji' => const Text(
        '日本語　漢字\n学生　先生',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xFF7B1FA2),
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          height: 1.5,
        ),
      ),
      'Szybka powtórka' => AnimatedBuilder(
        animation: PinLibrary.instance,
        builder: (context, _) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Podpiętych kategorii\ndo powtórki:',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF5C4632),
                  fontSize: 11,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${PinLibrary.instance.items.length}',
                style: const TextStyle(
                  color: Color(0xFF7B1FA2),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          );
        },
      ),
      _ => null,
    };

    if (back != null) {
      return FlipCategoryTile(
        label: tile.label,
        icon: tile.icon,
        back: back,
        onPressed: onPressed,
      );
    }

    return SquareCategoryTile(
      label: tile.label,
      icon: tile.icon,
      onPressed: onPressed,
    );
  }

  Widget _grid(
    List<({String label, IconData icon, Widget Function() screen})> tiles, {
    bool padToThree = false,
  }) {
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
            for (final tile in tiles) _tileWidget(tile),
            if (padToThree)
              for (var index = tiles.length; index < columns; index++)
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
                    _accent.withValues(alpha: 0.05),
                    _accent.withValues(alpha: 0.3),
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
                    _accent.withValues(alpha: 0.3),
                    _accent.withValues(alpha: 0.05),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.toLowerCase();
    final tiles = _tiles
        .where((tile) => tile.label.toLowerCase().contains(query))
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
                child: query.isEmpty
                    ? SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _grid(_tiles.sublist(0, 3)),
                            _divider(),
                            _grid(_tiles.sublist(3, 9)),
                            _divider(),
                            _grid(_tiles.sublist(9, 12)),
                          ],
                        ),
                      )
                    : tiles.isEmpty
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
                        child: _grid(tiles),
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
