import 'package:flutter/material.dart';

import '../components/bottom_menu.dart';
import '../components/deck_picker.dart';
import '../data/flashcard_library.dart';
import '../data/sm2.dart';
import '../models/flashcard.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);

  final FlashcardLibrary _library = FlashcardLibrary.instance;

  bool _showAnswer = false;
  String _selectedDeckId = defaultDeckId;
  List<Flashcard> _queue = <Flashcard>[];
  bool _queueReady = false;

  String get _effectiveDeckId {
    if (_selectedDeckId == DeckPicker.allDecksId ||
        _library.hasDeck(_selectedDeckId)) {
      return _selectedDeckId;
    }
    return defaultDeckId;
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
                        'Fiszki',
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
              Expanded(
                child: AnimatedBuilder(
                  animation: _library,
                  builder: (context, _) => _buildContent(),
                ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final now = DateTime.now();
    final selectedDeckId = _effectiveDeckId;
    final allDecks = selectedDeckId == DeckPicker.allDecksId;
    final deckCards = allDecks
        ? _library.cards
        : _library.cardsForDeck(selectedDeckId);
    if (!_queueReady) {
      _queue = _library.sessionCards(
        now,
        deckId: allDecks ? null : selectedDeckId,
      );
      _queueReady = true;
    }
    final due = _queue;
    final newCount = deckCards
        .where((card) => card.repetitions == 0 && card.intervalDays == 0)
        .length;
    final learningCount = deckCards
        .where((card) => card.repetitions == 0 && card.intervalDays > 0)
        .length;

    if (_library.cards.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Nie masz jeszcze fiszek.\nDodaj słowa i tłumaczenia '
            'w panelu administratora.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _text, fontSize: 15, height: 1.55),
          ),
        ),
      );
    }

    final deckName = allDecks
        ? 'Wszystkie talie'
        : _library.decks
                  .where((deck) => deck.id == selectedDeckId)
                  .map((deck) => deck.name)
                  .firstOrNull ??
              'Domyślna';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DeckPicker(
            decks: _library.decks,
            selectedId: selectedDeckId,
            includeAll: true,
            counts: {
              for (final deck in _library.decks)
                deck.id: _library.cardCountForDeck(deck.id),
            },
            onSelected: (value) {
              setState(() {
                _selectedDeckId = value;
                _showAnswer = false;
                _queue = <Flashcard>[];
                _queueReady = false;
              });
            },
          ),
          const SizedBox(height: 14),
          Text(
            'Talia: $deckName',
            style: const TextStyle(
              color: _accent,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _statChip('Karty: ${deckCards.length}', _accent),
              _statChip('Nowe karty: $newCount', const Color(0xFF1E88E5)),
              _statChip('Do powtórki: ${due.length}', const Color(0xFF2E7D32)),
              _statChip('Do nauki: $learningCount', const Color(0xFFC62828)),
            ],
          ),
          const SizedBox(height: 16),
          if (deckCards.isEmpty)
            _emptyDeckView()
          else if (due.isEmpty)
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.check_circle_outline_rounded,
                    size: 48,
                    color: Colors.green,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Wszystkie karty powtórzone na dziś.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: _text, fontSize: 15),
                  ),
                ],
              ),
            )
          else
            _cardView(due.first),
        ],
      ),
    );
  }

  Widget _statChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _emptyDeckView() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
      ),
      child: const Column(
        children: [
          Icon(Icons.layers_outlined, size: 48, color: _accent),
          SizedBox(height: 12),
          Text(
            'Ta talia nie ma jeszcze fiszek.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _text, fontSize: 15),
          ),
          SizedBox(height: 6),
          Text(
            'Dodaj słowa w panelu administratora '
            'albo wybierz inną talię.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _text, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _cardView(Flashcard card) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Polski',
            style: TextStyle(
              color: _accent,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            card.translation,
            style: const TextStyle(
              color: _accent,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          if (!_showAnswer)
            OutlinedButton(
              onPressed: () => setState(() => _showAnswer = true),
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
              child: const Text('Pokaż japoński'),
            )
          else ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E2C6),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _accent.withValues(alpha: 0.3)),
              ),
              child: Text(
                card.word,
                style: const TextStyle(
                  color: _accent,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Jak dobrze wiedziałeś?',
              style: TextStyle(
                color: _text,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _RatingButton(
                  label: 'Słabo',
                  color: const Color(0xFFC62828),
                  onTap: () => _rate(card, qualityBad),
                ),
                _RatingButton(
                  label: 'Znam',
                  color: const Color(0xFFEF6C00),
                  onTap: () => _rate(card, qualityHard),
                ),
                _RatingButton(
                  label: 'Dobrze',
                  color: const Color(0xFF00897B),
                  onTap: () => _rate(card, qualityGood),
                ),
                _RatingButton(
                  label: 'Bardzo dobrze',
                  color: const Color(0xFF2E7D32),
                  onTap: () => _rate(card, qualityEasy),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _rate(Flashcard card, int quality) {
    _library.review(card, quality);
    setState(() {
      _showAnswer = false;
      _queue.removeWhere((item) => item.id == card.id);
      if (quality == qualityBad && _queue.isNotEmpty) {
        final position = (_queue.length * 0.75)
            .round()
            .clamp(1, _queue.length)
            .toInt();
        _queue.insert(position, card);
      }
    });
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withValues(alpha: 0.5)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      child: Text(label),
    );
  }
}
