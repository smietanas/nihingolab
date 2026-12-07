import 'dart:math';

import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

import '../../components/bottom_menu.dart';
import '../../components/expandable_info_button.dart';
import '../../components/particle_text.dart';
import '../../data/app_settings.dart';
import '../../data/examples_library.dart';
import '../../data/lesson_catalog.dart';
import '../../data/pin_library.dart';
import '../../models/lesson.dart';
import '../admin/lesson_admin_screen.dart';

const Color _accent = AppColors.accent;
const Color _border = AppColors.border;
const Color _text = AppColors.text;

const List<String> _defaultTabLabels = ['Lekcja', 'Przykłady', 'Powtórka'];

class LessonLayout extends StatefulWidget {
  const LessonLayout({
    super.key,
    required this.lesson,
    required this.lessonId,
    this.lessonContent,
    this.manualQuestionsOnly = false,
  });

  final Lesson lesson;
  final String lessonId;
  final Widget? lessonContent;
  final bool manualQuestionsOnly;

  @override
  State<LessonLayout> createState() => _LessonLayoutState();
}

class _LessonLayoutState extends State<LessonLayout> {
  final Set<int> _expandedSections = <int>{};

  int _tabIndex = 0;

  bool get _allExpanded =>
      widget.lesson.sections.isNotEmpty &&
      _expandedSections.length == widget.lesson.sections.length;

  void _toggleSection(int index) {
    setState(() {
      if (!_expandedSections.remove(index)) {
        _expandedSections.add(index);
      }
    });
  }

  void _expandAll() {
    setState(() {
      _expandedSections.addAll(
        List<int>.generate(widget.lesson.sections.length, (index) => index),
      );
    });
  }

  void _collapseAll() {
    if (_expandedSections.isEmpty) {
      return;
    }

    setState(_expandedSections.clear);
  }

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
                      child: _SegmentedTabBar(
                        index: _tabIndex,
                        onChanged: (index) =>
                            setState(() => _tabIndex = index),
                      ),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            settings: const RouteSettings(name: '/admin'),
                            builder: (_) => LessonAdminScreen(
                              lesson: lessonInfoFor(
                                widget.lessonId,
                                title: widget.lesson.title,
                              ),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_circle_outline_rounded),
                      color: _accent,
                      tooltip: 'Dodaj przykład do tej lekcji',
                    ),
                    AnimatedBuilder(
                      animation: PinLibrary.instance,
                      builder: (context, _) {
                        final pinned = PinLibrary.instance.isPinned(
                          widget.lessonId,
                        );
                        return IconButton(
                          onPressed: () => PinLibrary.instance.toggle(
                            PinnedLesson(
                              id: widget.lessonId,
                              title: widget.lesson.title,
                            ),
                          ),
                          icon: Icon(
                            pinned
                                ? Icons.push_pin
                                : Icons.push_pin_outlined,
                          ),
                          color: _accent,
                          tooltip: pinned
                              ? 'Odepnij od szybkiej powtórki'
                              : 'Przypnij do szybkiej powtórki',
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: IndexedStack(
                  index: _tabIndex,
                  children: [
                    widget.lessonContent ??
                        _LessonView(
                          lesson: widget.lesson,
                          expandedSections: _expandedSections,
                          onToggleSection: _toggleSection,
                        ),
                    _ExamplesView(
                      lesson: widget.lesson,
                      lessonId: widget.lessonId,
                    ),
                    _ReviewView(
                      lesson: widget.lesson,
                      lessonId: widget.lessonId,
                      manualQuestionsOnly: widget.manualQuestionsOnly,
                    ),
                  ],
                ),
              ),
              if (_tabIndex == 0 && widget.lesson.sections.isNotEmpty)
                _LessonActionsBar(
                  canExpand: !_allExpanded,
                  canCollapse: _expandedSections.isNotEmpty,
                  onExpandAll: _expandAll,
                  onCollapseAll: _collapseAll,
                  onGoHome: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                ),
               const BottomMenu(),
             ],
          ),
        ),
      ),
    );
  }
}

class _LessonActionsBar extends StatelessWidget {
  const _LessonActionsBar({
    required this.canExpand,
    required this.canCollapse,
    required this.onExpandAll,
    required this.onCollapseAll,
    required this.onGoHome,
  });

  final bool canExpand;
  final bool canCollapse;
  final VoidCallback onExpandAll;
  final VoidCallback onCollapseAll;
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = OutlinedButton.styleFrom(
      foregroundColor: _accent,
      disabledForegroundColor: _accent.withValues(alpha: 0.35),
      side: const BorderSide(color: _border),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: canExpand ? onExpandAll : null,
              style: buttonStyle,
              child: const Text(
                'Rozwiń wszystkie',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton(
              onPressed: canCollapse ? onCollapseAll : null,
              style: buttonStyle,
              child: const Text(
                'Zwiń wszystkie',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: onGoHome,
            tooltip: 'Ekran główny',
            icon: const Icon(Icons.home_rounded),
            style: IconButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: _accent,
              padding: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentedTabBar extends StatelessWidget {
  const _SegmentedTabBar({required this.index, required this.onChanged});

  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          for (var itemIndex = 0;
              itemIndex < _defaultTabLabels.length;
              itemIndex++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(itemIndex),
              child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: itemIndex == index ? _accent : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          _defaultTabLabels[itemIndex],
                          maxLines: 1,
                          style: TextStyle(
                            color: itemIndex == index
                                ? Colors.white
                                : _accent,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LessonView extends StatelessWidget {
  const _LessonView({
    required this.lesson,
    required this.expandedSections,
    required this.onToggleSection,
  });

  final Lesson lesson;
  final Set<int> expandedSections;
  final ValueChanged<int> onToggleSection;

  @override
  Widget build(BuildContext context) {
    final descriptionParts = lesson.description.split('\n\n');

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 16, 28, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _border),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.withValues(alpha: 0.1),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                for (var index = 0;
                    index < descriptionParts.length;
                    index++) ...[
                  if (descriptionParts[index].startsWith('Podstawowe partykuły:'))
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: ParticleText(
                        text: descriptionParts[index],
                        style: const TextStyle(
                          color: _text,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    )
                  else
                    ParticleText(
                      text: descriptionParts[index],
                      style: const TextStyle(
                        color: _text,
                        fontSize: 15.5,
                        height: 1.65,
                      ),
                    ),
                  if (index != descriptionParts.length - 1)
                    const SizedBox(height: 12),
                ],
              ],
            ),
          ),
          if (lesson.sections.isNotEmpty) ...[
            const SizedBox(height: 20),
            for (var index = 0; index < lesson.sections.length; index++) ...[
              ExpandableInfoButton(
                icon: lesson.sections[index].icon,
                title: lesson.sections[index].title,
                subtitle: lesson.sections[index].shortDescription,
                details: lesson.sections[index].longDescription,
                expanded: expandedSections.contains(index),
                  onTap: () => onToggleSection(index),
                  connectionsTitle: lesson.sections[index].connectionsTitle,
                  connectionGroups: lesson.sections[index].connectionGroups,
                  particleDetails: lesson.sections[index].particleDetails,
                ),
              if (index != lesson.sections.length - 1)
                const SizedBox(height: 12),
            ],
          ],
        ],
      ),
    );
  }
}

class _ExamplesView extends StatelessWidget {
  const _ExamplesView({required this.lesson, required this.lessonId});

  final Lesson lesson;
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final library = ExamplesLibrary.instance;

    return AnimatedBuilder(
      animation: library,
      builder: (context, _) {
        final examples = library.forLesson(lessonId);

        if (examples.isEmpty) {
          return Center(
            child: Text(
              'Brak przykładów. Dodaj je w panelu administratora.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _text.withValues(alpha: 0.7),
                fontSize: 15,
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 16, 28, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (
                var index = 0;
                index < examples.length;
                index++
              ) ...[
                _ExampleCard(example: examples[index], number: index + 1),
                if (index != examples.length - 1)
                  const SizedBox(height: 12),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({required this.example, required this.number});

  final LessonExample example;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.creamDark,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$number',
              style: const TextStyle(
                color: _accent,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  example.japanese,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                if (example.romaji.trim().isNotEmpty &&
                    AppSettings.instance.showRomaji) ...[
                  const SizedBox(height: 2),
                  Text(
                    example.romaji,
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.7),
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                const SizedBox(height: 3),
                Text(
                  example.translation,
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14.5,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewView extends StatefulWidget {
  const _ReviewView({
    required this.lesson,
    required this.lessonId,
    required this.manualQuestionsOnly,
  });

  final Lesson lesson;
  final String lessonId;
  final bool manualQuestionsOnly;

  @override
  State<_ReviewView> createState() => _ReviewViewState();
}

class _ReviewViewState extends State<_ReviewView> {
  final TextEditingController _controller = TextEditingController();

  int _questionIndex = 0;
  bool? _isCorrect;
  List<LessonQuestion> _questions = <LessonQuestion>[];

  @override
  void initState() {
    super.initState();
    _buildQuestions();
    ExamplesLibrary.instance.addListener(_onLibraryChanged);
  }

  @override
  void dispose() {
    ExamplesLibrary.instance.removeListener(_onLibraryChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onLibraryChanged() {
    if (mounted) {
      setState(() {
        _buildQuestions();
      });
    }
  }

  void _buildQuestions() {
    final examples = widget.manualQuestionsOnly
        ? <LessonExample>[]
        : ExamplesLibrary.instance.forLesson(widget.lessonId);

    final generated = [
      for (final example in examples)
        LessonQuestion(
          prompt: 'Przetłumacz: ${example.translation}',
          answer: example.japanese,
        ),
    ];

    final all = [
      ...widget.lesson.questions,
      ...generated.where(
        (question) => !widget.lesson.questions.any(
          (existing) =>
              existing.prompt == question.prompt &&
              existing.answer == question.answer,
        ),
      ),
    ];
    _questions = List<LessonQuestion>.from(all)..shuffle(Random());
    _questionIndex = 0;
  }

  LessonQuestion get _question => _questions[_questionIndex];

  bool get _hasNext => _questionIndex < _questions.length - 1;

  bool get _isFinished => _isCorrect == true && !_hasNext;

  void _check() {
    FocusScope.of(context).unfocus();
    setState(() => _isCorrect = _question.accepts(_controller.text));
  }

  void _nextQuestion() {
    setState(() {
      _questionIndex++;
      _controller.clear();
      _isCorrect = null;
    });
  }

  void _restart() {
    setState(() {
      _buildQuestions();
      _controller.clear();
      _isCorrect = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Brak pytań. Dodaj zdania w panelu administratora, '
            'aby ćwiczyć powtórkę.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _text.withValues(alpha: 0.75),
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ),
      );
    }

    if (_questionIndex >= _questions.length) {
      _questionIndex = 0;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 16, 28, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Pytanie ${_questionIndex + 1} z ${_questions.length}',
            style: TextStyle(
              color: _accent.withValues(alpha: 0.8),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _border),
            ),
            child: Text(
              _question.prompt,
              style: const TextStyle(
                color: _text,
                fontSize: 17,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            cursorColor: _accent,
            style: const TextStyle(color: _text, fontSize: 16),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _check(),
            decoration: InputDecoration(
              hintText: 'Wpisz odpowiedź',
              hintStyle: TextStyle(color: _text.withValues(alpha: 0.45)),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: _border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: _border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: _accent, width: 1.6),
              ),
            ),
          ),
          if (_isCorrect != null) ...[
            const SizedBox(height: 16),
            _AnswerFeedback(
              correctAnswer: _question.answer,
            ),
          ],
          const SizedBox(height: 16),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) => FilledButton(
              onPressed: value.text.trim().isEmpty ? null : _check,
              style: FilledButton.styleFrom(
                backgroundColor: _accent,
                disabledBackgroundColor: _accent.withValues(alpha: 0.3),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('Sprawdź'),
            ),
          ),
          if (_isCorrect != null && _hasNext) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _nextQuestion,
              style: OutlinedButton.styleFrom(
                foregroundColor: _accent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: _border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('Następne pytanie'),
            ),
          ],
          if (_isFinished) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: _restart,
              style: TextButton.styleFrom(foregroundColor: _accent),
              child: const Text('Zacznij od nowa'),
            ),
          ],
        ],
      ),
    );
  }
}

class _AnswerFeedback extends StatelessWidget {
  const _AnswerFeedback({required this.correctAnswer});

  final String correctAnswer;

  @override
  Widget build(BuildContext context) {
    final foreground = AppColors.text;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            color: AppColors.accent,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Poprawna odpowiedź: $correctAnswer',
              style: TextStyle(
                color: foreground,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
