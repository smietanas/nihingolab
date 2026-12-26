// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nihingolab/components/bottom_menu.dart';
import 'package:nihingolab/components/expandable_info_button.dart';
import 'package:nihingolab/components/flip_category_tile.dart';
import 'package:nihingolab/components/square_category_tile.dart';
import 'package:nihingolab/data/app_settings.dart';
import 'package:nihingolab/data/default_examples.dart';
import 'package:nihingolab/data/default_flashcard_decks.dart';
import 'package:nihingolab/data/default_pairs.dart';
import 'package:nihingolab/data/default_verb_forms.dart';
import 'package:nihingolab/data/examples_library.dart';
import 'package:nihingolab/data/flashcard_library.dart';
import 'package:nihingolab/data/sm2.dart';
import 'package:nihingolab/data/grammar_guess_library.dart';
import 'package:nihingolab/data/kanji_library.dart';
import 'package:nihingolab/data/kanji_n4.dart';
import 'package:nihingolab/data/kanji_basic300.dart';
import 'package:nihingolab/data/kanji_catalog.dart';
import 'package:nihingolab/data/kanji_n5.dart';
import 'package:nihingolab/data/lesson_catalog.dart';
import 'package:nihingolab/data/listening_library.dart';
import 'package:nihingolab/data/pin_library.dart';
import 'package:nihingolab/data/questions_library.dart';
import 'package:nihingolab/data/remote_list.dart';
import 'package:nihingolab/data/remote_list_catalog.dart';
import 'package:nihingolab/data/sentences_library.dart';
import 'package:nihingolab/data/verb_forms_library.dart';
import 'package:nihingolab/main.dart';
import 'package:nihingolab/models/flashcard.dart';
import 'package:nihingolab/models/kanji_entry.dart';
import 'package:nihingolab/models/lesson.dart';
import 'package:nihingolab/models/listening_item.dart';
import 'package:nihingolab/models/translation_pair.dart';
import 'package:nihingolab/models/verb_form_entry.dart';
import 'package:nihingolab/screens/admin/admin_screen.dart';
import 'package:nihingolab/screens/category_group_screen.dart';
import 'package:nihingolab/screens/flashcards_screen.dart';
import 'package:nihingolab/screens/general/general_screen.dart';
import 'package:nihingolab/screens/grammar/grammar_screen.dart';
import 'package:nihingolab/screens/grammar/grammar_section_screen.dart';
import 'package:nihingolab/screens/common/info_screen.dart';
import 'package:nihingolab/screens/kana/kana_chart_screen.dart';
import 'package:nihingolab/screens/kana/kana_menu_screen.dart';
import 'package:nihingolab/screens/kana/kana_script_screen.dart';
import 'package:nihingolab/screens/kana/kana_text_exercise_screen.dart';
import 'package:nihingolab/screens/kana/kana_words_exercise_screen.dart';
import 'package:nihingolab/screens/kanji/kanji_deck_screen.dart';
import 'package:nihingolab/screens/kanji/kanji_decks_screen.dart';
import 'package:nihingolab/screens/kanji/kanji_detail_screen.dart';
import 'package:nihingolab/screens/kanji/kanji_levels_screen.dart';
import 'package:nihingolab/screens/kanji/kanji_screen.dart';
import 'package:nihingolab/screens/listening/listening_screen.dart';
import 'package:nihingolab/screens/main_screen.dart';
import 'package:nihingolab/screens/numbers/numbers_screen.dart';
import 'package:nihingolab/screens/general/particles_screen.dart';
import 'package:nihingolab/screens/practice/grammar_guess_screen.dart';
import 'package:nihingolab/screens/practice/questions_screen.dart';
import 'package:nihingolab/screens/practice/sentences_screen.dart';
import 'package:nihingolab/screens/practice/verb_form_guess_screen.dart';
import 'package:nihingolab/screens/welcome_screen.dart';
import 'package:nihingolab/utils/anki_import.dart';
import 'package:nihingolab/utils/answer_matcher.dart';
import 'package:nihingolab/utils/grammar_guess_import.dart';
import 'package:nihingolab/utils/json_import.dart';
import 'package:nihingolab/utils/kana_romaji.dart';
import 'package:nihingolab/utils/kana_word_import.dart';
import 'package:nihingolab/utils/kanji_examples.dart';
import 'package:nihingolab/utils/kanji_import.dart';
import 'package:nihingolab/utils/state_backup.dart';
import 'package:nihingolab/utils/verb_forms_import.dart';

void _resetSentences() {
  final library = SentencesLibrary.instance;
  for (final item in [...library.items]) {
    library.remove(item);
  }
}

void _resetQuestions() {
  final library = QuestionsLibrary.instance;
  for (final item in [...library.items]) {
    library.remove(item);
  }
}

void _resetExamples() {
  ExamplesLibrary.instance.resetToDefaults();
}

void _resetFlashcards() {
  final library = FlashcardLibrary.instance;
  for (final deck in [...library.decks]) {
    if (deck.id != defaultDeckId) {
      library.removeDeck(deck.id);
    }
  }
  for (final card in [...library.cards]) {
    library.remove(card);
  }
}

Finder _dialogFields() => find.descendant(
  of: find.byType(AlertDialog),
  matching: find.byType(TextField),
);

void _resetVerbForms() {
  final library = VerbFormsLibrary.instance;
  for (final entry in [...library.items]) {
    library.remove(entry);
  }
}

void _resetKanjiExtras() {
  final library = KanjiLibrary.instance;
  for (final list in [...library.lists]) {
    library.removeList(list.id);
  }
  for (final entry in [...library.entries]) {
    library.remove(entry);
  }
}

String _visibleVerbAnswer() {
  final entry = VerbFormsLibrary.instance.items.firstWhere(
    (item) => find.text(item.plain).evaluate().isNotEmpty,
  );
  if (find.text('Jak wygląda forma ～ます?').evaluate().isNotEmpty) {
    return entry.masu;
  }
  if (find.text('Jak wygląda forma ～て?').evaluate().isNotEmpty) {
    return entry.te;
  }
  return entry.nai;
}

Future<void> _startApp(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.tap(find.text('Zaczynamy!'));
  await tester.pumpAndSettle();
}

Future<void> _openKanaExercise(WidgetTester tester) async {
  await tester.tap(find.text('Ćwiczenia'));
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text('Hiragana katakana słówka'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Hiragana katakana słówka'));
  await tester.pumpAndSettle();
}

Future<void> _openGeneral(WidgetTester tester) async {
  await _startApp(tester);
  await tester.tap(find.text('Nauka'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Ogólne'));
  await tester.pumpAndSettle();
}

Future<void> _openParticlesLesson(WidgetTester tester) async {
  await _openGeneral(tester);
  await tester.tap(find.text('Partykuły'));
  await tester.pumpAndSettle();
}

Future<void> advanceToPrompt(WidgetTester tester, Finder prompt) async {
  for (var attempt = 0; attempt < 40; attempt++) {
    if (prompt.evaluate().isNotEmpty) {
      return;
    }
    await tester.enterText(find.byType(TextField).first, 'x');
    await tester.pump();
    await tester.tap(find.text('Sprawdź'));
    await tester.pumpAndSettle();
    final next = find.text('Następne pytanie');
    if (next.evaluate().isEmpty) {
      return;
    }
    await tester.tap(next);
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('Welcome screen starts the app', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('Zaczynamy!'), findsOneWidget);

    await tester.tap(find.text('Zaczynamy!'));
    await tester.pumpAndSettle();

    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('Main screen shows categories and bottom menu', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    expect(find.byType(SquareCategoryTile), findsNothing);
    expect(find.byType(FlipCategoryTile), findsNothing);
    expect(find.text('Nauka'), findsOneWidget);
    expect(find.text('Ćwiczenia'), findsOneWidget);
    expect(find.textContaining('Tutaj nauczysz się'), findsOneWidget);
    expect(find.textContaining('Tutaj przećwiczysz'), findsOneWidget);
    expect(find.text('Ogólne'), findsNothing);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();

    expect(find.byType(CategoryGroupScreen), findsOneWidget);
    for (final label in [
      'Ogólne',
      'Liczbowe',
      'Gramatyki',
      'Hiragana Katakana',
      'Kanji',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Pytania'), findsNothing);

    await tester.tap(find.byIcon(Icons.home_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();

    for (final label in [
      'Burza',
      'Zdania',
      'Pytania',
      'Odgadnij ze słuchu',
      'Odgadnij gramatyki',
      'Zgadnij formę czasownika',
      'Fiszki',
      'Hiragana alfabet',
      'Katakana alfabet',
      'Hiragana katakana słówka',
      'Odgadnij kanji',
      'Szybka powtórka',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Ogólne'), findsNothing);

    expect(find.byIcon(Icons.home_rounded), findsOneWidget);
    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
  });

  testWidgets('Burza reveals answer and moves to next question', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);
    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Burza'));
    await tester.pumpAndSettle();

    expect(find.text('Burza'), findsOneWidget);
    expect(find.text('Odkryj odpowiedź'), findsOneWidget);

    await tester.tap(find.text('Odkryj odpowiedź'));
    await tester.pumpAndSettle();

    expect(find.text('Odkryj odpowiedź'), findsNothing);
    expect(find.text('Odkrytych: 1'), findsOneWidget);

    await tester.tap(find.text('Następne pytanie'));
    await tester.pumpAndSettle();

    expect(find.text('Odkryj odpowiedź'), findsOneWidget);
  });

  testWidgets('Nauka group search filters its tiles', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);
    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'kanji');
    await tester.pumpAndSettle();

    expect(find.byType(FlipCategoryTile), findsOneWidget);
    expect(find.text('Kanji'), findsOneWidget);
    expect(find.text('Ogólne'), findsNothing);
  });

  testWidgets('Main search filters categories', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.byTooltip('Szukaj'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'gramatyki');
    await tester.pumpAndSettle();

    expect(find.byType(SquareCategoryTile), findsNWidgets(2));
    expect(find.text('Gramatyki'), findsOneWidget);
    expect(find.text('Ogólne'), findsNothing);
  });

  testWidgets('Kanji tile opens kanji menu', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji'));
    await tester.pumpAndSettle();

    expect(find.byType(KanjiScreen), findsOneWidget);
    expect(find.text('Kanji JLPT'), findsOneWidget);
    expect(find.text('Moje talie'), findsOneWidget);
    expect(find.text('Odgadnij'), findsNothing);
  });

  testWidgets('Kanji quiz shows four choices, answer and next draw', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Odgadnij kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odgadnij kanji'));
    await tester.pumpAndSettle();

    expect(find.text('Odgadnij kanji'), findsOneWidget);
    expect(find.text('Co znaczy ten znak?'), findsOneWidget);
    expect(find.byType(OutlinedButton), findsNWidgets(4));

    await tester.tap(find.byType(OutlinedButton).first);
    await tester.pumpAndSettle();

    expect(find.textContaining('Czytania:'), findsOneWidget);
    expect(find.text('Losuj następne'), findsOneWidget);

    await tester.tap(find.text('Losuj następne'));
    await tester.pumpAndSettle();

    expect(find.byType(OutlinedButton), findsNWidgets(4));
  });

  test('Kanji library starts empty and manages lists', () {
    _resetKanjiExtras();
    try {
      final library = KanjiLibrary.instance;
      expect(library.lists, isEmpty);
      expect(library.entries, isEmpty);

      final list = library.createList('Moja lista');
      expect(list, isNotNull);
      expect(library.renameList(list!.id, 'Nowa lista'), isTrue);
      expect(library.lists.single.name, 'Nowa lista');
      expect(
        library.add((
          character: '猫',
          meaning: 'kot',
          onyomi: const ['ビョウ'],
          kunyomi: const ['ねこ'],
          strokes: 11,
          examples: const [KanjiExample(word: '子猫')],
          listId: list.id,
        )),
        isTrue,
      );
      expect(library.entriesIn(list.id).single.readings, ['ビョウ', 'ねこ']);
      expect(library.entriesIn(list.id).single.examples.single.word, '子猫');

      expect(library.removeList(list.id), isTrue);
      expect(library.entries, isEmpty);
    } finally {
      _resetKanjiExtras();
    }
  });

  test('Kanji import parses readings and examples', () {
    final items = parseKanjiFile(
      'kanji,znaczenie,onyomi,kunyomi,kreski,przykłady\n'
      '猫、kot、ビョウ、ねこ、11、子猫',
    );
    expect(items.length, 1);
    expect(items.single.character, '猫');
    expect(items.single.meaning, 'kot');
    expect(items.single.onyomi, ['ビョウ']);
    expect(items.single.kunyomi, ['ねこ']);
    expect(items.single.strokes, 11);
    expect(items.single.examples.single.word, '子猫');

    final jsonItems = parseKanjiFile(
      '[{"kanji":"会","onyomi":["カイ","エ"],"kunyomi":["あう"],'
      '"meaning":["spotkanie","spotykać się"],'
      '"examples":[{"word":"会社","reading":"かいしゃ","meaning":"firma"}]},'
      '{"kanji":"同","onyomi":["ドウ"],"kunyomi":["おなじ"],'
      '"meaning":["taki sam","zgadzać się"],'
      '"examples":[{"word":"同じ","reading":"おなじ","meaning":"taki sam"}]}]',
    );
    expect(jsonItems.length, 2);
    expect(jsonItems.first.character, '会');
    expect(jsonItems.first.meaning, 'spotkanie, spotykać się');
    expect(jsonItems.first.onyomi, ['カイ', 'エ']);
    expect(jsonItems.first.kunyomi, ['あう']);
    expect(jsonItems.first.examples.single.word, '会社');
    expect(jsonItems.first.examples.single.reading, 'かいしゃ');
    expect(jsonItems.last.character, '同');
  });

  test('Hardcoded N5 catalog contains provided kanji', () {
    expect(kanjiN5Entries.length, 103);
    expect(kanjiN5Entries.first.character, '一');
    expect(kanjiN5Entries.first.examples.first.reading, 'ひとり');
  });

  test('Hardcoded N4 catalog contains provided kanji', () {
    expect(kanjiN4Entries.length, 167);
    expect(kanjiN4Entries.first.character, '会');
    expect(kanjiN4Entries.first.examples.first.reading, 'かいしゃ');
  });

  test('Basic 300 catalog contains the imported kanji list', () {
    expect(kanjiBasic300Entries.length, 300);
    expect(kanjiBasic300Entries.first.character, '人');
    expect(kanjiBasic300Entries.first.examples.first.reading, 'にほんじん');
    expect(kanjiCatalog.length, 3);
    expect(kanjiCatalog.last.title, 'Podstawowe 300');
  });

  test('Kana readings are romanized', () {
    expect(toRomaji('ひとり'), 'hitori');
    expect(toRomaji('かいしゃ'), 'kaisha');
    expect(toRomaji('イチ'), 'ichi');
    expect(toRomaji('リュウ'), 'ryuu');
    expect(toRomaji('がっこう'), 'gakkou');
  });

  test('Missing reading examples are detected', () {
    final entry = KanjiEntry(
      id: 'test',
      character: '人',
      meaning: 'człowiek',
      onyomi: const ['ジン', 'ニン'],
      kunyomi: const ['ひと'],
      examples: const [
        KanjiExample(word: '人', reading: 'ひと', meaning: 'człowiek'),
      ],
    );

    expect(findExampleFor(entry, 'ひと')?.word, '人');
    expect(findExampleFor(entry, 'ジン'), isNull);

    final missing = missingReadingExamples([entry]);
    expect(missing.map((item) => item.reading), ['ジン', 'ニン']);
  });

  testWidgets('Kanji N5 search and detail screen', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji JLPT'));
    await tester.pumpAndSettle();

    expect(find.byType(KanjiLevelsScreen), findsOneWidget);
    expect(find.text('Kanji N4'), findsOneWidget);
    expect(find.text('Podstawowe 300'), findsOneWidget);
    await tester.tap(find.text('Kanji N5'));
    await tester.pumpAndSettle();
    expect(find.byType(KanjiDeckScreen), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '一');
    await tester.pumpAndSettle();
    expect(find.text('二'), findsNothing);

    await tester.tap(find.byType(InkWell).at(2));
    await tester.pumpAndSettle();

    expect(find.byType(KanjiDetailScreen), findsOneWidget);
    expect(find.text('Czytania'), findsOneWidget);
    expect(find.text('Onyomi:'), findsOneWidget);
    expect(find.text('Kunyomi:'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RichText && widget.text.toPlainText().contains('ひとり'),
      ),
      findsWidgets,
    );
    expect(find.text('hitori'), findsWidgets);
    expect(find.text('Liczba kresek'), findsNothing);
  });

  testWidgets('JLPT search finds kanji across levels', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji JLPT'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'くるま');
    await tester.pumpAndSettle();

    expect(find.text('車'), findsWidgets);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Kanji N5'), findsOneWidget);
    expect(find.text('Kanji N4'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'くるま');
    await tester.pumpAndSettle();

    final resultTile = find
        .byType(InkWell)
        .evaluate()
        .firstWhere(
          (element) => find
              .descendant(
                of: find.byElementPredicate(
                  (candidate) => identical(candidate, element),
                ),
                matching: find.text('車'),
              )
              .evaluate()
              .isNotEmpty,
        );
    await tester.tap(
      find.byElementPredicate((element) => identical(element, resultTile)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KanjiDetailScreen), findsOneWidget);
  });

  testWidgets('Readings show example words', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kanji JLPT'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '人');
    await tester.pumpAndSettle();

    final resultTile = find
        .byType(InkWell)
        .evaluate()
        .firstWhere(
          (element) => find
              .descendant(
                of: find.byElementPredicate(
                  (candidate) => identical(candidate, element),
                ),
                matching: find.text('人'),
              )
              .evaluate()
              .isNotEmpty,
        );
    await tester.tap(
      find.byElementPredicate((element) => identical(element, resultTile)),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('日本人（にほんじん）'), findsWidgets);
  });

  testWidgets('Kanji detail can pin entry to own deck', (
    WidgetTester tester,
  ) async {
    _resetKanjiExtras();
    try {
      final list = KanjiLibrary.instance.createList('Moja talia')!;
      await _startApp(tester);

      await tester.tap(find.text('Nauka'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Kanji'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kanji'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kanji JLPT'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kanji N5'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '一');
      await tester.pumpAndSettle();

      final tile = find
          .byType(InkWell)
          .evaluate()
          .firstWhere(
            (element) => find
                .descendant(
                  of: find.byElementPredicate(
                    (candidate) => identical(candidate, element),
                  ),
                  matching: find.text('一'),
                )
                .evaluate()
                .isNotEmpty,
          );
      await tester.tap(
        find.byElementPredicate((element) => identical(element, tile)),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Dodaj do talii'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Moja talia').last);
      await tester.pumpAndSettle();

      expect(KanjiLibrary.instance.entriesIn(list.id).single.character, '一');
    } finally {
      _resetKanjiExtras();
    }
  });

  testWidgets('Admin creates kanji deck and adds kanji', (
    WidgetTester tester,
  ) async {
    _resetKanjiExtras();
    try {
      await _startApp(tester);

      await tester.tap(find.byTooltip('Panel administratora'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Kanji'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kanji'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Nowa talia'));
      await tester.pumpAndSettle();
      await tester.enterText(_dialogFields().first, 'Moja talia');
      await tester.pump();
      await tester.tap(find.text('Utwórz'));
      await tester.pumpAndSettle();

      final list = KanjiLibrary.instance.lists.single;
      await tester.tap(find.text('Dodaj kanji'));
      await tester.pumpAndSettle();

      final fields = _dialogFields();
      await tester.enterText(fields.at(0), '龍');
      await tester.enterText(fields.at(1), 'smok');
      await tester.enterText(fields.at(2), 'リュウ');
      await tester.enterText(fields.at(3), 'たつ');
      await tester.enterText(fields.at(4), '16');
      await tester.enterText(fields.at(5), '龍馬');
      await tester.pump();
      await tester.tap(find.text('Dodaj'));
      await tester.pumpAndSettle();

      expect(KanjiLibrary.instance.entriesIn(list.id).single.character, '龍');

      await tester.tap(find.byIcon(Icons.home_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Nauka'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Kanji'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kanji'));
      await tester.pumpAndSettle();

      expect(find.text('Moje talie'), findsOneWidget);
      await tester.tap(find.text('Moje talie'));
      await tester.pumpAndSettle();

      expect(find.byType(KanjiDecksScreen), findsOneWidget);
      expect(find.text('Moja talia'), findsOneWidget);
      await tester.tap(find.text('Moja talia'));
      await tester.pumpAndSettle();

      expect(find.byType(KanjiDeckScreen), findsOneWidget);
      expect(find.text('龍'), findsOneWidget);
    } finally {
      _resetKanjiExtras();
    }
  });

  testWidgets('Grammar guess exercise checks answer', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('JP → POL'));
    await tester.pumpAndSettle();

    expect(find.byType(GrammarGuessScreen), findsOneWidget);
    expect(find.text('これは わたしの ほん です。'), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).expands, isTrue);
    expect(tester.getSize(find.byType(TextField)).height, greaterThan(70));

    expect(find.text('To jest moja książka.'), findsNothing);
    await tester.tap(find.text('Pokaż tłumaczenie'));
    await tester.pumpAndSettle();
    expect(find.text('To jest moja książka.'), findsOneWidget);
    await tester.tap(find.text('Ukryj tłumaczenie'));
    await tester.pumpAndSettle();
    expect(find.text('To jest moja książka.'), findsNothing);

    await tester.enterText(find.byType(TextField), 'cokolwiek');
    await tester.pump();
    await tester.ensureVisible(find.text('Sprawdź'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sprawdź'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Użyta gramatyka: の'), findsOneWidget);
    expect(find.text('Dobrze!'), findsNothing);

    await tester.ensureVisible(find.text('Losuj kolejne zdanie'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Losuj kolejne zdanie'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Użyta gramatyka'), findsNothing);
  });

  testWidgets('Grammar guess offers reversed POL to JP direction', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('POL → JP'));
    await tester.pumpAndSettle();

    expect(find.text('POL → JP'), findsOneWidget);
    expect(find.text('To jest moja książka.'), findsOneWidget);
    expect(find.text('これは わたしの ほん です。'), findsNothing);

    await tester.tap(find.text('Pokaż zdanie po japońsku'));
    await tester.pumpAndSettle();
    expect(find.text('これは わたしの ほん です。'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'の');
    await tester.ensureVisible(find.text('Sprawdź'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sprawdź'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Użyta gramatyka: の'), findsOneWidget);
  });

  testWidgets('Ogólne opens general screen with topics', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    expect(find.byType(GeneralScreen), findsOneWidget);
    expect(find.byType(SquareCategoryTile), findsNWidgets(4));
    expect(find.byType(FlipCategoryTile), findsNWidgets(8));
    expect(find.text('Partykuły'), findsOneWidget);
    expect(find.text('Przymiotniki'), findsOneWidget);
    expect(find.text('Czasowniki'), findsOneWidget);
  });

  testWidgets('General search filters topics', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.tap(find.byTooltip('Szukaj'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'czas');
    await tester.pumpAndSettle();

    expect(find.text('Czasowniki'), findsOneWidget);
    expect(find.text('Czasy'), findsNothing);
    expect(find.text('Partykuły'), findsNothing);
  });

  testWidgets('Pytania – spis shows question words', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Pytania – spis'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pytania – spis'));
    await tester.pumpAndSettle();

    expect(find.text('何 (なん・なに)'), findsOneWidget);
    expect(find.text('Kto'), findsOneWidget);
    expect(find.text('だれ'), findsOneWidget);
  });

  testWidgets('Demonstratives lesson shows kore/kono', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('to, tamto, ten, ta, tamta itp'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('to, tamto, ten, ta, tamta itp'));
    await tester.pumpAndSettle();

    expect(find.text('これ・それ・あれ'), findsOneWidget);
    expect(find.text('この・その・あの'), findsOneWidget);
    expect(find.text('kore'), findsNothing);
    expect(find.text('（これ）'), findsOneWidget);
    expect(find.text('Czy to jest słownik?'), findsNothing);
  });

  testWidgets('Imasu arimasu lesson shows usage', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Żywe\nNieżywe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Żywe\nNieżywe'));
    await tester.pumpAndSettle();

    expect(
      find.text('あります – rzeczy i rośliny', findRichText: true),
      findsOneWidget,
    );
    expect(
      find.text('います – ludzie i zwierzęta', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Żywe / Nieżywe'), findsOneWidget);
    expect(
      find.text('Tak opisujemy miejsce znajdywania się przedmiotu.'),
      findsOneWidget,
    );
    expect(find.text('Miejsce'), findsNWidgets(2));
    expect(find.text('に'), findsNWidgets(2));
    expect(find.text('N'), findsNWidgets(4));
  });

  testWidgets('Adjectives lesson shows i/na forms', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    await tester.tap(find.text('Przymiotniki'));
    await tester.pumpAndSettle();

    expect(find.text('Przymiotniki い i な', findRichText: true), findsOneWidget);
    expect(find.textContaining('たかくなかった'), findsOneWidget);
    expect(
      find.text('Przysłówek z przymiotnika', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('Verbs lesson shows conjugation and particles', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    await tester.tap(find.text('Czasowniki'));
    await tester.pumpAndSettle();

    expect(find.text('Odmiana ichidan – たべる (jeść)'), findsOneWidget);
    expect(find.text('Odmiana godan – のむ (pić)'), findsOneWidget);
    expect(find.text('たべませんでした'), findsOneWidget);
    expect(find.text('Ichidan wyglądające jak godan'), findsOneWidget);
    expect(find.text('かりなさんは'), findsOneWidget);
    expect(find.text('Tanaka czyta książkę.'), findsNothing);
  });

  testWidgets('Suki kirai shows scale', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Stopniowanie'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stopniowanie'));
    await tester.pumpAndSettle();

    expect(find.text('だいすきです'), findsOneWidget);
    expect(find.text('ぜんぜん すきじゃありません'), findsOneWidget);
    expect(find.text('bardzo lubię'), findsOneWidget);
  });

  testWidgets('Totemo amari shows examples', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Bardzo\nnie bardzo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bardzo\nnie bardzo'));
    await tester.pumpAndSettle();

    expect(find.text('とても'), findsOneWidget);
    expect(find.text('あまり'), findsOneWidget);
    expect(find.text('ペキンは とても さむいです。'), findsOneWidget);
  });

  testWidgets('Cos kiedys shows indefinite words', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Coś, kiedyś, gdzieś itp.'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Coś, kiedyś, gdzieś itp.'));
    await tester.pumpAndSettle();

    expect(find.text('どこか'), findsOneWidget);
    expect(find.text('なにか'), findsOneWidget);
    expect(find.text('Nigdzie'), findsOneWidget);
    expect(find.text('Zawsze jeżdżę samochodem.'), findsOneWidget);
  });

  testWidgets('Days of week shows names', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Dni tygodnia'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dni tygodnia'));
    await tester.pumpAndSettle();

    expect(find.text('月曜日'), findsOneWidget);
    expect(find.text('にちようび'), findsOneWidget);
    expect(find.text('Niedziela'), findsOneWidget);
  });

  testWidgets('Months show names', (WidgetTester tester) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Miesiące'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Miesiące'));
    await tester.pumpAndSettle();

    expect(find.text('いちがつ'), findsOneWidget);
    expect(find.text('しがつ'), findsOneWidget);
    expect(find.text('Grudzień'), findsOneWidget);
  });

  testWidgets('Days of month show all 31 days', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Który dzień w miesiącu'));
    await tester.pumpAndSettle();

    expect(find.text('ついたち　tsuitachi'), findsOneWidget);
    expect(find.text('はつか　hatsuka'), findsOneWidget);
    expect(find.text('さんじゅういちにち　sanjuuichinichi'), findsOneWidget);
  });

  testWidgets('Gramatyki opens grammar sections grid', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    expect(find.byType(GrammarScreen), findsOneWidget);
    expect(find.byType(SquareCategoryTile), findsNWidgets(8));
    expect(find.byType(FlipCategoryTile), findsOneWidget);
    expect(
      find.text('Podstawowe konstrukcje i wyrażanie preferencji'),
      findsOneWidget,
    );
    expect(find.text('Forma て'), findsOneWidget);
  });

  testWidgets('Forma prosta section has separate category tiles', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma prosta'));
    await tester.pumpAndSettle();

    expect(find.text('Czasowniki'), findsOneWidget);
    expect(find.text('Przymiotniki'), findsOneWidget);
    expect(find.text('Czasownik teraźniejszość'), findsNothing);

    await tester.tap(find.text('Czasowniki'));
    await tester.pumpAndSettle();

    expect(find.text('Czasownik teraźniejszość'), findsOneWidget);
    expect(find.text('Czasownik przeczenie'), findsOneWidget);
    expect(find.text('Czasownik czas przeszły'), findsOneWidget);
    expect(find.text('あかいくるまがある。'), findsOneWidget);
    expect(find.text('たべない → たべなかった'), findsOneWidget);
    expect(find.text('ない → なかった'), findsOneWidget);
    expect(find.text('Przymiotnik twierdzenie'), findsNothing);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Przymiotniki'));
    await tester.pumpAndSettle();

    expect(find.text('Przymiotnik twierdzenie'), findsOneWidget);
    expect(find.text('Przymiotnik przeczenie'), findsOneWidget);
    expect(find.text('Przymiotnik przeszły'), findsOneWidget);
    expect(find.text('たかくない'), findsWidgets);
    expect(find.text('Czasownik teraźniejszość'), findsNothing);
  });

  testWidgets('Quick forms drawers slide in and out', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    expect(find.text('て'), findsOneWidget);
    expect(find.text('た'), findsOneWidget);
    expect(find.textContaining('つくって'), findsNothing);

    await tester.tap(find.text('て'));
    await tester.pumpAndSettle();

    bool isRuleLine(RichText rich, String condition, String result) {
      final text = rich.text.toPlainText();
      return text.contains(condition) && text.contains(result);
    }

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RichText && isRuleLine(widget, 'TSU /', 'TTE (って)'),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('つくって'), findsOneWidget);

    await tester.tap(find.text('て'));
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RichText && isRuleLine(widget, 'TSU /', 'TTE (って)'),
      ),
      findsNothing,
    );

    await tester.tap(find.text('た'));
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RichText && isRuleLine(widget, 'TSU /', 'TTA (った)'),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('さした'), findsOneWidget);

    await tester.tap(find.text('た'));
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RichText && isRuleLine(widget, 'TSU /', 'TTA (った)'),
      ),
      findsNothing,
    );
  });

  testWidgets('Grammar search is visible and searches all topics', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'なります');
    await tester.pumpAndSettle();

    expect(find.byType(FlipCategoryTile), findsOneWidget);
    expect(find.text('Stawać się'), findsOneWidget);

    await tester.tap(find.text('Stawać się'));
    await tester.pumpAndSettle();

    expect(find.textContaining('さむく なります'), findsOneWidget);
  });

  testWidgets('Numbers search is visible and filters topics', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Wiek');
    await tester.pumpAndSettle();

    expect(find.byType(FlipCategoryTile), findsOneWidget);
  });

  testWidgets('Narimasu grammar is available', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Przymiotniki i porównywanie'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Stawać się'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stawać się'));
    await tester.pumpAndSettle();

    expect(find.textContaining('さむく なります'), findsOneWidget);
    bool hasStruckI(InlineSpan span) {
      if (span is TextSpan) {
        if (span.text == 'い' &&
            span.style?.decoration == TextDecoration.lineThrough) {
          return true;
        }
        for (final child in span.children ?? const <InlineSpan>[]) {
          if (hasStruckI(child)) return true;
        }
      }
      return false;
    }

    expect(
      find.byWidgetPredicate(
        (widget) => widget is RichText && hasStruckI(widget.text),
      ),
      findsWidgets,
    );

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('ぶちょうになりました。'), findsOneWidget);
    expect(find.text('Został managerem.'), findsOneWidget);
  });

  testWidgets('Nominalization lesson shows こと/の', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.text('Podstawowe konstrukcje i wyrażanie preferencji'),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nominalizacja'));
    await tester.pumpAndSettle();

    expect(find.text('Konstrukcja'), findsOneWidget);
    expect(find.text('こと / の'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Lubię pływać w morzu.'), findsOneWidget);
  });

  testWidgets('Giving and receiving lesson shows verbs', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.text('Podstawowe konstrukcje i wyrażanie preferencji'),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dawanie, otrzymywanie,\npożyczanie i uczenie'));
    await tester.pumpAndSettle();

    expect(find.text('あげます'), findsOneWidget);
    expect(find.text('もらいます'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Dałem nauczycielowi kawę.'), findsOneWidget);
    expect(find.text('Pożyczyłem książkę panu Lee.'), findsOneWidget);
    expect(find.text('きむらさんは やまださんから はなを もらいました。'), findsOneWidget);
    expect(find.text('Pożyczyłam pieniądze z banku.'), findsOneWidget);
  });

  testWidgets('Possession lesson shows をもっています', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma て'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Opisywanie stanu'));
    await tester.pumpAndSettle();

    expect(find.text('Mieć coś / posiadać – を もっています'), findsOneWidget);
    expect(find.text('Czynność ciągła / nawyk – ～ています'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Mam długopis.'), findsOneWidget);
    expect(find.textContaining('Mam przy sobie parasol'), findsOneWidget);
  });

  testWidgets('Position lesson shows place words', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.text('Podstawowe konstrukcje i wyrażanie preferencji'),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Położenie względem czegoś'));
    await tester.pumpAndSettle();

    expect(find.text('うえ'), findsOneWidget);
    expect(find.text('Formy określania pozycji'), findsOneWidget);
    expect(find.text('punkt odniesienia'), findsNWidgets(4));
    expect(find.text('が'), findsNWidgets(2));
    expect(find.text('の'), findsNWidgets(5));

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Książka jest na biurku.'), findsOneWidget);
  });

  testWidgets('Kara made lesson shows ranges', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.text('Podstawowe konstrukcje i wyrażanie preferencji'),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Od… do…'));
    await tester.pumpAndSettle();

    expect(find.text('から・まで'), findsOneWidget);
    expect(find.text('Pytania o godziny'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Od 7 do 10.'), findsOneWidget);
    expect(
      find.text('Przerwa obiadowa w pracy jest od 12 do 1.'),
      findsOneWidget,
    );
    expect(find.text('Podróż z Kioto do Nary trwa 2 godziny.'), findsOneWidget);
  });

  testWidgets('Ponieważ / から lesson shows reason usage', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    await tester.ensureVisible(find.text('Ponieważ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ponieważ'));
    await tester.pumpAndSettle();

    expect(find.text('Partykuła から – ponieważ'), findsOneWidget);
    expect(find.text('Kolejność zdań / odpowiedź'), findsOneWidget);
    expect(find.textContaining('Zdanie 1'), findsNWidgets(2));
    expect(find.textContaining('Zdania 2 jako pierwszego'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(
      find.text('Ponieważ nie mam czasu, nie czytam gazet.'),
      findsOneWidget,
    );
  });

  testWidgets('Desire lessons show rules and examples', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chęci i propozycje'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Chęć robienia/posiadania'));
    await tester.pumpAndSettle();

    expect(find.textContaining('～たい / ～たくない'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Chcę zjeść jabłko.'), findsOneWidget);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zachęta/propozycja'));
    await tester.pumpAndSettle();

    expect(find.text('～ましょう – chodźmy!'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Chodźmy zjeść.'), findsOneWidget);
  });

  testWidgets('Grammar example sets cover requested topics', (
    WidgetTester tester,
  ) async {
    _resetExamples();
    final library = ExamplesLibrary.instance;

    expect(library.forLesson('mashou').length, 12);
    expect(library.forLesson('tai').length, 13);
    expect(library.forLesson('hoshi').length, 0);
    expect(library.forLesson('masenka').length, 0);
    expect(library.forLesson('kute').length, 7);
    expect(library.forLesson('kata').length, 8);
    expect(library.forLesson('doswiadczenie').length, 11);
    expect(library.forLesson('forma_te').length, 14);
    expect(library.forLesson('nakereba').length, 10);
    expect(library.forLesson('teIkenai').length, 7);
    expect(library.forLesson('naideKudasai').length, 6);
    expect(library.forLesson('teKara').length, 7);
    expect(library.forLesson('narimasu').length, 7);
    expect(library.forLesson('opisywanie_stanu').length, 22);
    expect(library.forLesson('tatari').length, 10);

    expect(
      library.forLesson('forma_te').map((item) => item.japanese).toList(),
      containsAll(<String>[
        'たべて',
        'つくって',
        'まって',
        'つかって',
        'かいて',
        'およいで',
        'よんで',
        'のんで',
        'しんで',
        'はなして',
        'して',
        'きて',
        'いって',
      ]),
    );
    expect(
      library
          .forLesson('forma_te')
          .any((item) => item.translation.contains('forma て')),
      isFalse,
    );
  });

  testWidgets('Mashou review includes all examples', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chęci i propozycje'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zachęta/propozycja'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Powtórka'));
    await tester.pumpAndSettle();

    expect(find.text('Pytanie 1 z 12'), findsOneWidget);
  });

  testWidgets('Nai and nakereba explain what they mean', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Forma ない i obowiązki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma ない i obowiązki'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Forma przecząca'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Forma przecząca czasowników mówi'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Musieć'));
    await tester.pumpAndSettle();
    expect(find.textContaining('oznacza obowiązek'), findsOneWidget);
  });

  testWidgets('Adjective comparison lessons show patterns', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Przymiotniki i porównywanie'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Porównywanie'));
    await tester.pumpAndSettle();

    expect(find.text('より'), findsWidgets);
    expect(find.text('yori'), findsWidgets);
    expect(find.text('no houga'), findsOneWidget);
    expect(find.text('dochira ga'), findsOneWidget);
    expect(find.text('niż'), findsWidgets);
    expect(find.text('のほうが'), findsWidgets);
    expect(find.text('どちらが'), findsWidgets);
    expect(find.textContaining('temat jest już znany'), findsOneWidget);
    expect(find.textContaining('jednocześnie より i ほうが'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Japonia jest większa niż Polska.'), findsOneWidget);
    expect(
      find.text('Które lubisz bardziej: sushi czy ramen?'),
      findsOneWidget,
    );
    expect(find.text('Bardziej lubię pop.'), findsOneWidget);
    expect(find.text('Bardziej lubię herbatę niż kawę.'), findsOneWidget);
    expect(find.text('Bardziej lubię koty niż psy.'), findsOneWidget);
    expect(find.text('Bardziej lubię zimę niż lato.'), findsOneWidget);
    expect(find.text('Bardziej lubię poranki.'), findsOneWidget);
    expect(find.text('Wolę być sam.'), findsOneWidget);
    expect(find.text('Wolę być w domu.'), findsOneWidget);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Łączenie przymiotników'));
    await tester.pumpAndSettle();

    expect(find.text('くて'), findsOneWidget);
    expect(find.text('kute'), findsOneWidget);
    expect(find.text('で'), findsOneWidget);
    expect(find.text('de'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('To jest szybki i nowy samochód Tanaki.'), findsOneWidget);
  });

  testWidgets('Time sequence lessons show patterns and examples', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Czas i kolejność czynności'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Przed'));
    await tester.pumpAndSettle();

    expect(find.text('Rzeczownik + の + まえに'), findsOneWidget);
    expect(find.text('Czasownik + まえに'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Przed egzaminem pouczę się.'), findsOneWidget);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sposób robienia'));
    await tester.pumpAndSettle();

    expect(find.text('〜かた – sposób robienia'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Sposób użycia bankomatu.'), findsOneWidget);
  });

  testWidgets('Te form lessons show patterns and examples', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma て'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Łączenie czynności'));
    await tester.pumpAndSettle();

    expect(find.text('Czasownik て + kolejna czynność'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Wstaję rano i piję kawę.'), findsOneWidget);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Można'));
    await tester.pumpAndSettle();

    expect(find.text('～ても いいです – można'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Można tutaj usiąść.'), findsOneWidget);
  });

  testWidgets('Te kara lesson shows sequence pattern', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma て'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Zaraz po'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zaraz po'));
    await tester.pumpAndSettle();

    expect(find.text('〜てから、kolejna czynność'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('Jak wypiję kawę, pójdę na spacer.'), findsOneWidget);
  });

  testWidgets('Forma て subsection shows conjugation content', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Forma て'));
    await tester.pumpAndSettle();

    expect(find.text('Forma łączna'), findsOneWidget);

    await tester.tap(find.text('Forma łączna'));
    await tester.pumpAndSettle();

    expect(find.text('Czasowniki I-stopniowe'), findsOneWidget);
    expect(find.text('Czasowniki V-stopniowe'), findsOneWidget);
    expect(find.textContaining('つくって'), findsOneWidget);
    expect(find.text('する → して'), findsOneWidget);
  });

  testWidgets('Opisywanie stanu shows te-form structure', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma て'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Opisywanie stanu'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Rzeczownik główny'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.textContaining('よしかわさんは'), findsWidgets);
    expect(find.text('Yamada nie ma założonej koszuli.'), findsOneWidget);
  });

  testWidgets('Doświadczenie shows structure and examples', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Doświadczenie'));
    await tester.pumpAndSettle();

    expect(find.text('Doświadczenie'), findsOneWidget);
    expect(find.textContaining('ことが あります'), findsWidgets);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.textContaining('うまにのった'), findsOneWidget);
    expect(find.text('Jeździłam kiedyś konno.'), findsOneWidget);
  });

  testWidgets('Wiele czynności shows tatari content', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Opisywanie kilku czynności'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Opisywanie kilku czynności'));
    await tester.pumpAndSettle();

    expect(find.text('Wiele czynności'), findsOneWidget);
    expect(find.textContaining('〜たり、〜たり する'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.textContaining('どようびに'), findsOneWidget);
  });

  testWidgets('Komentowanie wyglądu shows sentence structure', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Przymiotniki i porównywanie'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Komentowanie wyglądu'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Rzeczownik główny'), findsOneWidget);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.textContaining('たなかさんは'), findsOneWidget);
    expect(find.text('Pan Tanaka ma długie włosy.'), findsOneWidget);
  });

  testWidgets('Grammar section opens subtopics', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Forma ない i obowiązki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forma ない i obowiązki'));
    await tester.pumpAndSettle();

    expect(find.byType(GrammarSectionScreen), findsOneWidget);
    expect(find.byType(FlipCategoryTile), findsNWidgets(3));

    await tester.tap(find.text('Forma przecząca'));
    await tester.pumpAndSettle();

    expect(find.text('Czasowniki I-stopniowe'), findsOneWidget);
  });

  testWidgets('Bottom menu opens app info and author screens', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.byIcon(Icons.quiz_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(InfoScreen), findsOneWidget);
    expect(find.text('O aplikacji'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_rounded));
    await tester.pumpAndSettle();

    expect(find.text('O autorze'), findsOneWidget);
  });

  testWidgets('Horizontal swipe does not switch pages', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.drag(find.byType(BottomMenu), const Offset(-240, 0));
    await tester.pumpAndSettle();

    expect(find.byType(MainScreen), findsOneWidget);
    expect(find.byType(InfoScreen), findsNothing);
  });

  testWidgets('Bottom menu home returns to main screen', (
    WidgetTester tester,
  ) async {
    await _openGeneral(tester);

    await tester.tap(find.byIcon(Icons.home_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('Admin panel icon is always visible and opens admin panel', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    expect(find.byTooltip('Panel administratora'), findsOneWidget);
    expect(find.byTooltip('Zaloguj'), findsNothing);
    expect(find.byTooltip('Wyloguj'), findsNothing);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    expect(find.byType(AdminScreen), findsOneWidget);
    expect(find.text('Zdania'), findsOneWidget);
    expect(find.text('Pytania'), findsOneWidget);
    expect(find.text('Odgadnij ze słuchu'), findsOneWidget);
    expect(find.text('Odgadnij gramatyki'), findsOneWidget);
    expect(find.text('Fiszki'), findsOneWidget);
    expect(find.text('Zgadnij formę czasownika'), findsOneWidget);
    expect(find.text('Kopia zapasowa stanu'), findsOneWidget);
    expect(find.text('Listy z internetu'), findsOneWidget);
    expect(find.text('Ogólne'), findsNothing);
    expect(find.text('Liczbowe'), findsNothing);
    expect(find.text('Gramatyki'), findsNothing);
  });

  testWidgets('Romaji labels can be disabled in settings', (
    WidgetTester tester,
  ) async {
    await AppSettings.instance.setShowRomaji(true, persist: false);
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Ustawienia'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ustawienia'));
    await tester.pumpAndSettle();

    expect(find.text('Podpisy romaji'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(AppSettings.instance.showRomaji, isFalse);

    await tester.tap(find.text('Zamknij'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Ilość tygodni'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ilość tygodni'));
    await tester.pumpAndSettle();

    expect(find.text('いっしゅうかん'), findsOneWidget);
    expect(find.text('いっしゅうかん　isshuukan'), findsNothing);

    await AppSettings.instance.setShowRomaji(true, persist: false);
  });

  testWidgets('Admin offers state backup', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Kopia zapasowa stanu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kopia zapasowa stanu'));
    await tester.pumpAndSettle();

    expect(find.text('Kopia zapasowa stanu'), findsNWidgets(2));
    expect(find.text('Zapisz stan w aplikacji'), findsOneWidget);
    expect(find.text('Eksportuj i wyślij'), findsOneWidget);
    expect(find.text('Importuj z pliku'), findsOneWidget);
    expect(find.text('Zapisane stany'), findsOneWidget);
  });

  testWidgets('Admin questions tab adds a question', (
    WidgetTester tester,
  ) async {
    _resetQuestions();
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Pytania'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pytania'));
    await tester.pumpAndSettle();

    expect(find.text('Pytania: 0'), findsOneWidget);

    await tester.tap(find.text('Dodaj pytanie'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Idę do szkoły?');
    await tester.enterText(find.byType(TextField).at(1), 'がっこうにいきますか');
    await tester.pump();
    await tester.tap(find.text('Dodaj'));
    await tester.pumpAndSettle();

    expect(find.text('Pytania: 1'), findsOneWidget);
    expect(QuestionsLibrary.instance.items.single.polish, 'Idę do szkoły?');

    _resetQuestions();
  });

  testWidgets('Admin import dialogs use two-line format', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Zdania'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zdania'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Wklej listę'));
    await tester.pumpAndSettle();

    expect(find.text('Import zdań'), findsOneWidget);
    expect(find.text('Zdanie po polsku\nZdanie po Japońsku'), findsOneWidget);

    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Pytania'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pytania'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Wklej listę'));
    await tester.pumpAndSettle();

    expect(find.text('Import pytań'), findsOneWidget);
    expect(find.text('Pytanie po polsku\nPytanie po Japońsku'), findsOneWidget);
  });

  testWidgets('Lesson add button edits that lesson examples', (
    WidgetTester tester,
  ) async {
    _resetExamples();
    await _openParticlesLesson(tester);

    await tester.tap(find.byTooltip('Dodaj przykład do tej lekcji'));
    await tester.pumpAndSettle();

    expect(find.text('Zdania: 37'), findsOneWidget);

    await tester.tap(find.text('Dodaj zdania'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'これはテストです。');
    await tester.enterText(
      find.byType(TextField).at(1),
      'Kore wa tesuto desu.',
    );
    await tester.enterText(find.byType(TextField).at(2), 'To jest test.');
    await tester.pump();
    await tester.tap(find.text('Dodaj'));
    await tester.pumpAndSettle();

    expect(find.text('Zdania: 38'), findsOneWidget);
    expect(ExamplesLibrary.instance.forLesson('particles').length, 38);

    _resetExamples();
  });

  testWidgets('Numeric lesson add dialog has no furigana field', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ilość godzin'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ilość godzin'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Dodaj przykład do tej lekcji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dodaj zdania'));
    await tester.pumpAndSettle();

    expect(find.text('Furigana (opcjonalnie)'), findsNothing);
    expect(find.text('Romaji'), findsOneWidget);

    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();
  });

  testWidgets('Grammar lesson add button opens its examples', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gramatyki'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Doświadczenie'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Doświadczenie'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Dodaj przykład do tej lekcji'));
    await tester.pumpAndSettle();

    expect(find.text('Zdania: 11'), findsOneWidget);
  });

  testWidgets('Admin adds grammar guess sentence', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();

    expect(find.text('Fragmenty: 8'), findsOneWidget);

    await tester.tap(find.text('Dodaj fragment'));
    await tester.pumpAndSettle();

    expect(tester.getSize(find.byType(AlertDialog)).width, greaterThan(400));
    expect(
      tester.getSize(find.byType(TextField).at(0)).height,
      greaterThan(110),
    );
    expect(
      tester.getSize(find.byType(TextField).at(2)).height,
      greaterThan(110),
    );

    await tester.enterText(find.byType(TextField).at(0), 'これはテストです。');
    await tester.enterText(find.byType(TextField).at(1), 'To jest test.');
    await tester.enterText(find.byType(TextField).at(2), 'これは');
    await tester.pump();
    await tester.tap(find.text('Dodaj'));
    await tester.pumpAndSettle();

    expect(find.text('Fragmenty: 9'), findsOneWidget);

    final added = GrammarGuessLibrary.instance.items.last;
    expect(added.translation, 'To jest test.');
    GrammarGuessLibrary.instance.remove(added);
  });

  testWidgets('Admin imports grammar guess fragments from list', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odgadnij gramatyki'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Import listy'));
    await tester.pumpAndSettle();

    expect(find.text('Import fragmentów'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField).at(0),
      '[["これは テスト です。", "To jest test.", "は, です"], '
      '["たべました。", "Zjadłem.", "〜ました"]]',
    );
    await tester.tap(find.text('Importuj'));
    await tester.pumpAndSettle();

    expect(find.text('Fragmenty: 10'), findsOneWidget);

    final added = GrammarGuessLibrary.instance.items
        .where((item) => item.sentence == 'これは テスト です。')
        .single;
    expect(added.grammar, 'は, です');
    expect(added.translation, 'To jest test.');

    for (final item in [...GrammarGuessLibrary.instance.items]) {
      if (item.sentence == 'これは テスト です。' || item.sentence == 'たべました。') {
        GrammarGuessLibrary.instance.remove(item);
      }
    }
  });

  testWidgets('Age examples use correct Polish translations', (
    WidgetTester tester,
  ) async {
    _resetExamples();
    final examples = ExamplesLibrary.instance.forLesson('age');

    expect(
      examples.map((item) => item.translation).toList(),
      containsAll(<String>['Mam 1 rok.', 'Mam 2 lata.', 'Mam 3 lata.']),
    );
    expect(
      examples.any((item) => item.translation.contains('lat lat')),
      isFalse,
    );
  });

  testWidgets('Examples library stores and removes examples', (
    WidgetTester tester,
  ) async {
    _resetExamples();
    final library = ExamplesLibrary.instance;
    const example = LessonExample(
      japanese: 'これはテストです。',
      romaji: 'Kore wa tesuto desu.',
      translation: 'To jest test.',
    );

    expect(library.add('particles', example), isTrue);
    expect(library.forLesson('particles').length, 38);
    expect(library.add('particles', example), isFalse);

    library.remove('particles', example);
    expect(library.forLesson('particles').length, 37);
  });

  testWidgets('Pytania shows question, answer and draws next', (
    WidgetTester tester,
  ) async {
    _resetQuestions();
    const item = TranslationPair(
      japanese: 'がっこうにいきますか',
      polish: 'Idę do szkoły?',
    );
    QuestionsLibrary.instance.add(item);

    try {
      await _startApp(tester);

      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Pytania'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pytania'));
      await tester.pumpAndSettle();

      expect(find.byType(QuestionsScreen), findsOneWidget);
      expect(find.byTooltip('Mikrofon'), findsNothing);
      expect(find.text('Idę do szkoły?'), findsOneWidget);
      expect(find.text('がっこうにいきますか'), findsNothing);

      await tester.tap(find.text('Pokaż odpowiedź'));
      await tester.pumpAndSettle();

      expect(find.text('がっこうにいきますか'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'テスト');
      await tester.pump();
      expect(find.byTooltip('Wyczyść'), findsOneWidget);

      await tester.tap(find.byTooltip('Wyczyść'));
      await tester.pump();
      expect(find.text('テスト'), findsNothing);

      await tester.tap(find.text('Losuj kolejne pytanie'));
      await tester.pumpAndSettle();

      expect(find.text('がっこうにいきますか'), findsNothing);
    } finally {
      _resetQuestions();
    }
  });

  testWidgets('Zdania shows sentence, answer and draws next', (
    WidgetTester tester,
  ) async {
    _resetSentences();
    const item = TranslationPair(
      japanese: 'これはわたしのほんです。',
      kanji: 'これは私の本です。',
      polish: 'To jest moja książka.',
    );
    SentencesLibrary.instance.add(item);

    try {
      await _startApp(tester);

      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Zdania'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zdania'));
      await tester.pumpAndSettle();

      expect(find.byType(SentencesScreen), findsOneWidget);
      expect(find.byTooltip('Mikrofon'), findsOneWidget);
      expect(find.text('Rozpoznany tekst'), findsOneWidget);
      expect(find.text('To jest moja książka.'), findsOneWidget);
      expect(find.text('これはわたしのほんです。'), findsNothing);

      await tester.tap(find.text('Pokaż odpowiedź'));
      await tester.pumpAndSettle();

      expect(find.text('これはわたしのほんです。'), findsOneWidget);

      await tester.tap(find.text('Losuj kolejne pytanie'));
      await tester.pumpAndSettle();

      expect(find.text('これはわたしのほんです。'), findsNothing);
    } finally {
      _resetSentences();
    }
  });

  testWidgets('Zdania shows message when library is empty', (
    WidgetTester tester,
  ) async {
    _resetSentences();

    await _startApp(tester);
    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Zdania'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zdania'));
    await tester.pumpAndSettle();

    expect(find.byType(SentencesScreen), findsOneWidget);
    expect(
      find.textContaining('Brak zdań. Dodaj pierwsze zdanie'),
      findsOneWidget,
    );
  });

  testWidgets('Pytania shows message when library is empty', (
    WidgetTester tester,
  ) async {
    _resetQuestions();

    await _startApp(tester);
    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Pytania'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pytania'));
    await tester.pumpAndSettle();

    expect(find.byType(QuestionsScreen), findsOneWidget);
    expect(
      find.textContaining('Brak pytań. Dodaj pierwsze pytanie'),
      findsOneWidget,
    );
  });

  testWidgets('Hiragana / Katakana opens kana menu and chart', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Hiragana Katakana'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hiragana Katakana'));
    await tester.pumpAndSettle();

    expect(find.byType(KanaMenuScreen), findsOneWidget);
    expect(find.byType(SquareCategoryTile), findsNWidgets(2));

    await tester.tap(find.text('Hiragana'));
    await tester.pumpAndSettle();

    expect(find.byType(KanaScriptScreen), findsOneWidget);
    expect(find.byType(SquareCategoryTile), findsOneWidget);

    await tester.tap(find.text('Znaki'));
    await tester.pumpAndSettle();

    expect(find.byType(KanaChartScreen), findsOneWidget);
    expect(find.text('あ'), findsOneWidget);
    expect(find.text('a'), findsOneWidget);
  });

  testWidgets('Kana text exercise shows target and grid', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Hiragana alfabet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hiragana alfabet'));
    await tester.pumpAndSettle();

    expect(find.byType(KanaTextExerciseScreen), findsOneWidget);
    expect(find.text('a → あ'), findsOneWidget);
    expect(find.text('あ → a'), findsOneWidget);

    await tester.tap(find.text('あ → a'));
    await tester.pumpAndSettle();

    expect(find.text('Kliknij czytanie (romaji) poniżej'), findsOneWidget);

    await tester.tap(find.byTooltip('Zmień tryb'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('a → あ'));
    await tester.pumpAndSettle();

    expect(find.text('Kliknij znak poniżej'), findsOneWidget);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();

    expect(find.byType(KanaTextExerciseScreen), findsOneWidget);
    expect(find.text('a → あ'), findsOneWidget);
    expect(find.text('あ → a'), findsOneWidget);
  });

  testWidgets('Katakana text exercise uses katakana sample', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Katakana alfabet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Katakana alfabet'));
    await tester.pumpAndSettle();

    expect(find.text('a → ア'), findsOneWidget);
    expect(find.text('ア → a'), findsOneWidget);
  });

  testWidgets('Kana words exercise builds word from clicked signs', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await _openKanaExercise(tester);

    expect(find.byType(KanaWordsExerciseScreen), findsOneWidget);
    expect(find.text('Dodaj słowka'), findsOneWidget);
    await tester.tap(find.text('Dodaj słowka'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('くるま  kuruma'), findsOneWidget);

    await tester.tap(find.text('Ćwiczenia').last);
    await tester.pumpAndSettle();

    expect(find.text('samochód'), findsOneWidget);
    expect(find.text('Dobrze!'), findsNothing);

    await tester.ensureVisible(find.text('ま').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ま').first);
    await tester.pumpAndSettle();
    expect(find.text('Dobrze!'), findsNothing);

    for (var index = 0; index < 3; index++) {
      final kana = ['く', 'る', 'ま'][index];
      await tester.ensureVisible(find.text(kana).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(kana).first);
      if (index < 2) {
        await tester.pumpAndSettle();
      } else {
        await tester.pump();
      }
    }

    expect(find.text('Dobrze!'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });

  testWidgets('Kana words easy mode shows only word signs', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await _openKanaExercise(tester);
    await tester.tap(find.text('Ćwiczenia').last);
    await tester.pumpAndSettle();

    expect(find.text('くるま'), findsNothing);
    expect(find.text('く'), findsOneWidget);
    expect(find.text('る'), findsOneWidget);
    expect(find.text('ま'), findsOneWidget);
    expect(find.text('あ'), findsNothing);

    await tester.tap(find.byTooltip('Pokaż słowo'));
    await tester.pumpAndSettle();

    expect(find.text('くるま'), findsOneWidget);
  });

  testWidgets('Easy mode disables used kana tiles', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await _openKanaExercise(tester);

    await tester.tap(find.text('く').first);
    await tester.pumpAndSettle();

    final tile = tester.widget<InkWell>(find.widgetWithText(InkWell, 'く'));
    expect(tile.onTap, isNull);
  });

  testWidgets('Kana words keep separate lists per script', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await _openKanaExercise(tester);
    await tester.tap(find.text('Ćwiczenia').last);
    await tester.pumpAndSettle();

    expect(find.text('samochód'), findsOneWidget);
    expect(find.text('kawa'), findsNothing);

    await tester.tap(find.byTooltip('Katakana'));
    await tester.pumpAndSettle();

    expect(find.text('samochód'), findsNothing);
    expect(find.text('kawa'), findsOneWidget);

    await tester.tap(find.byTooltip('Hiragana'));
    await tester.pumpAndSettle();

    expect(find.text('samochód'), findsOneWidget);
    expect(find.text('kawa'), findsNothing);
  });

  testWidgets('Kana words hard mode shows grouped signs', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await _openKanaExercise(tester);
    await tester.tap(find.text('Ćwiczenia').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Tryb trudny'));
    await tester.pumpAndSettle();

    expect(find.text('Podstawowe'), findsNWidgets(2));
    expect(find.text('Z dakuten i handakuten'), findsOneWidget);
    expect(find.text('Połączone'), findsNWidgets(2));
    expect(find.byTooltip('Dakuten i handakuten'), findsOneWidget);
    expect(find.byTooltip('Na górę'), findsOneWidget);
    expect(find.text('っ'), findsWidgets);

    await tester.tap(find.byTooltip('Katakana'));
    await tester.pumpAndSettle();

    expect(find.text('ッ'), findsWidgets);
    expect(find.text('ー'), findsWidgets);
  });

  testWidgets('Kana add form shows only the selected script field', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await _openKanaExercise(tester);
    await tester.tap(find.text('Dodaj słowka'));
    await tester.pumpAndSettle();

    expect(find.text('Hiragana (np. くるま)'), findsOneWidget);
    expect(find.text('Katakana (np. クルマ)'), findsNothing);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.text('Katakana (np. クルマ)'), findsOneWidget);
    expect(find.text('Hiragana (np. くるま)'), findsNothing);
  });

  testWidgets('Sentences library stores and removes items', (
    WidgetTester tester,
  ) async {
    final library = SentencesLibrary.instance;
    const item = TranslationPair(
      japanese: 'これはテストです。',
      polish: 'To jest test.',
    );
    final before = library.items.length;

    library.add(item);
    expect(library.items.length, before + 1);

    library.remove(item);
    expect(library.items.length, before);
  });

  test('JSON import parses sentences and questions', () {
    final sentences = parsePairsFromJson(
      '[{"sentencePL": "Idę do szkoły", "sentenceJP": "がっこうにいきます"}]',
      polishKeys: ['sentencePL'],
      japaneseKeys: ['sentenceJP'],
    );
    expect(sentences.single.polish, 'Idę do szkoły');
    expect(sentences.single.japanese, 'がっこうにいきます');

    final questions = parsePairsFromJson(
      '{"items": [{"questionPL": "Idę do szkoły?", '
      '"questionJP": "がっこうにいきますか"}]}',
      polishKeys: ['questionPL'],
      japaneseKeys: ['questionJP'],
    );
    expect(questions.single.polish, 'Idę do szkoły?');
    expect(questions.single.japanese, 'がっこうにいきますか');

    final loose = parsePairsFromJson(
      '[{sentencePL: "To jest książka.", sentenceJP: "kore wa hon desu."}]',
      polishKeys: ['sentencePL'],
      japaneseKeys: ['sentenceJP'],
    );
    expect(loose.single.polish, 'To jest książka.');

    expect(
      () => parsePairsFromJson(
        '[]',
        polishKeys: ['sentencePL'],
        japaneseKeys: ['sentenceJP'],
      ),
      throwsA(isA<FormatException>()),
    );
  });

  test('Two-line import parses sentences and questions', () {
    final sentences = parseAdminPairs(
      'Zdanie po polsku\nIdę do szkoły\n'
      'Zdanie po Japońsku\nがっこうにいきます\n\n'
      'To jest książka.\nkore wa hon desu.',
      forQuestions: false,
    );
    expect(sentences.length, 2);
    expect(sentences.first.polish, 'Idę do szkoły');
    expect(sentences.first.japanese, 'がっこうにいきます');
    expect(sentences.last.polish, 'To jest książka.');
    expect(sentences.last.japanese, 'kore wa hon desu.');

    final questions = parseAdminPairs(
      'Pytanie po polsku\nIdziesz do szkoły?\n'
      'Pytanie po Japońsku\nがっこうにいきますか',
      forQuestions: true,
    );
    expect(questions.single.polish, 'Idziesz do szkoły?');
    expect(questions.single.japanese, 'がっこうにいきますか');

    expect(
      () => parsePairsFromLines('Tylko jeden wiersz'),
      throwsA(isA<FormatException>()),
    );

    final legacy = parseAdminPairs(
      '[{"sentencePL": "Idę", "sentenceJP": "いきます"}]',
      forQuestions: false,
    );
    expect(legacy.single.polish, 'Idę');
  });

  test('Grammar guess import parses JSON triples', () {
    final items = parseGrammarGuesses(
      '[["これは わたしの ほん です。", "To jest moja książka.", "の, に"], '
      '["たべた ことが あります。", "Zdarzyło mi się to zjeść.", '
      '" 〜たことがあります "]]',
    );
    expect(items.length, 2);
    expect(items.first.sentence, 'これは わたしの ほん です。');
    expect(items.first.translation, 'To jest moja książka.');
    expect(items.first.grammar, 'の, に');
    expect(items.last.grammar, '〜たことがあります');

    expect(
      () => parseGrammarGuesses('[["tekst"]]'),
      throwsA(isA<FormatException>()),
    );
  });

  test('Grammar guess defaults include long texts with translations', () {
    final items = GrammarGuessLibrary.instance.items;
    final morning = items
        .where((item) => item.sentence.startsWith('まいあさ、'))
        .single;

    expect(morning.translation, contains('Każdego ranka wstaję o siódmej.'));
    expect(morning.grammar, contains('～てから'));
    expect(items.where((item) => item.sentence.contains('\n')).length, 5);
  });

  test('Kana word import accepts four-field lists and lines', () {
    final words = parseKanaWords('[["くるま", "クルマ", "kuruma", "samochód"]]');
    expect(words.single.hiragana, 'くるま');
    expect(words.single.katakana, 'クルマ');
    expect(words.single.romaji, 'kuruma');
    expect(words.single.polish, 'samochód');

    final fromLines = parseKanaWords('ねこ ネコ neko kot');
    expect(fromLines.single.polish, 'kot');
    expect(fromLines.single.hiragana, 'ねこ');

    final fromObjects = parseKanaWords(
      '[{"pl":"pić","jp":"のむ","romaji":"nomu"}]',
    );
    expect(fromObjects.single.hiragana, 'のむ');
    expect(fromObjects.single.katakana, 'ノム');
    expect(fromObjects.single.polish, 'pić');
  });

  test('SM2 schedules increasing intervals', () {
    final now = DateTime(2024, 1, 1);
    var card = Flashcard(
      id: '1',
      word: 'ねこ',
      translation: 'kot',
      createdAt: now,
      nextReview: now,
    );

    card = applySm2(card, qualityGood, now);
    expect(card.repetitions, 1);
    expect(card.intervalDays, 3);
    expect(card.easeFactor, 2.55);

    card = applySm2(card, qualityGood, now.add(const Duration(days: 3)));
    expect(card.repetitions, 2);
    expect(card.intervalDays, 5);

    card = applySm2(card, qualityGood, now.add(const Duration(days: 5)));
    expect(card.intervalDays, 8);

    final bad = applySm2(card, qualityBad, now);
    expect(bad.repetitions, 0);
    expect(bad.intervalDays, 1);
    expect(bad.easeFactor, lessThan(card.easeFactor));

    expect(applySm2(card, qualityHard, now).intervalDays, 10);
    expect(applySm2(card, qualityEasy, now).intervalDays, 16);
  });

  test('First review interval depends on the rating', () {
    final now = DateTime(2024, 1, 1);
    Flashcard fresh() => Flashcard(
      id: 'fresh',
      word: 'ねこ',
      translation: 'kot',
      createdAt: now,
      nextReview: now,
    );

    expect(applySm2(fresh(), qualityBad, now).intervalDays, 1);
    expect(applySm2(fresh(), qualityHard, now).intervalDays, 2);
    expect(applySm2(fresh(), qualityGood, now).intervalDays, 3);
    expect(applySm2(fresh(), qualityEasy, now).intervalDays, 4);
  });

  test('Two very good answers lead to eight days', () {
    final now = DateTime(2024, 1, 1);
    var card = Flashcard(
      id: 'easy',
      word: 'ねこ',
      translation: 'kot',
      createdAt: now,
      nextReview: now,
    );
    card = applySm2(card, qualityEasy, now);
    expect(card.intervalDays, 4);
    card = applySm2(card, qualityEasy, now.add(const Duration(days: 4)));
    expect(card.intervalDays, 8);
  });

  test('Session takes a third of the deck and new cards first', () {
    final library = FlashcardLibrary.instance;
    final deck = library.createDeck('Sesja testowa')!;
    final now = DateTime(2024, 1, 1);
    try {
      for (var index = 0; index < 9; index++) {
        library.add('slowo$index', 'word$index', now: now, deckId: deck.id);
      }

      final session = library.sessionCards(now, deckId: deck.id);
      expect(session.length, 3);
      expect(session.every((card) => card.repetitions == 0), isTrue);

      for (final card in [...library.cardsForDeck(deck.id)]) {
        library.review(card, qualityGood, now: now);
      }
      final afterReview = library.sessionCards(now, deckId: deck.id);
      expect(afterReview.length, 3);
      expect(afterReview.every((card) => card.repetitions > 0), isTrue);

      final later = library.sessionCards(
        now.add(const Duration(days: 5)),
        deckId: deck.id,
      );
      expect(later.length, 3);
      expect(later.every((card) => card.repetitions > 0), isTrue);
    } finally {
      library.removeDeck(deck.id);
    }
  });

  test('Flashcard library adds, dedupes and reviews', () {
    final library = FlashcardLibrary.instance;
    final now = DateTime(2024, 2, 1);
    final before = library.cards.length;

    expect(library.add('ねこ', 'kot', now: now), isTrue);
    expect(library.add('ねこ', 'kot', now: now), isFalse);

    final card = library.cards.firstWhere((item) => item.word == 'ねこ');
    expect(library.dueCards(now).length, 1);

    library.review(card, qualityEasy, now: now);
    final updated = library.cards.firstWhere((item) => item.id == card.id);
    expect(updated.intervalDays, 4);
    expect(library.dueCards(now), isEmpty);

    library.remove(updated);
    expect(library.cards.length, before);
  });

  test('Anki import parses exported word lists', () {
    final tsv = parseAnkiExport('ねこ\tkot\nいぬ\tpies');
    expect(tsv.length, 2);
    expect(tsv.first.word, 'ねこ');
    expect(tsv.first.translation, 'kot');

    final csv = parseAnkiExport('Front,Back\n"sushi, rolls",sushi ryż');
    expect(csv.single.word, 'sushi, rolls');
    expect(csv.single.translation, 'sushi ryż');

    final json = parseAnkiExport(
      '[{"front":"<div>ねこ</div>","back":"kot&nbsp;"}]',
    );
    expect(json.single.word, 'ねこ');
    expect(json.single.translation, 'kot');

    final withGuid = parseAnkiExport('1700000000000\tねこ\tkot');
    expect(withGuid.single.word, 'ねこ');
    expect(withGuid.single.translation, 'kot');
  });

  test('Flashcard library keeps cards in separate decks', () {
    _resetFlashcards();
    try {
      final library = FlashcardLibrary.instance;
      final now = DateTime(2024, 3, 1);
      final deck = library.createDeck('Słowa A');
      expect(deck, isNotNull);
      expect(library.createDeck('Słowa A'), isNull);

      expect(library.renameDeck(deck!.id, 'Słowa B'), isTrue);
      expect(
        library.decks.firstWhere((item) => item.id == deck.id).name,
        'Słowa B',
      );
      expect(library.renameDeck(deck.id, 'Domyślna'), isFalse);

      expect(library.add('ねこ', 'kot', now: now), isTrue);
      expect(library.add('ねこ', 'kot', now: now, deckId: deck.id), isTrue);
      expect(library.add('ねこ', 'kot', now: now, deckId: deck.id), isFalse);
      expect(library.cardCountForDeck(deck.id), 1);
      expect(library.dueCards(now, deckId: deck.id).length, 1);
      expect(
        library.addMany(
          [
            (word: 'いぬ', translation: 'pies'),
            (word: 'いぬ', translation: 'pies'),
          ],
          deckId: deck.id,
          now: now,
        ),
        1,
      );

      expect(library.removeDeck(deck.id), isTrue);
      expect(library.hasDeck(deck.id), isFalse);
      expect(library.cardCountForDeck(deck.id), 0);
      expect(library.removeDeck(defaultDeckId), isFalse);
    } finally {
      _resetFlashcards();
    }
  });

  test('Flashcard library updates card data', () {
    _resetFlashcards();
    try {
      final library = FlashcardLibrary.instance;
      final now = DateTime(2024, 4, 1);
      library.add('ねこ', 'kot', now: now);
      final card = library.cards.first;

      expect(library.update(card, word: 'ねこちゃん', translation: 'kotek'), isTrue);
      final updated = library.cards.first;
      expect(updated.id, card.id);
      expect(updated.word, 'ねこちゃん');
      expect(updated.translation, 'kotek');
      expect(library.update(updated, deckId: 'brak'), isFalse);

      library.add('いぬ', 'pies', now: now);
      final other = library.cards.firstWhere((item) => item.word == 'いぬ');
      expect(
        library.update(other, word: 'ねこちゃん', translation: 'kotek'),
        isFalse,
      );
    } finally {
      _resetFlashcards();
    }
  });

  testWidgets('Admin filters and edits flashcards', (
    WidgetTester tester,
  ) async {
    _resetFlashcards();
    try {
      final library = FlashcardLibrary.instance;
      library.add('ねこ', 'kot');
      library.add('いぬ', 'pies');

      await _startApp(tester);

      await tester.tap(find.byTooltip('Panel administratora'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Fiszki'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fiszki'));
      await tester.pumpAndSettle();

      expect(find.text('ねこ'), findsOneWidget);
      expect(find.text('いぬ'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'いぬ');
      await tester.pumpAndSettle();

      expect(
        find.descendant(of: find.byType(ListView), matching: find.text('いぬ')),
        findsOneWidget,
      );
      expect(find.text('ねこ'), findsNothing);

      await tester.tap(find.byTooltip('Edytuj'));
      await tester.pumpAndSettle();

      await tester.enterText(_dialogFields().at(0), 'いぬさん');
      await tester.enterText(_dialogFields().at(1), 'piesek');
      await tester.pump();
      await tester.tap(find.text('Zapisz'));
      await tester.pumpAndSettle();

      expect(find.text('いぬさん'), findsOneWidget);
      final updated = library.cards.firstWhere((card) => card.word == 'いぬさん');
      expect(updated.translation, 'piesek');
    } finally {
      _resetFlashcards();
    }
  });

  test('Verb forms library stores optional forms', () {
    _resetVerbForms();
    try {
      final library = VerbFormsLibrary.instance;
      expect(
        library.add(
          polish: 'jeść',
          plain: 'たべる',
          group: VerbGroup.ichidan,
          masu: 'たべます',
          mashita: 'たべました',
          masen: 'たべません',
          masendeshita: 'たべませんでした',
          tai: 'たべたい',
        ),
        isTrue,
      );
      expect(library.add(polish: 'jeść', plain: 'たべる'), isFalse);

      final entry = library.items.single;
      expect(entry.group, VerbGroup.ichidan);
      expect(entry.availableForms, [
        VerbForm.masu,
        VerbForm.mashita,
        VerbForm.masen,
        VerbForm.masendeshita,
        VerbForm.tai,
      ]);
      expect(entry.valueFor(VerbForm.masu), 'たべます');
      expect(entry.valueFor(VerbForm.mashita), 'たべました');
      expect(entry.valueFor(VerbForm.masen), 'たべません');
      expect(entry.valueFor(VerbForm.masendeshita), 'たべませんでした');
      expect(entry.valueFor(VerbForm.tai), 'たべたい');
      expect(entry.valueFor(VerbForm.te), isEmpty);
    } finally {
      _resetVerbForms();
    }
  });

  test('Verb forms import parses groups and forms', () {
    final items = parseVerbFormsFile(
      'いちだん・ごだん、czasownik po polsku,forma prosta,forma masu,forma  te, forma nai\n'
      'いちだん、jeść、たべる、たべます、たべて、たべない\n'
      'ごだん、iść、いく、いきます、いって、いかない\n'
      'いちだん、jeść、たべる、たべます、たべて、たべない、'
      'たべました、たべません、たべませんでした、たべたい',
    );

    expect(items.length, 3);
    expect(items.first.group, VerbGroup.ichidan);
    expect(items.first.polish, 'jeść');
    expect(items.first.plain, 'たべる');
    expect(items.first.masu, 'たべます');
    expect(items.first.te, 'たべて');
    expect(items.first.nai, 'たべない');
    expect(items[1].group, VerbGroup.godan);
    expect(items[1].plain, 'いく');
    expect(items[2].mashita, 'たべました');
    expect(items[2].masen, 'たべません');
    expect(items[2].masendeshita, 'たべませんでした');
    expect(items[2].tai, 'たべたい');
  });

  testWidgets('Verb guess filters select what to guess', (
    WidgetTester tester,
  ) async {
    _resetVerbForms();
    try {
      VerbFormsLibrary.instance.add(
        polish: 'jeść',
        plain: 'たべる',
        group: VerbGroup.ichidan,
        masu: 'たべます',
        te: 'たべて',
        nai: 'たべない',
      );

      await _startApp(tester);
      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();

      expect(find.text('Grupa: いちだん'), findsOneWidget);
      expect(find.text('jeść'), findsOneWidget);

      final allChip = find
          .ancestor(
            of: find.text('Wszystkie'),
            matching: find.byType(Container),
          )
          .first;
      expect(
        (tester.widget<Container>(allChip).decoration! as BoxDecoration).color,
        const Color(0xFFF3E2C6),
      );

      await tester.tap(find.text('Wszystkie'));
      await tester.pumpAndSettle();
      expect(find.text('Zaznacz powyżej, co chcesz zgadywać.'), findsOneWidget);

      await tester.tap(find.text('～て'));
      await tester.pumpAndSettle();
      expect(find.text('Jak wygląda forma ～て?'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'たべて');
      await tester.pump();
      await tester.ensureVisible(find.text('Sprawdź'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sprawdź'));
      await tester.pumpAndSettle();
      expect(find.text('Dobrze!'), findsOneWidget);
      expect(find.textContaining('Proponowana odpowiedź:'), findsNothing);

      expect(find.text('～ない'), findsOneWidget);
      expect(find.text('Tłumaczenie'), findsNothing);
      expect(find.text('Grupa いちだん / ごだん'), findsNothing);
      expect(find.text('Grupa: いちだん'), findsOneWidget);
    } finally {
      _resetVerbForms();
    }
  });

  testWidgets('Verb import dialog documents all forms', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Zgadnij formę czasownika'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zgadnij formę czasownika'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Importuj z pliku'));
    await tester.pumpAndSettle();

    expect(find.textContaining('10 pól'), findsOneWidget);
    expect(find.textContaining('～ました'), findsWidgets);
    expect(find.textContaining('～ませんでした'), findsWidgets);
    expect(find.textContaining('たべたい'), findsOneWidget);
  });

  testWidgets('Admin adds verb forms and guess exercise checks answer', (
    WidgetTester tester,
  ) async {
    _resetVerbForms();
    try {
      await _startApp(tester);

      await tester.tap(find.byTooltip('Panel administratora'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dodaj czasownik'));
      await tester.pumpAndSettle();

      await tester.enterText(_dialogFields().at(0), 'jeść');
      await tester.enterText(_dialogFields().at(1), 'たべる');
      await tester.enterText(_dialogFields().at(2), 'たべます');
      await tester.enterText(_dialogFields().at(3), 'たべて');
      await tester.enterText(_dialogFields().at(4), 'たべない');
      await tester.tap(find.text('いちだん'));
      await tester.pump();
      await tester.tap(find.text('Dodaj'));
      await tester.pumpAndSettle();

      expect(find.text('Czasowniki: 1'), findsOneWidget);
      expect(find.textContaining('いちだん · たべる · jeść'), findsOneWidget);

      await tester.tap(find.byTooltip('Importuj z pliku'));
      await tester.pumpAndSettle();
      await tester.enterText(_dialogFields().first, 'ごだん、iść、いく、いきます、いって、いかない');
      await tester.pump();
      await tester.tap(find.text('Importuj'));
      await tester.pumpAndSettle();

      expect(find.text('Czasowniki: 2'), findsOneWidget);
      expect(find.textContaining('ごだん · いく · iść'), findsOneWidget);

      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Wróć'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.home_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();

      expect(find.byType(VerbFormGuessScreen), findsOneWidget);

      await tester.enterText(find.byType(TextField), _visibleVerbAnswer());
      await tester.pump();
      await tester.ensureVisible(find.text('Sprawdź'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sprawdź'));
      await tester.pumpAndSettle();

      expect(find.text('Dobrze!'), findsOneWidget);
      expect(find.textContaining('Proponowana odpowiedź:'), findsNothing);
    } finally {
      _resetVerbForms();
    }
  });

  testWidgets('Admin creates deck and imports Anki words', (
    WidgetTester tester,
  ) async {
    _resetFlashcards();
    try {
      await _startApp(tester);

      await tester.tap(find.byTooltip('Panel administratora'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Fiszki'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fiszki'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Nowa talia'));
      await tester.pumpAndSettle();
      await tester.enterText(_dialogFields().first, 'Anki');
      await tester.pump();
      await tester.tap(find.text('Utwórz'));
      await tester.pumpAndSettle();

      final deck = FlashcardLibrary.instance.decks.firstWhere(
        (item) => item.name == 'Anki',
      );
      expect(find.textContaining('Karty w talii "Anki"'), findsOneWidget);

      await tester.tap(find.byTooltip('Import z Anki'));
      await tester.pumpAndSettle();
      await tester.enterText(_dialogFields().first, 'ねこ\tkot\nいぬ\tpies');
      await tester.pump();
      await tester.tap(find.text('Importuj'));
      await tester.pumpAndSettle();

      expect(find.text('ねこ'), findsOneWidget);
      expect(find.text('kot'), findsOneWidget);
      expect(FlashcardLibrary.instance.cardsForDeck(deck.id).length, 2);
    } finally {
      _resetFlashcards();
    }
  });

  testWidgets('Flashcards screen trains chosen deck', (
    WidgetTester tester,
  ) async {
    _resetFlashcards();
    try {
      final library = FlashcardLibrary.instance;
      library.add('ねこ', 'kot');
      final deck = library.createDeck('Druga talia')!;
      library.add('いぬ', 'pies', deckId: deck.id);

      await _startApp(tester);

      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Fiszki'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fiszki'));
      await tester.pumpAndSettle();

      expect(find.text('kot'), findsOneWidget);
      expect(find.text('ねこ'), findsNothing);

      await tester.tap(find.byTooltip('Wybierz talię'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Druga talia').last);
      await tester.pumpAndSettle();

      expect(find.text('pies'), findsOneWidget);
      expect(find.text('いぬ'), findsNothing);
    } finally {
      _resetFlashcards();
    }
  });

  testWidgets('Flashcards review session works', (WidgetTester tester) async {
    final library = FlashcardLibrary.instance;
    final before = library.cards.length;
    library.add('ねこ', 'kot');

    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Fiszki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fiszki'));
    await tester.pumpAndSettle();

    expect(find.byType(FlashcardsScreen), findsOneWidget);
    expect(find.text('kot'), findsOneWidget);
    expect(find.text('ねこ'), findsNothing);

    await tester.tap(find.text('Pokaż japoński'));
    await tester.pumpAndSettle();

    expect(find.text('ねこ'), findsOneWidget);

    await tester.tap(find.text('Dobrze'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Wszystkie karty powtórzone'), findsOneWidget);

    for (final card in [...library.cards]) {
      library.remove(card);
    }
    expect(library.cards.length, before);
  });

  testWidgets('Flashcard session queue keeps a bad card for later', (
    WidgetTester tester,
  ) async {
    final library = FlashcardLibrary.instance;
    final deck = library.createDeck('Kolejka testowa')!;
    final now = DateTime.now();
    for (var index = 0; index < 12; index++) {
      library.add('slowo$index', 'word$index', now: now, deckId: deck.id);
    }

    try {
      await _startApp(tester);
      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Fiszki'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fiszki'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Wybierz talię'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kolejka testowa').last);
      await tester.pumpAndSettle();

      expect(find.textContaining('Do powtórki: 4'), findsOneWidget);
      expect(find.textContaining('Karty: 12'), findsOneWidget);
      expect(find.textContaining('Nowe karty: 12'), findsOneWidget);
      expect(find.textContaining('Do nauki: 0'), findsOneWidget);

      Future<void> rate(String label) async {
        await tester.tap(find.text('Pokaż japoński'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      await rate('Dobrze');
      expect(find.textContaining('Do powtórki: 3'), findsOneWidget);

      await rate('Słabo');
      expect(find.textContaining('Do powtórki: 3'), findsOneWidget);

      await rate('Dobrze');
      expect(find.textContaining('Do powtórki: 2'), findsOneWidget);

      await rate('Dobrze');
      expect(find.textContaining('Do powtórki: 1'), findsOneWidget);
    } finally {
      library.removeDeck(deck.id);
    }
  });

  testWidgets('Admin adds flashcard', (WidgetTester tester) async {
    final library = FlashcardLibrary.instance;
    final before = library.cards.length;

    await _startApp(tester);

    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Fiszki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fiszki'));
    await tester.pumpAndSettle();

    expect(find.text('Dodaj fiszkę'), findsOneWidget);

    await tester.tap(find.text('Dodaj fiszkę'));
    await tester.pumpAndSettle();

    await tester.enterText(_dialogFields().at(0), 'いぬ');
    await tester.enterText(_dialogFields().at(1), 'pies');
    await tester.pump();
    await tester.tap(find.text('Dodaj'));
    await tester.pumpAndSettle();

    expect(find.text('Fiszki: ${before + 1}'), findsOneWidget);

    final added = library.cards.firstWhere((card) => card.word == 'いぬ');
    library.remove(added);
  });

  test('Extra example sets are provided', () {
    expect(defaultExamples['adjectives']!.length, 10);
    expect(defaultExamples['demonstratives']!.length, 11);
    expect(defaultExamples['totemoAmari']!.length, 9);
    expect(defaultExamples['poniewazKara']!.length, 10);
  });

  test('Default examples cover educational topics', () {
    const keys = [
      'ichiban',
      'imasuArimasu',
      'pytania',
      'totemoAmari',
      'cosKiedys',
      'days',
      'months',
      'demonstratives',
      'numbers',
      'age',
      'hours',
      'minutes',
      'hourCount',
      'monthDay',
      'dayCount',
      'weekCount',
      'monthName',
      'monthCount',
      'yearCount',
      'classMachines',
      'classPeople',
      'classLong',
      'classFlat',
      'classRound',
      'classSquare',
      'classDrinks',
    ];

    for (final key in keys) {
      expect(defaultExamples[key], isNotNull, reason: key);
      expect(defaultExamples[key]!.isNotEmpty, isTrue, reason: key);
    }
  });
  test('Grammar lesson ids resolve for dedicated topics', () {
    expect(
      grammarTopicLessonId('Nominalizacja こと・の + が すき・じょうず'),
      'nominalizacja',
    );
    expect(
      grammarTopicLessonId('Dawanie, otrzymywanie, pożyczanie i uczenie'),
      'dawanieOtrzymywanie',
    );
    expect(grammarTopicLessonId('Położenie względem czegoś'), 'pozycja');
    expect(grammarTopicLessonId('Chęć robienia/posiadania'), 'tai');
    expect(grammarTopicLessonId('Zachęta/propozycja'), 'mashou');
    expect(grammarTopicLessonId('Porównywanie より・ほうが'), 'yori');
    expect(grammarTopicLessonId('～まえに – przed'), 'maeni');
    expect(grammarTopicLessonId('～とき – kiedy'), 'toki');
    expect(grammarTopicLessonId('Sposób robienia – ～かた'), 'kata');
  });

  testWidgets('Odgadnij ze słuchu opens listening screen', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Odgadnij ze słuchu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odgadnij ze słuchu'));
    await tester.pumpAndSettle();

    expect(find.byType(ListeningScreen), findsOneWidget);
    expect(find.textContaining('Brak materiałów dźwiękowych'), findsOneWidget);
  });

  test('Listening library stores and removes items', () {
    final library = ListeningLibrary.instance;
    final item = ListeningItem(
      word: 'ねこ',
      meaning: 'kot',
      audioPath: '/tmp/neko.mp3',
    );
    final before = library.items.length;

    library.add(item);
    expect(library.items.length, before + 1);

    library.remove(item);
    expect(library.items.length, before);
  });

  testWidgets('Liczbowe opens numbers screen with topics', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();

    expect(find.byType(NumbersScreen), findsOneWidget);
    expect(find.byType(SquareCategoryTile), findsNWidgets(2));
    expect(find.byType(FlipCategoryTile), findsNWidgets(18));
    expect(find.text('Liczby'), findsOneWidget);
    expect(find.text('Ilość razy'), findsOneWidget);
    expect(find.text('Wiek'), findsOneWidget);
    expect(find.text('Godziny'), findsOneWidget);
    expect(find.text('Minuty'), findsOneWidget);
    expect(find.text('Liczebniki porządkowe'), findsOneWidget);
    expect(find.text('Klasyfikatory maszyny'), findsOneWidget);
    expect(find.text('Klasyfikatory kanciaste'), findsOneWidget);
  });

  testWidgets('Ilość razy lesson shows counters and frequency', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);
    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ilość razy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ilość razy'));
    await tester.pumpAndSettle();

    expect(find.textContaining('じゅっかい'), findsWidgets);
    expect(find.text('Ile razy w tygodniu czytasz książkę?'), findsOneWidget);
    expect(find.textContaining('まいしゅう'), findsWidgets);
  });

  testWidgets('Ordinal numbers link to classifiers', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Liczebniki porządkowe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczebniki porządkowe'));
    await tester.pumpAndSettle();

    expect(find.textContaining('klasyfikator + め'), findsOneWidget);
    expect(find.text('３人目'), findsOneWidget);

    await tester.ensureVisible(find.text('Klasyfikatory ludzie'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Klasyfikatory ludzie'));
    await tester.pumpAndSettle();

    expect(find.text('Liczebnik na ludzi – 人 (にん / nin)'), findsOneWidget);
  });

  testWidgets('Liczby shows number tables', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczby'));
    await tester.pumpAndSettle();

    expect(find.text('Podstawowe liczby'), findsOneWidget);
    expect(find.text('きゅう　kyuu'), findsOneWidget);
    expect(find.text('ひゃく　hyaku'), findsOneWidget);
  });

  testWidgets('Weeks lesson shows hiragana with romaji', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Ilość tygodni'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ilość tygodni'));
    await tester.pumpAndSettle();

    expect(find.text('Tygodnie – 週間 (しゅうかん / shuukan)'), findsOneWidget);
    expect(find.text('いっしゅうかん　isshuukan'), findsOneWidget);
    expect(find.text('にしゅうかん　nishuukan'), findsOneWidget);
    expect(find.text('はっしゅうかん　hasshuukan'), findsOneWidget);
    expect(find.text('じゅういっしゅうかん　juuisshuukan'), findsOneWidget);
    expect(find.text('にじゅっしゅうかん　nijusshuukan'), findsOneWidget);
  });

  testWidgets('Classifier lesson shows counters', (WidgetTester tester) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Klasyfikatory maszyny'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Klasyfikatory maszyny'));
    await tester.pumpAndSettle();

    expect(find.textContaining('台 (だい / dai)'), findsOneWidget);
    expect(find.textContaining('何台'), findsOneWidget);
    expect(find.text('いちだい　ichidai'), findsOneWidget);
  });

  testWidgets('Number rows show hiragana and romaji without label', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wiek'));
    await tester.pumpAndSettle();

    expect(find.text('いっさい　issai'), findsOneWidget);
    expect(find.textContaining('romaji:'), findsNothing);
  });

  testWidgets('Number review prompts use Polish category forms', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wiek'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Powtórka'));
    await tester.pumpAndSettle();

    await advanceToPrompt(tester, find.text('1 rok'));
    expect(find.text('1 rok'), findsOneWidget);
  });

  testWidgets('Duration review uses 1 miesiąc prompt', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Ilość miesięcy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ilość miesięcy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Powtórka'));
    await tester.pumpAndSettle();

    await advanceToPrompt(tester, find.text('1 miesiąc'));
    expect(find.text('1 miesiąc'), findsOneWidget);
  });

  testWidgets('Ilość dni shows examples added in admin', (
    WidgetTester tester,
  ) async {
    _resetExamples();
    final id = numberTopicId('Ilość dni');
    expect(id, isNotNull);
    final adminEntry = allLessons().firstWhere(
      (lesson) => lesson.title == 'Ilość dni',
    );
    expect(adminEntry.id, id);
    ExamplesLibrary.instance.add(
      id!,
      const LessonExample(
        japanese: 'これはテストです。',
        romaji: 'Kore wa tesuto desu.',
        translation: 'To jest test.',
      ),
    );

    await _startApp(tester);
    await tester.tap(find.text('Nauka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Liczbowe'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ilość dni'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ilość dni'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.textContaining('これはテストです。'), findsOneWidget);

    _resetExamples();
  });

  testWidgets('Partykuły opens lesson screen with lesson and review tabs', (
    WidgetTester tester,
  ) async {
    await _openParticlesLesson(tester);

    expect(find.byType(ParticlesScreen), findsOneWidget);
    expect(find.text('Lekcja'), findsOneWidget);
    expect(find.text('Powtórka'), findsOneWidget);
    expect(find.textContaining('Podstawowe partykuły:'), findsOneWidget);
  });

  testWidgets('Examples tab shows sentences', (WidgetTester tester) async {
    await _openParticlesLesson(tester);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.text('わたしは がくせいです。'), findsOneWidget);
    expect(find.text('わたしも いきます。'), findsOneWidget);
    expect(find.text('Watashi wa gakusei desu.'), findsOneWidget);
    expect(find.text('Jestem studentem.'), findsOneWidget);
  });

  testWidgets('Particles examples come only from admin library', (
    WidgetTester tester,
  ) async {
    _resetExamples();
    for (final item in [...ExamplesLibrary.instance.forLesson('particles')]) {
      ExamplesLibrary.instance.remove('particles', item);
    }

    await _openParticlesLesson(tester);

    await tester.tap(find.text('Przykłady'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Brak przykładów'), findsOneWidget);

    _resetExamples();
  });

  testWidgets('Particle lesson shows expandable items', (
    WidgetTester tester,
  ) async {
    await _openParticlesLesson(tester);

    expect(find.textContaining('Rozwiń poniższe pozycje'), findsOneWidget);
    expect(find.byType(ExpandableInfoButton), findsNWidgets(10));
    expect(find.text('は (wa)', findRichText: true), findsOneWidget);

    await tester.ensureVisible(find.text('は (wa)', findRichText: true));
    await tester.pumpAndSettle();
    await tester.tap(find.text('は (wa)', findRichText: true));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Tematem zdania', findRichText: true),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('が (ga)', findRichText: true));
    await tester.pumpAndSettle();
    await tester.tap(find.text('が (ga)', findRichText: true));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('が połączenia'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('が połączenia'));
    await tester.pumpAndSettle();

    expect(find.text('すき'), findsOneWidget);
    expect(find.text('suki'), findsOneWidget);
    expect(find.text('lubić'), findsOneWidget);
    expect(
      find.textContaining('łączy się z niektórymi czasownikami'),
      findsWidgets,
    );
  });

  testWidgets('Pin lesson appears in quick review', (
    WidgetTester tester,
  ) async {
    PinLibrary.instance.remove('particles');
    await _openParticlesLesson(tester);

    await tester.tap(find.byTooltip('Przypnij do szybkiej powtórki'));
    await tester.pumpAndSettle();

    expect(PinLibrary.instance.isPinned('particles'), isTrue);

    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Wróć'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ćwiczenia'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Szybka powtórka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Szybka powtórka'));
    await tester.pumpAndSettle();

    expect(find.text('Partykuły'), findsOneWidget);
    expect(find.byType(FlipCategoryTile), findsNWidgets(1));

    await tester.tap(find.byTooltip('Nowa grupa'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Gramatyka');
    await tester.tap(find.text('Utwórz'));
    await tester.pumpAndSettle();

    expect(find.text('Gramatyka'), findsOneWidget);
    expect(find.text('0 lekcji'), findsOneWidget);

    final pinTile = find.byType(FlipCategoryTile).first;
    final from = tester.getCenter(pinTile);
    final to = tester.getCenter(find.text('Gramatyka'));
    await tester.drag(pinTile, to - from);
    await tester.pumpAndSettle();

    expect(find.text('Partykuły'), findsNothing);
    expect(find.text('1 lekcji'), findsOneWidget);

    await tester.tap(find.byTooltip('Usuń grupę'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Usuń'));
    await tester.pumpAndSettle();
    expect(find.text('Partykuły'), findsOneWidget);

    await tester.tap(find.byTooltip('Odepnij'));
    await tester.pumpAndSettle();

    expect(find.text('Odepiąć kartę?'), findsOneWidget);

    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();
    expect(find.text('Partykuły'), findsOneWidget);

    await tester.tap(find.byTooltip('Odepnij'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Odepnij'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Nie przypięto jeszcze'), findsOneWidget);
  });

  testWidgets('Lesson actions expand, collapse and return home', (
    WidgetTester tester,
  ) async {
    await _openParticlesLesson(tester);

    expect(
      find.textContaining('Tematem zdania', findRichText: true),
      findsNothing,
    );

    await tester.tap(find.text('Rozwiń wszystkie'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Tematem zdania', findRichText: true),
      findsOneWidget,
    );
    expect(
      find.textContaining('Oznacza podmiot zdania', findRichText: true),
      findsOneWidget,
    );

    await tester.tap(find.text('Zwiń wszystkie'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Tematem zdania', findRichText: true),
      findsNothing,
    );

    await tester.tap(find.byTooltip('Ekran główny').last);
    await tester.pumpAndSettle();

    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('Review accepts correct answer', (WidgetTester tester) async {
    await _openParticlesLesson(tester);

    await tester.tap(find.text('Powtórka'));
    await tester.pumpAndSettle();

    await advanceToPrompt(
      tester,
      find.textContaining('Jaka partykuła jest partykułą tematu'),
    );
    expect(
      find.textContaining('Jaka partykuła jest partykułą tematu'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField), 'wa');
    await tester.pump();
    await tester.tap(find.text('Sprawdź'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Proponowana odpowiedź: は'), findsOneWidget);
  });

  testWidgets('Review rejects wrong answer and shows the key', (
    WidgetTester tester,
  ) async {
    await _openParticlesLesson(tester);

    await tester.tap(find.text('Powtórka'));
    await tester.pumpAndSettle();

    await advanceToPrompt(
      tester,
      find.textContaining('Jaka partykuła jest partykułą tematu'),
    );

    await tester.enterText(find.byType(TextField), 'pytanie');
    await tester.pump();
    await tester.tap(find.text('Sprawdź'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Proponowana odpowiedź: は'), findsOneWidget);
    expect(find.text('Dobrze!'), findsNothing);
  });

  testWidgets('Verb guess accepts romaji answer', (WidgetTester tester) async {
    _resetVerbForms();
    try {
      VerbFormsLibrary.instance.add(
        polish: 'jeść',
        plain: 'たべる',
        group: VerbGroup.ichidan,
        te: 'たべて',
      );

      await _startApp(tester);
      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'tabete');
      await tester.pump();
      await tester.ensureVisible(find.text('Sprawdź'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sprawdź'));
      await tester.pumpAndSettle();

      expect(find.text('Dobrze!'), findsOneWidget);
    } finally {
      _resetVerbForms();
    }
  });

  test('Default verb forms are provided', () {
    expect(defaultVerbForms.length, 10);
    expect(defaultVerbForms.first.group, VerbGroup.godan);
    expect(defaultVerbForms.first.mashita, 'かきました');
    expect(defaultVerbForms.first.masen, 'かきません');
    expect(defaultVerbForms.first.masendeshita, 'かきませんでした');
    expect(defaultVerbForms.first.tai, 'かきたい');
    expect(defaultVerbForms.last.group, VerbGroup.ichidan);
    expect(defaultVerbForms.last.tai, 'おしえたい');
  });

  testWidgets('Verb guess shows Źle for a wrong answer', (
    WidgetTester tester,
  ) async {
    _resetVerbForms();
    try {
      VerbFormsLibrary.instance.add(
        polish: 'jeść',
        plain: 'たべる',
        group: VerbGroup.ichidan,
        te: 'たべて',
      );

      await _startApp(tester);
      await tester.tap(find.text('Ćwiczenia'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zgadnij formę czasownika'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'zła odpowiedź');
      await tester.pump();
      await tester.ensureVisible(find.text('Sprawdź'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sprawdź'));
      await tester.pumpAndSettle();

      expect(find.text('Źle'), findsOneWidget);
      expect(find.textContaining('Proponowana odpowiedź: たべて'), findsOneWidget);
    } finally {
      _resetVerbForms();
    }
  });

  test('Default question and sentence sets are provided', () {
    expect(defaultQuestions.length, 13);
    expect(defaultQuestions.first.polish, 'O której się obudziłeś?');
    expect(defaultQuestions.first.japanese, 'なんじに　おきましたか');

    expect(defaultSentences.length, 14);
    expect(defaultSentences.first.polish, 'To jest książka Suzukiego.');
    expect(defaultSentences.first.japanese, 'kore wa suzuki-san no hon desu.');
  });

  test('Default flashcard decks parse and can be removed', () {
    expect(defaultFlashcardDecks.length, 3);

    final lessons = defaultFlashcardDecks.first;
    expect(lessons.name, 'Lekcje Japoński');
    final items = lessons.items();
    expect(items.length, greaterThan(150));
    expect(items.first.translation, contains('osoba'));
    expect(items.first.word, contains('あの'));
    expect(defaultFlashcardDecks[1].items().length, greaterThan(50));
    expect(defaultFlashcardDecks[2].items().length, greaterThan(100));

    final library = FlashcardLibrary.instance;
    final deck = library.createDeck('Talia do usunięcia')!;
    expect(library.removeDeck(deck.id), isTrue);
    expect(library.hasDeck(deck.id), isFalse);
  });

  test('Deleted examples are not restored on reload', () async {
    SharedPreferences.setMockInitialValues({
      'examples_initialized_v1': true,
      'particle_examples_v3': true,
      'examples_v1': jsonEncode({
        'particles': [
          {
            'japanese': 'テストだけ',
            'romaji': 'tesuto dake',
            'translation': 'Tylko test',
          },
        ],
        'mashou': <dynamic>[],
      }),
    });

    final library = ExamplesLibrary.instance;
    await library.load();

    expect(library.forLesson('particles').length, 1);
    expect(library.forLesson('mashou'), isEmpty);
  });

  test('Deleted grammar guess defaults are not restored on reload', () async {
    SharedPreferences.setMockInitialValues({
      'grammar_guess_initialized_v1': true,
      'grammar_guess_v1': jsonEncode([
        {'sentence': 'テストだけ', 'grammar': 'テスト', 'translation': 'Tylko test'},
      ]),
    });

    final library = GrammarGuessLibrary.instance;
    await library.load();

    expect(library.items.length, 1);
    expect(library.items.first.sentence, 'テストだけ');
  });

  test('Answers accept hiragana or romaji', () {
    expect(AnswerMatcher.matches('ichinichi', 'いちにち'), isTrue);
    expect(AnswerMatcher.matches('いちにち', 'いちにち'), isTrue);
    expect(AnswerMatcher.matches('ICHI NICHI', 'いちにち'), isTrue);
    expect(AnswerMatcher.matches(' tabete。', 'たべて'), isTrue);
    expect(AnswerMatcher.matches('taberu', 'たべて'), isFalse);

    const question = LessonQuestion(prompt: 'x', answer: 'いちにち');
    expect(question.accepts('ichinichi'), isTrue);
  });

  test('Listening library updates items', () {
    final library = ListeningLibrary.instance;
    final item = ListeningItem(word: 'ねこ', meaning: 'kot', audioPath: 'a.mp3');
    library.add(item);

    final updated = ListeningItem(
      word: 'いぬ',
      meaning: 'pies',
      audioPath: 'b.mp3',
    );
    library.update(item, updated);

    expect(library.items.length, 1);
    expect(library.items.single.word, 'いぬ');
    expect(library.items.single.meaning, 'pies');
    library.remove(updated);
  });

  test('In-app state snapshots save, restore and delete', () async {
    SharedPreferences.setMockInitialValues({
      'examples_initialized_v1': true,
      'examples_v1': jsonEncode({
        'particles': [
          {
            'japanese': 'テストだけ',
            'romaji': 'tesuto dake',
            'translation': 'Tylko test',
          },
        ],
      }),
    });

    final snapshot = await saveSnapshot('przed zmianami');
    expect(snapshot.name, 'przed zmianami');
    expect((await listSnapshots()).length, 1);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('examples_v1', '[]');
    await restoreSnapshot(snapshot.id);

    final restored = await SharedPreferences.getInstance();
    expect(restored.getString('examples_v1'), contains('テストだけ'));

    await deleteSnapshot(snapshot.id);
    expect(await listSnapshots(), isEmpty);
  });

  test('State export falls back when path provider is unavailable', () async {
    SharedPreferences.setMockInitialValues({'examples_initialized_v1': true});

    final file = await exportState();
    expect(await file.readAsString(), contains('nihingolab-state'));
    file.deleteSync();
  });

  test('State backup exports and imports preferences', () async {
    SharedPreferences.setMockInitialValues({
      'examples_initialized_v1': true,
      'examples_v1': jsonEncode({
        'particles': [
          {
            'japanese': 'テストだけ',
            'romaji': 'tesuto dake',
            'translation': 'Tylko test',
          },
        ],
      }),
      'questions_v1': jsonEncode([
        {'japanese': 'テスト', 'polish': 'Test'},
      ]),
    });

    final file = await exportState(directory: Directory.systemTemp);
    expect(await file.readAsString(), contains('examples_initialized_v1'));
    expect(await file.readAsString(), contains('questions_v1'));

    SharedPreferences.setMockInitialValues({'examples_v1': '[]'});
    await importState(file);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('examples_initialized_v1'), isTrue);
    expect(prefs.getString('questions_v1'), contains('Test'));
    file.deleteSync();
  });

  testWidgets('Remote lists panel shows ready presets', (
    WidgetTester tester,
  ) async {
    await _startApp(tester);
    await tester.tap(find.byTooltip('Panel administratora'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Listy z internetu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Listy z internetu'));
    await tester.pumpAndSettle();

    expect(find.text('Pytania'), findsOneWidget);
    expect(find.text('Zdania'), findsOneWidget);
    expect(find.text('143 elementów'), findsOneWidget);
    expect(find.text('260 elementów'), findsOneWidget);
    expect(find.text('413 elementów'), findsOneWidget);
    expect(find.text('134 elementów'), findsOneWidget);
  });

  test('Remote list parser accepts raw and JSONBin envelopes', () {
    const raw = '[{"jp":"なんじに　おきましたか","pl":"O której się obudziłeś?"}]';
    final rawPairs = parseRemoteList(raw);
    expect(rawPairs.length, 1);
    expect(rawPairs.first.japanese, 'なんじに　おきましたか');
    expect(rawPairs.first.polish, 'O której się obudziłeś?');

    final wrapped =
        '{"record":[{"jp":"なにをしましたか","pl":"Co dzisiaj robiłaś?"}],'
        '"metadata":{"id":"test"}}';
    final wrappedPairs = parseRemoteList(wrapped);
    expect(wrappedPairs.length, 1);
    expect(wrappedPairs.first.japanese, 'なにをしましたか');

    expect(
      () => parseRemoteList('{"other":[]}'),
      throwsA(isA<FormatException>()),
    );

    final arrayPairs = parseRemoteList(
      '[["くるま","kuruma","samochód"],["クルマ","kuruma","samochód"]]',
    );
    expect(arrayPairs.length, 2);
    expect(arrayPairs.first.japanese, 'くるま');
    expect(arrayPairs.first.polish, 'samochód');

    expect(
      remoteListPresets.map((preset) => preset.id),
      containsAll([
        'conversation_questions',
        'no_sentences',
        'hiragana_words',
        'katakana_words',
      ]),
    );
    expect(remoteListPresets.length, 4);
    expect(
      remoteListPresets
          .firstWhere((preset) => preset.id == 'hiragana_words')
          .url,
      contains('lists/hiragana.json'),
    );
    expect(
      remoteListPresets
          .firstWhere((preset) => preset.id == 'katakana_words')
          .url,
      contains('lists/katakana.json'),
    );
  });
}
