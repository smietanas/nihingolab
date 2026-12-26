import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'components/kana_input_accessory.dart';
import 'components/quick_forms_drawer.dart';
import 'components/update_gate.dart';
import 'navigation.dart';
import 'data/app_settings.dart';
import 'data/examples_library.dart';
import 'data/flashcard_library.dart';
import 'data/kanji_library.dart';
import 'data/kana_word_library.dart';
import 'data/grammar_guess_library.dart';
import 'data/listening_library.dart';
import 'data/pin_library.dart';
import 'data/questions_library.dart';
import 'data/review_groups_library.dart';
import 'data/sentences_library.dart';
import 'data/verb_forms_library.dart';
import 'screens/main_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSettings.instance.load();
  await SentencesLibrary.instance.load();
  await QuestionsLibrary.instance.load();
  await ListeningLibrary.instance.load();
  await ExamplesLibrary.instance.load();
  await GrammarGuessLibrary.instance.load();
  await PinLibrary.instance.load();
  await ReviewGroupsLibrary.instance.load();
  await FlashcardLibrary.instance.load();
  await VerbFormsLibrary.instance.load();
  await KanjiLibrary.instance.load();
  await KanaWordLibrary.instance.load();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppSettings.instance,
      builder: (context, _) => _PersistenceFlush(
        child: MaterialApp(
          title: 'NihingoLab',
          navigatorKey: appNavigatorKey,
          theme: AppTheme.light(),
          initialRoute: '/welcome',
          builder: (context, child) {
            Widget content = KanaInputAccessory(
              child: QuickFormsDrawer(
                child: UpdateGate(child: child ?? const SizedBox.shrink()),
              ),
            );

            if (!kIsWeb) return content;

            return LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 900;
                final scale = constraints.maxWidth >= 1400 ? 1.45 : 1.3;
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: wide
                        ? TextScaler.linear(scale)
                        : TextScaler.noScaling,
                  ),
                  child: Container(
                    color: const Color(0xFFF3E2C6),
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: wide ? 1200.0 : constraints.maxWidth,
                      ),
                      child: content,
                    ),
                  ),
                );
              },
            );
          },
          routes: {
            '/welcome': (_) => const WelcomeScreen(),
            '/main': (_) => const MainScreen(),
          },
        ),
      ),
    );
  }
}

class _PersistenceFlush extends StatefulWidget {
  const _PersistenceFlush({required this.child});

  final Widget child;

  @override
  State<_PersistenceFlush> createState() => _PersistenceFlushState();
}

class _PersistenceFlushState extends State<_PersistenceFlush>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      unawaited(
        Future.wait([
          ExamplesLibrary.instance.flush(),
          GrammarGuessLibrary.instance.flush(),
          ListeningLibrary.instance.flush(),
          QuestionsLibrary.instance.flush(),
          SentencesLibrary.instance.flush(),
          VerbFormsLibrary.instance.flush(),
          FlashcardLibrary.instance.flush(),
        ]),
      );
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
