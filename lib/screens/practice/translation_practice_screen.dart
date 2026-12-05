import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../components/bottom_menu.dart';
import '../../data/kanji_readings.dart';
import '../../models/translation_pair.dart';

class TranslationPracticeScreen extends StatefulWidget {
  const TranslationPracticeScreen({
    super.key,
    required this.title,
    required this.items,
    this.enableMicrophone = false,
    this.emptyMessage =
        'Brak materiałów. Dodaj pierwsze pozycje albo zaimportuj listę z pliku.',
  });

  final String title;
  final List<TranslationPair> items;
  final bool enableMicrophone;
  final String emptyMessage;

  @override
  State<TranslationPracticeScreen> createState() =>
      _TranslationPracticeScreenState();
}

class _TranslationPracticeScreenState extends State<TranslationPracticeScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);

  final TextEditingController _controller = TextEditingController();
  final TextEditingController _recognizedController = TextEditingController();
  final Random _random = Random();
  final SpeechToText _speech = SpeechToText();

  int _itemIndex = 0;
  bool _showAnswer = false;

  bool _speechAvailable = false;
  bool _listening = false;
  String? _speechError;
  String? _localeId;
  Timer? _listenTimer;

  TranslationPair get _item => widget.items[_itemIndex];

  @override
  void initState() {
    super.initState();
    if (widget.items.isNotEmpty) {
      _itemIndex = _random.nextInt(widget.items.length);
    }
    if (widget.enableMicrophone) {
      _initSpeech();
    }
  }

  Future<void> _initSpeech() async {
    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          if (!mounted) {
            return;
          }
          if (status == 'done' || status == 'notListening') {
            _listenTimer?.cancel();
            setState(() => _listening = false);
          }
        },
        onError: (error) {
          if (!mounted) {
            return;
          }
          _listenTimer?.cancel();
          setState(() {
            _listening = false;
            _speechError = error.errorMsg == 'error_no_match'
                ? null
                : error.errorMsg;
          });
        },
      );
      if (!mounted) {
        return;
      }
      if (available) {
        try {
          final locales = await _speech.locales();
          for (final locale in locales) {
            if (locale.localeId.toLowerCase().startsWith('ja')) {
              _localeId = locale.localeId;
              break;
            }
          }
        } catch (_) {
          _localeId = null;
        }
      }
      if (!mounted) {
        return;
      }
      setState(() => _speechAvailable = available);
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() => _speechAvailable = false);
    }
  }

  Future<void> _startListening() async {
    if (!_speechAvailable || _listening) {
      return;
    }

    setState(() {
      _listening = true;
      _speechError = null;
    });
    _recognizedController.clear();
    _listenTimer?.cancel();
    _listenTimer = Timer(const Duration(seconds: 12), () {
      if (!mounted || !_listening) {
        return;
      }
      _speech.stop().catchError((_) {});
      setState(() => _listening = false);
    });

    try {
      if (_speech.isListening) {
        await _speech.stop();
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      await _speech.listen(
        onResult: (result) {
          if (!mounted) {
            return;
          }
          final display = _toHiragana(result.recognizedWords);
          _recognizedController.text = display;
          _controller.text = display;
          if (result.finalResult) {
            _listenTimer?.cancel();
            setState(() => _listening = false);
          }
        },
        listenOptions: SpeechListenOptions(
          localeId: _localeId,
          listenFor: const Duration(seconds: 10),
          pauseFor: const Duration(seconds: 4),
          partialResults: true,
          cancelOnError: false,
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      _listenTimer?.cancel();
      setState(() {
        _listening = false;
        _speechError = error.toString();
      });
    }
  }

  Future<void> _stopListening() async {
    _listenTimer?.cancel();
    try {
      await _speech.stop();
    } catch (_) {
      // Ignore stop errors.
    }
    if (mounted) {
      setState(() => _listening = false);
    }
  }

  void _drawNextItem() {
    if (widget.items.length > 1) {
      var nextIndex = _itemIndex;
      while (nextIndex == _itemIndex) {
        nextIndex = _random.nextInt(widget.items.length);
      }
      _itemIndex = nextIndex;
    }

    setState(() {
      _showAnswer = false;
      _controller.clear();
      _recognizedController.clear();
    });
  }

  @override
  void dispose() {
    _listenTimer?.cancel();
    _controller.dispose();
    _recognizedController.dispose();
    _speech.cancel().catchError((_) {});
    super.dispose();
  }

  String _normalize(String value) {
    return value.toLowerCase().replaceAll(RegExp(r'[\s.,!?;:。、！？]'), '');
  }

  String _toHiragana(String words) {
    var result = words;
    kanjiToHiragana.forEach((kanji, hiragana) {
      result = result.replaceAll(kanji, hiragana);
    });

    if (_normalize(result) == _normalize(_item.japanese)) {
      return _item.japanese;
    }
    return result;
  }

  bool get _answerMatches {
    final recognized = _normalize(_recognizedController.text);
    if (recognized.isEmpty) {
      return false;
    }

    final japanese = _normalize(_item.japanese);
    final kanji = _item.kanji == null ? null : _normalize(_item.kanji!);
    return recognized == japanese || recognized == kanji;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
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
                      Expanded(
                        child: Text(
                          widget.title,
                          style: const TextStyle(
                            color: _accent,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        widget.emptyMessage,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _text,
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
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

    if (_itemIndex >= widget.items.length) {
      _itemIndex = 0;
    }

    final answerMatches = _answerMatches;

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
                    Expanded(
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(28, 16, 28, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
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
                              'Przetłumacz na japoński',
                              style: TextStyle(
                                color: _accent.withValues(alpha: 0.8),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              _item.polish,
                              style: const TextStyle(
                                color: _accent,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _controller,
                        builder: (context, value, _) => TextField(
                          controller: _controller,
                          cursorColor: _accent,
                          style: const TextStyle(color: _text, fontSize: 16),
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            hintText: 'Wpisz tłumaczenie po japońsku',
                            hintStyle: TextStyle(
                              color: _text.withValues(alpha: 0.45),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 16,
                            ),
                            suffixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (widget.enableMicrophone)
                                  IconButton(
                                    onPressed: _speechAvailable
                                        ? (_listening
                                              ? _stopListening
                                              : _startListening)
                                        : null,
                                    icon: Icon(
                                      _listening
                                          ? Icons.stop_rounded
                                          : Icons.mic_rounded,
                                    ),
                                    color: _listening
                                        ? _accent
                                        : _text.withValues(alpha: 0.6),
                                    tooltip: _listening
                                        ? 'Zatrzymaj'
                                        : 'Mikrofon',
                                  ),
                                if (value.text.isNotEmpty)
                                  IconButton(
                                    onPressed: _controller.clear,
                                    icon: const Icon(Icons.close_rounded),
                                    color: _text.withValues(alpha: 0.6),
                                    tooltip: 'Wyczyść',
                                  ),
                              ],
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
                              borderSide: const BorderSide(
                                color: _accent,
                                width: 1.6,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () =>
                            setState(() => _showAnswer = !_showAnswer),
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
                        child: Text(
                          _showAnswer ? 'Ukryj odpowiedź' : 'Pokaż odpowiedź',
                        ),
                      ),
                      if (_showAnswer) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: answerMatches
                                ? const Color(0xFFE8F5E9)
                                : const Color(0xFFF3E2C6),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: answerMatches
                                  ? const Color(
                                      0xFF2E7D32,
                                    ).withValues(alpha: 0.35)
                                  : _accent.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                answerMatches
                                    ? Icons.check_circle_rounded
                                    : Icons.visibility_rounded,
                                color: answerMatches
                                    ? const Color(0xFF2E7D32)
                                    : _accent,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _item.japanese,
                                  style: TextStyle(
                                    color: answerMatches
                                        ? const Color(0xFF2E7D32)
                                        : _accent,
                                    fontSize: 17,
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
                        onPressed: _drawNextItem,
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
                        child: const Text('Losuj kolejne pytanie'),
                      ),
                      if (widget.enableMicrophone) ...[
                        const SizedBox(height: 16),
                        TextField(
                          controller: _recognizedController,
                          readOnly: true,
                          maxLines: 2,
                          style: const TextStyle(color: _text, fontSize: 15),
                          decoration: InputDecoration(
                            labelText: 'Rozpoznany tekst',
                            hintText: 'Tu pojawi się to, co usłyszy mikrofon',
                            hintStyle: TextStyle(
                              color: _text.withValues(alpha: 0.45),
                            ),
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
                              borderSide: const BorderSide(color: _accent),
                            ),
                          ),
                        ),
                        if (_speechError != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Błąd: $_speechError',
                            style: const TextStyle(
                              color: Color(0xFFC62828),
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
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
}
