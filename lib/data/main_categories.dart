import 'package:flutter/material.dart';

import '../data/pin_library.dart';
import '../data/kana.dart';
import '../screens/flashcards_screen.dart';
import '../screens/general/general_screen.dart';
import '../screens/grammar/grammar_screen.dart';

import '../screens/kana/kana_text_exercise_screen.dart';
import '../screens/kana/kana_menu_screen.dart';
import '../screens/kana/kana_words_exercise_screen.dart';
import '../screens/kanji/kanji_quiz_screen.dart';
import '../screens/kanji/kanji_screen.dart';
import '../screens/listening/listening_screen.dart';
import '../screens/numbers/numbers_screen.dart';
import '../screens/practice/grammar_guess_screen.dart';
import '../screens/practice/burza_quiz_screen.dart';
import '../screens/practice/questions_screen.dart';
import '../screens/practice/sentences_screen.dart';
import '../screens/practice/verb_form_guess_screen.dart';
import '../screens/quick_review_screen.dart';

typedef MainCategory = ({
  String label,
  IconData icon,
  Widget Function() screen,
  Widget Function()? back,
});

final List<MainCategory> learningCategories = <MainCategory>[
  (
    label: 'Ogólne',
    icon: Icons.menu_book_rounded,
    screen: () => const GeneralScreen(),
    back: null,
  ),
  (
    label: 'Liczbowe',
    icon: Icons.numbers_rounded,
    screen: () => const NumbersScreen(),
    back: null,
  ),
  (
    label: 'Gramatyki',
    icon: Icons.text_fields_rounded,
    screen: () => const GrammarScreen(),
    back: null,
  ),
  (
    label: 'Hiragana Katakana',
    icon: Icons.brush_rounded,
    screen: () => const KanaMenuScreen(),
    back: () => const Text(
      'あ い う え お\nア イ ウ エ オ',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFF7B1FA2),
        fontSize: 12.5,
        fontWeight: FontWeight.w800,
        height: 1.5,
      ),
    ),
  ),
  (
    label: 'Kanji',
    icon: Icons.font_download_rounded,
    screen: () => const KanjiScreen(),
    back: () => const Text(
      '日本語　漢字\n学生　先生',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFF7B1FA2),
        fontSize: 12.5,
        fontWeight: FontWeight.w800,
        height: 1.5,
      ),
    ),
  ),
];

final List<MainCategory> practiceCategories = <MainCategory>[
  (
    label: 'Burza',
    icon: Icons.flash_on_rounded,
    screen: () => const BurzaQuizScreen(),
    back: null,
  ),
  (
    label: 'Zdania',
    icon: Icons.brush_rounded,
    screen: () => const SentencesScreen(),
    back: null,
  ),
  (
    label: 'Pytania',
    icon: Icons.translate_rounded,
    screen: () => const QuestionsScreen(),
    back: null,
  ),
  (
    label: 'Odgadnij ze słuchu',
    icon: Icons.hearing_rounded,
    screen: () => const ListeningScreen(),
    back: null,
  ),
  (
    label: 'Odgadnij gramatyki',
    icon: Icons.psychology_rounded,
    screen: () => const GrammarGuessMenuScreen(),
    back: null,
  ),
  (
    label: 'Zgadnij formę czasownika',
    icon: Icons.edit_note_rounded,
    screen: () => const VerbFormGuessScreen(),
    back: null,
  ),
  (
    label: 'Fiszki',
    icon: Icons.auto_stories_rounded,
    screen: () => const FlashcardsScreen(),
    back: null,
  ),
  (
    label: 'Hiragana alfabet',
    icon: Icons.keyboard_rounded,
    screen: () =>
        KanaTextExerciseScreen(title: 'Hiragana', groups: hiraganaGroups),
    back: null,
  ),
  (
    label: 'Katakana alfabet',
    icon: Icons.keyboard_rounded,
    screen: () =>
        KanaTextExerciseScreen(title: 'Katakana', groups: katakanaGroups),
    back: null,
  ),
  (
    label: 'Hiragana katakana słówka',
    icon: Icons.games_rounded,
    screen: () => const KanaWordsExerciseScreen(),
    back: null,
  ),
  (
    label: 'Odgadnij kanji',
    icon: Icons.emoji_events_rounded,
    screen: () => const KanjiQuizScreen(),
    back: null,
  ),
  (
    label: 'Szybka powtórka',
    icon: Icons.bolt_rounded,
    screen: () => const QuickReviewScreen(),
    back: () => AnimatedBuilder(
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
  ),
];

List<MainCategory> get allCategories => [
  ...learningCategories,
  ...practiceCategories,
];
