import 'dart:math';

import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../data/verb_forms_library.dart';
import '../../models/verb_form_entry.dart';
import '../../theme/app_theme.dart';
import '../../utils/answer_matcher.dart';

enum _GuessOption {
  masu('～ます'),
  te('～て'),
  nai('～ない'),
  mashita('～ました'),
  masen('～ません'),
  masendeshita('～ませんでした'),
  tai('～たい');

  const _GuessOption(this.label);

  final String label;
}

class VerbFormGuessScreen extends StatefulWidget {
  const VerbFormGuessScreen({super.key});

  @override
  State<VerbFormGuessScreen> createState() => _VerbFormGuessScreenState();
}

class _VerbFormGuessScreenState extends State<VerbFormGuessScreen> {
  final VerbFormsLibrary _library = VerbFormsLibrary.instance;
  final TextEditingController _controller = TextEditingController();
  final Set<_GuessOption> _selected = <_GuessOption>{
    ..._GuessOption.values,
  };

  int _questionIndex = 0;
  bool? _isCorrect;
  List<({VerbFormEntry entry, _GuessOption option})> _questions =
      <({VerbFormEntry entry, _GuessOption option})>[];

  bool get _allSelected => _GuessOption.values.every(_selected.contains);

  void _shuffleQuestions() {
    _questions = _buildQuestions()..shuffle(Random());
    _questionIndex = 0;
    _isCorrect = null;
    _controller.clear();
  }

  List<({VerbFormEntry entry, _GuessOption option})> _buildQuestions() {
    final questions = <({VerbFormEntry entry, _GuessOption option})>[];
    for (final entry in _library.items) {
      if (_selected.contains(_GuessOption.masu) &&
          entry.hasForm(VerbForm.masu)) {
        questions.add((entry: entry, option: _GuessOption.masu));
      }
      if (_selected.contains(_GuessOption.te) && entry.hasForm(VerbForm.te)) {
        questions.add((entry: entry, option: _GuessOption.te));
      }
      if (_selected.contains(_GuessOption.nai) && entry.hasForm(VerbForm.nai)) {
        questions.add((entry: entry, option: _GuessOption.nai));
      }
      if (_selected.contains(_GuessOption.mashita) &&
          entry.hasForm(VerbForm.mashita)) {
        questions.add((entry: entry, option: _GuessOption.mashita));
      }
      if (_selected.contains(_GuessOption.masen) &&
          entry.hasForm(VerbForm.masen)) {
        questions.add((entry: entry, option: _GuessOption.masen));
      }
      if (_selected.contains(_GuessOption.masendeshita) &&
          entry.hasForm(VerbForm.masendeshita)) {
        questions.add((entry: entry, option: _GuessOption.masendeshita));
      }
      if (_selected.contains(_GuessOption.tai) && entry.hasForm(VerbForm.tai)) {
        questions.add((entry: entry, option: _GuessOption.tai));
      }
    }
    return questions;
  }

  ({VerbFormEntry entry, _GuessOption option})? get _current {
    final questions = _questions;
    if (questions.isEmpty) {
      return null;
    }
    if (_questionIndex >= questions.length) {
      _questionIndex = 0;
    }
    return questions[_questionIndex];
  }

  @override
  void initState() {
    super.initState();
    _library.addListener(_onLibraryChanged);
    _shuffleQuestions();
  }

  @override
  void dispose() {
    _library.removeListener(_onLibraryChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onLibraryChanged() {
    if (!mounted) {
      return;
    }
    setState(_shuffleQuestions);
  }

  String _answerFor(VerbFormEntry entry, _GuessOption option) {
    return switch (option) {
      _GuessOption.masu => entry.masu,
      _GuessOption.te => entry.te,
      _GuessOption.nai => entry.nai,
      _GuessOption.mashita => entry.mashita,
      _GuessOption.masen => entry.masen,
      _GuessOption.masendeshita => entry.masendeshita,
      _GuessOption.tai => entry.tai,
    };
  }

  String _promptFor(_GuessOption option) {
    return switch (option) {
      _GuessOption.masu => 'Jak wygląda forma ～ます?',
      _GuessOption.te => 'Jak wygląda forma ～て?',
      _GuessOption.nai => 'Jak wygląda forma ～ない?',
      _GuessOption.mashita => 'Jak wygląda forma ～ました?',
      _GuessOption.masen => 'Jak wygląda forma ～ません?',
      _GuessOption.masendeshita => 'Jak wygląda forma ～ませんでした?',
      _GuessOption.tai => 'Jak wygląda forma ～たい?',
    };
  }

  void _toggleOption(_GuessOption option) {
    setState(() {
      if (!_selected.remove(option)) {
        _selected.add(option);
      }
      _shuffleQuestions();
    });
  }

  void _toggleAll() {
    setState(() {
      if (_selected.isNotEmpty) {
        _selected.clear();
      } else {
        _selected.addAll(_GuessOption.values);
      }
      _shuffleQuestions();
    });
  }

  void _check() {
    final question = _current;
    if (question == null) {
      return;
    }
    FocusScope.of(context).unfocus();
    final expected = _answerFor(question.entry, question.option).trim();
    final answer = _controller.text.trim();
    setState(
      () => _isCorrect = AnswerMatcher.matches(answer, expected),
    );
  }

  void _next() {
    setState(() {
      if (_questionIndex >= _questions.length - 1) {
        _shuffleQuestions();
      } else {
        _questionIndex++;
        _isCorrect = null;
        _controller.clear();
      }
    });
  }

  void _restart() {
    setState(_shuffleQuestions);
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
                      color: AppColors.accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        'Zgadnij formę czasownika',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _library,
                  builder: (context, _) => Column(
                    children: [
                      _buildFilters(),
                      Expanded(child: _buildQuestionArea()),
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

  Widget _buildFilters() {
    return Container(
      margin: const EdgeInsets.fromLTRB(28, 0, 28, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Co zgadywać:',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _optionChip('Wszystkie', _allSelected, _toggleAll),
              for (final option in _GuessOption.values)
                _optionChip(
                  option.label,
                  _selected.contains(option),
                  () => _toggleOption(option),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _optionChip(String label, bool selected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.creamDark : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? Icons.check_box : Icons.check_box_outline_blank,
              size: 17,
              color: AppColors.accent,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionArea() {
    if (_selected.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Zaznacz powyżej, co chcesz zgadywać.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.text, fontSize: 15),
          ),
        ),
      );
    }

    final questions = _questions;
    final question = _current;
    if (question == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Brak czasowników z wybranymi danymi. '
            'Dodaj słowa w panelu administratora '
            'lub zaznacz inne opcje.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.text,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ),
      );
    }

    final hasNext = _questionIndex < questions.length - 1;
    final answer = _answerFor(question.entry, question.option).trim();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 8, 28, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Pytanie ${_questionIndex + 1} z ${questions.length}',
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Czasownik w formie prostej',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  question.entry.plain,
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
                if (question.entry.group != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Grupa: ${question.entry.group!.label}',
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 13,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  question.entry.polish,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            _promptFor(question.option),
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            cursorColor: AppColors.accent,
            style: const TextStyle(color: AppColors.text, fontSize: 17),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _check(),
            decoration: InputDecoration(
              hintText: 'Wpisz odpowiedź',
              hintStyle: TextStyle(
                color: AppColors.text.withValues(alpha: 0.45),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(
                  color: AppColors.accent,
                  width: 1.6,
                ),
              ),
            ),
          ),
          if (_isCorrect != null) ...[
            const SizedBox(height: 14),
            _Feedback(answer: answer, isCorrect: _isCorrect ?? false),
          ],
          const SizedBox(height: 16),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) => FilledButton(
              onPressed: value.text.trim().isEmpty ? null : _check,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent,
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
          if (_isCorrect != null && hasNext) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _next,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.accent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppColors.border),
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
          if (_isCorrect != null && !hasNext) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: _restart,
              child: const Text('Zacznij od nowa'),
            ),
          ],
        ],
      ),
    );
  }
}

class _Feedback extends StatelessWidget {
  const _Feedback({required this.answer, required this.isCorrect});

  final String answer;
  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    final color = isCorrect
        ? const Color(0xFF2E7D32)
        : const Color(0xFFC62828);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect
                    ? Icons.check_circle_rounded
                    : Icons.cancel_rounded,
                color: color,
              ),
              const SizedBox(width: 10),
              Text(
                isCorrect ? 'Dobrze!' : 'Źle',
                style: TextStyle(
                  color: color,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          if (!isCorrect) ...[
            const SizedBox(height: 8),
            Text(
              'Poprawna odpowiedź: $answer',
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
