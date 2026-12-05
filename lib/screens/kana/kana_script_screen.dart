import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/square_category_tile.dart';
import '../../data/kana.dart';
import 'kana_chart_screen.dart';
import 'kana_mic_exercise_screen.dart';
import 'kana_text_exercise_screen.dart';

class KanaScriptScreen extends StatelessWidget {
  const KanaScriptScreen({
    super.key,
    required this.title,
    required this.groups,
  });

  final String title;
  final List<KanaGroup> groups;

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
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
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
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 16,
                  ),
                  child: GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1,
                    children: [
                      SquareCategoryTile(
                        label: 'Znaki',
                        icon: Icons.grid_view_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => KanaChartScreen(
                              title: title,
                              groups: groups,
                            ),
                          ),
                        ),
                      ),
                      SquareCategoryTile(
                        label: 'Ćwiczenie tekst',
                        icon: Icons.keyboard_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => KanaTextExerciseScreen(
                              title: title,
                              groups: groups,
                            ),
                          ),
                        ),
                      ),
                      SquareCategoryTile(
                        label: 'Ćwiczenie mikrofon',
                        icon: Icons.mic_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => KanaMicExerciseScreen(
                              title: title,
                              groups: groups,
                            ),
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
