import 'dart:math';

import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../data/grammar_guess_library.dart';

class GrammarGuessScreen extends StatefulWidget {
  const GrammarGuessScreen({super.key});

  @override
  State<GrammarGuessScreen> createState() => _GrammarGuessScreenState();
}

class _GrammarGuessScreenState extends State<GrammarGuessScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);

  final GrammarGuessLibrary _library = GrammarGuessLibrary.instance;
  final TextEditingController _controller = TextEditingController();
  final Random _random = Random();

  int _index = 0;
  bool _showAnswer = false;
  bool _showTranslation = false;

  GrammarGuessItem get _item => _library.items[_index];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _check() {
    if (_library.items.isEmpty) {
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _showAnswer = true);
  }

  void _drawNext() {
    if (_library.items.isEmpty) {
      return;
    }

    var next = _index;
    while (next == _index && _library.items.length > 1) {
      next = _random.nextInt(_library.items.length);
    }

    setState(() {
      _index = next;
      _showAnswer = false;
      _showTranslation = false;
      _controller.clear();
    });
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
                    const Expanded(
                      child: Text(
                        'Odgadnij gramatyki',
                        style: TextStyle(
                          color: _accent,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _accent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Ćwiczenie',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _library,
                  builder: (context, _) => _buildContent(),
                ),
              ),
              const BottomMenu(initialIndex: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_library.items.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Brak zdań. Dodaj je w panelu administratora '
            '(ikona książki w dolnym menu).',
            textAlign: TextAlign.center,
            style: TextStyle(color: _text, fontSize: 15, height: 1.55),
          ),
        ),
      );
    }

    if (_index >= _library.items.length) {
      _index = 0;
    }

    final item = _item;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jakie gramatyki są użyte we fragmencie?',
                  style: TextStyle(
                    color: _accent.withValues(alpha: 0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item.sentence,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 21,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          if (item.translation.isNotEmpty) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => setState(
                  () => _showTranslation = !_showTranslation,
                ),
                icon: Icon(
                  _showTranslation
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  size: 18,
                ),
                label: Text(
                  _showTranslation
                      ? 'Ukryj tłumaczenie'
                      : 'Pokaż tłumaczenie',
                ),
                style: TextButton.styleFrom(foregroundColor: _accent),
              ),
            ),
            if (_showTranslation)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E2C6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _border),
                ),
                child: Text(
                  item.translation,
                  style: const TextStyle(
                    color: _text,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ),
          ],
          const SizedBox(height: 18),
          Container(
            height: 110,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _border),
            ),
            child: TextField(
              controller: _controller,
              cursorColor: _accent,
              style: const TextStyle(color: _text, fontSize: 16, height: 1.5),
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              textInputAction: TextInputAction.newline,
              decoration: const InputDecoration(
                hintText: 'Wpisz gramatyki, np. の, に, ～てください',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Color(0xFF5C4632)),
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (_showAnswer) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E2C6),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _accent.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.visibility_rounded,
                    color: _accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Użyta gramatyka: ${item.grammar}',
                      style: const TextStyle(
                        color: _accent,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _check,
            style: FilledButton.styleFrom(
              backgroundColor: _accent,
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
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _drawNext,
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
            child: const Text('Losuj kolejne zdanie'),
          ),
        ],
      ),
    );
  }
}
