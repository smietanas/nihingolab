import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/responsive_grid.dart';
import '../../components/square_category_tile.dart';
import '../../data/kana.dart';
import 'kana_script_screen.dart';
import 'kana_words_exercise_screen.dart';

class KanaMenuScreen extends StatelessWidget {
  const KanaMenuScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);

  @override
  Widget build(BuildContext context) {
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
                        'Hiragana / Katakana',
                        style: TextStyle(
                          color: _accent,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 16,
                  ),
                  child: ResponsiveCategoryGrid(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1,
                    children: [
                      SquareCategoryTile(
                        label: 'Hiragana',
                        icon: Icons.translate_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => KanaScriptScreen(
                              title: 'Hiragana',
                              groups: hiraganaGroups,
                            ),
                          ),
                        ),
                      ),
                      SquareCategoryTile(
                        label: 'Katakana',
                        icon: Icons.abc_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => KanaScriptScreen(
                              title: 'Katakana',
                              groups: katakanaGroups,
                            ),
                          ),
                        ),
                      ),
                      SquareCategoryTile(
                        label: 'Ćwiczenia',
                        icon: Icons.games_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const KanaWordsExerciseScreen(),
                          ),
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
