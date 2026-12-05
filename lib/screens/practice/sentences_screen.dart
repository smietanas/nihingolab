import 'package:flutter/material.dart';

import '../../data/sentences_library.dart';
import 'translation_practice_screen.dart';

class SentencesScreen extends StatelessWidget {
  const SentencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final library = SentencesLibrary.instance;

    return AnimatedBuilder(
      animation: library,
      builder: (context, _) => TranslationPracticeScreen(
        title: 'Zdania',
        items: library.items,
        enableMicrophone: true,
        emptyMessage:
            'Brak zdań. Dodaj pierwsze zdanie albo zaimportuj listę z pliku.',
      ),
    );
  }
}
