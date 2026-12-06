import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/square_category_tile.dart';
import '../../theme/app_theme.dart';
import 'kanji_decks_screen.dart';
import 'kanji_levels_screen.dart';
import 'kanji_quiz_screen.dart';

class KanjiScreen extends StatelessWidget {
  const KanjiScreen({super.key});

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
                    const Expanded(
                      child: Text(
                        'Kanji',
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
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                  child: GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.9,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      SquareCategoryTile(
                        label: 'Kanji JLPT',
                        icon: Icons.school_outlined,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const KanjiLevelsScreen(),
                            ),
                          );
                        },
                      ),
                      SquareCategoryTile(
                        label: 'Moje talie',
                        icon: Icons.folder_open_outlined,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const KanjiDecksScreen(),
                            ),
                          );
                        },
                      ),
                      SquareCategoryTile(
                        label: 'Odgadnij',
                        icon: Icons.quiz_rounded,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const KanjiQuizScreen(),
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
