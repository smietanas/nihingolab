import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/segmented_tab_bar.dart';
import '../../data/listening_library.dart';
import '../../models/listening_item.dart';
import '../../utils/answer_matcher.dart';

class ListeningScreen extends StatefulWidget {
  const ListeningScreen({super.key});

  @override
  State<ListeningScreen> createState() => _ListeningScreenState();
}

class _ListeningScreenState extends State<ListeningScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);
  static const List<String> _tabs = ['Ćwiczenie', 'Nauka'];

  final ListeningLibrary _library = ListeningLibrary.instance;
  final TextEditingController _controller = TextEditingController();
  final Random _random = Random();

  AudioPlayer? _player;
  int _tabIndex = 0;
  int _currentIndex = 0;
  bool? _isCorrect;

  @override
  void dispose() {
    _controller.dispose();
    _player?.dispose();
    super.dispose();
  }

  List<ListeningItem> get _items => _library.items;

  ListeningItem get _current => _items[_currentIndex % _items.length];

  Future<void> _play(String path) async {
    try {
      _player ??= AudioPlayer();
      await _player!.stop();
      await _player!.play(_sourceFor(path));
    } catch (_) {
      // Ignore playback errors.
    }
  }

  Source _sourceFor(String path) {
    if (path.startsWith('http') ||
        path.startsWith('blob:') ||
        path.startsWith('data:')) {
      return UrlSource(path);
    }
    return DeviceFileSource(path);
  }

  void _check() {
    if (_items.isEmpty) {
      return;
    }
    setState(() {
      _isCorrect = AnswerMatcher.matches(_controller.text, _current.word);
    });
  }

  void _drawNext() {
    if (_items.isEmpty) {
      return;
    }

    var nextIndex = _currentIndex;
    while (nextIndex == _currentIndex && _items.length > 1) {
      nextIndex = _random.nextInt(_items.length);
    }

    setState(() {
      _currentIndex = nextIndex;
      _isCorrect = null;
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
                        'Odgadnij ze słuchu',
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SegmentedTabBar(
                  labels: _tabs,
                  index: _tabIndex,
                  onChanged: (index) => setState(() => _tabIndex = index),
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
    if (_items.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Brak materiałów dźwiękowych.\nDodaj je w panelu administratora '
            '(ikona książki w dolnym menu).',
            textAlign: TextAlign.center,
            style: TextStyle(color: _text, fontSize: 15, height: 1.55),
          ),
        ),
      );
    }

    if (_currentIndex >= _items.length) {
      _currentIndex = 0;
    }

    return _tabIndex == 0 ? _buildPractice() : _buildLearning();
  }

  Widget _buildPractice() {
    final item = _current;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 22),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _border),
            ),
            child: Column(
              children: [
                IconButton(
                  onPressed: () => _play(item.audioPath),
                  icon: const Icon(Icons.volume_up_rounded),
                  iconSize: 48,
                  color: _accent,
                  tooltip: 'Odtwórz',
                ),
                const SizedBox(height: 4),
                Text(
                  'Odsłuchaj i wpisz słowo',
                  style: TextStyle(
                    color: _accent.withValues(alpha: 0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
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
              hintText: 'Wpisz usłyszane słowo',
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
                borderSide: const BorderSide(color: _accent, width: 1.5),
              ),
            ),
          ),
          if (_isCorrect != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: _accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Poprawna odpowiedź: ${item.word} (${item.meaning})',
                      style: const TextStyle(
                        color: _text,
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
            child: const Text('Losuj kolejne słowo'),
          ),
        ],
      ),
    );
  }

  Widget _buildLearning() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      itemCount: _items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = _items[index];
        return Material(
          color: Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => _play(item.audioPath),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3E2C6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.volume_up_rounded,
                      color: _accent,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.word,
                          style: const TextStyle(
                            color: _accent,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.meaning,
                          style: TextStyle(
                            color: _text.withValues(alpha: 0.75),
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
