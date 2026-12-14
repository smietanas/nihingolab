import 'dart:math';

import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/kana_scroll_rail.dart';
import '../../components/square_category_tile.dart';
import '../../data/kana.dart';

enum KanaExerciseMode { kanaToRomaji, romajiToKana }

class KanaTextExerciseScreen extends StatefulWidget {
  const KanaTextExerciseScreen({
    super.key,
    required this.title,
    required this.groups,
  });

  final String title;
  final List<KanaGroup> groups;

  @override
  State<KanaTextExerciseScreen> createState() => _KanaTextExerciseScreenState();
}

class _KanaTextExerciseScreenState extends State<KanaTextExerciseScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);
  static const Color _correct = Color(0xFF2E7D32);
  static const Color _wrong = Color(0xFFC62828);

  final Random _random = Random();
  final Set<int> _wrongIndices = <int>{};
  final ScrollController _scrollController = ScrollController();
  late final List<GlobalKey> _sectionKeys = List<GlobalKey>.generate(
    widget.groups.length,
    (_) => GlobalKey(),
  );

  late final List<KanaEntry> _kana;
  late final List<int> _groupStarts;

  KanaExerciseMode? _mode;
  late int _targetIndex;
  bool _solved = false;
  int? _correctIndex;

  KanaEntry get _target => _kana[_targetIndex];

  @override
  void initState() {
    super.initState();
    _kana = [for (final group in widget.groups) ...group.entries];
    _groupStarts = [];
    var start = 0;
    for (final group in widget.groups) {
      _groupStarts.add(start);
      start += group.entries.length;
    }
    _targetIndex = _random.nextInt(_kana.length);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int index) {
    final sectionContext = _sectionKeys[index].currentContext;
    if (sectionContext == null) {
      return;
    }

    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: 0,
    );
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _startMode(KanaExerciseMode mode) {
    setState(() {
      _mode = mode;
      _wrongIndices.clear();
      _solved = false;
      _correctIndex = null;
      _targetIndex = _random.nextInt(_kana.length);
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _changeMode() {
    setState(() {
      _mode = null;
      _wrongIndices.clear();
      _solved = false;
      _correctIndex = null;
    });
  }

  void _onKanaTap(int index) {
    if (_solved) {
      return;
    }

    if (_kana[index].romaji == _target.romaji) {
      setState(() {
        _solved = true;
        _correctIndex = index;
      });
      Future<void>.delayed(const Duration(milliseconds: 700), () {
        if (!mounted) {
          return;
        }
        setState(() {
          _solved = false;
          _correctIndex = null;
          _wrongIndices.clear();
          var nextIndex = _targetIndex;
          while (nextIndex == _targetIndex && _kana.length > 1) {
            nextIndex = _random.nextInt(_kana.length);
          }
          _targetIndex = nextIndex;
        });
      });
    } else {
      setState(() => _wrongIndices.add(index));
    }
  }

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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _mode != null
                          ? _changeMode
                          : () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Ćwiczenie tekst – ${widget.title}',
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    if (_mode != null)
                      IconButton(
                        onPressed: _changeMode,
                        icon: const Icon(Icons.swap_horiz_rounded),
                        color: _accent,
                        tooltip: 'Zmień tryb',
                      ),
                  ],
                ),
              ),
              Expanded(
                child: _mode == null ? _buildModeSelection() : _buildExercise(),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeSelection() {
    final sample = widget.groups.first.entries.first.character;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1,
        children: [
          SquareCategoryTile(
            label: 'a → $sample',
            icon: Icons.arrow_forward_rounded,
            onPressed: () => _startMode(KanaExerciseMode.romajiToKana),
          ),
          SquareCategoryTile(
            label: '$sample → a',
            icon: Icons.arrow_back_rounded,
            onPressed: () => _startMode(KanaExerciseMode.kanaToRomaji),
          ),
        ],
      ),
    );
  }

  Widget _buildExercise() {
    final isKanaToRomaji = _mode == KanaExerciseMode.kanaToRomaji;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _border),
            ),
            child: Column(
              children: [
                Text(
                  isKanaToRomaji
                      ? 'Kliknij czytanie (romaji) poniżej'
                      : 'Kliknij znak poniżej',
                  style: TextStyle(
                    color: _accent.withValues(alpha: 0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isKanaToRomaji ? _target.character : _target.romaji,
                  style: TextStyle(
                    color: _accent,
                    fontSize: isKanaToRomaji ? 56 : 40,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(20, 4, 56, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (
                      var groupIndex = 0;
                      groupIndex < widget.groups.length;
                      groupIndex++
                    ) ...[
                      Padding(
                        key: _sectionKeys[groupIndex],
                        padding: const EdgeInsets.only(top: 4, bottom: 8),
                        child: Text(
                          widget.groups[groupIndex].title,
                          style: const TextStyle(
                            color: _accent,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      GridView.count(
                        crossAxisCount: 5,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1,
                        children: [
                          for (
                            var entryIndex = 0;
                            entryIndex <
                                widget.groups[groupIndex].entries.length;
                            entryIndex++
                          )
                            _buildKanaButton(
                              _groupStarts[groupIndex] + entryIndex,
                              isKanaToRomaji,
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
              ),
              Positioned(
                right: 8,
                top: 0,
                bottom: 0,
                child: Align(
                  alignment: const Alignment(0, -0.8),
                  child: KanaScrollRail(
                    onBasic: () => _scrollToSection(0),
                    onVoiced: () => _scrollToSection(1),
                    onCombined: () => _scrollToSection(2),
                    onTop: _scrollToTop,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKanaButton(int index, bool isKanaToRomaji) {
    final isWrong = _wrongIndices.contains(index);
    final isCorrect = _correctIndex == index;

    final background = isCorrect
        ? const Color(0xFFE8F5E9)
        : isWrong
        ? const Color(0xFFFDECEA)
        : Colors.white.withValues(alpha: 0.92);
    final borderColor = isCorrect
        ? _correct
        : isWrong
        ? _wrong
        : _border;
    final textColor = isCorrect
        ? _correct
        : isWrong
        ? _wrong
        : _text;

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _onKanaTap(index),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor),
          ),
          child: Text(
            isKanaToRomaji ? _kana[index].romaji : _kana[index].character,
            style: TextStyle(
              color: textColor,
              fontSize: isKanaToRomaji ? 16 : 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
