import 'package:flutter/material.dart';

import '../../data/questions_library.dart';
import 'translation_practice_screen.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final library = QuestionsLibrary.instance;

    return AnimatedBuilder(
      animation: library,
      builder: (context, _) => TranslationPracticeScreen(
        title: 'Pytania',
        items: library.items,
        emptyMessage:
            'Brak pytań. Dodaj pierwsze pytanie albo zaimportuj listę z pliku.',
      ),
    );
  }
}
