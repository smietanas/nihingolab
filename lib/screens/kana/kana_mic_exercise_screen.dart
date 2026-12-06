import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../components/bottom_menu.dart';
import '../../data/kana.dart';

class KanaMicExerciseScreen extends StatefulWidget {
  const KanaMicExerciseScreen({
    super.key,
    required this.title,
    required this.groups,
  });

  final String title;
  final List<KanaGroup> groups;

  @override
  State<KanaMicExerciseScreen> createState() => _KanaMicExerciseScreenState();
}

class _KanaMicExerciseScreenState extends State<KanaMicExerciseScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);
  static const Color _wrong = Color(0xFFC62828);

  final SpeechToText _speech = SpeechToText();
  final Random _random = Random();
  final TextEditingController _recognizedController = TextEditingController();

  late final List<KanaEntry> _kana;
  late int _targetIndex;

  bool _initializing = true;
  bool _available = false;
  bool _listening = false;
  bool? _isCorrect;
  String _recognized = '';
  String? _errorMessage;
  String? _localeId;
  Timer? _listenTimer;

  KanaEntry get _target => _kana[_targetIndex];

  @override
  void initState() {
    super.initState();
    _kana = [for (final group in widget.groups) ...group.entries];
    _targetIndex = _random.nextInt(_kana.length);
    _initSpeech();
  }

  @override
  void dispose() {
    _listenTimer?.cancel();
    _recognizedController.dispose();
    _speech.cancel().catchError((_) {});
    super.dispose();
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
            if (!_listening) {
              return;
            }
            if (_recognized.isNotEmpty) {
              _evaluate(_recognized);
            } else {
              setState(() {
                _listening = false;
                _isCorrect = false;
              });
            }
          }
        },
        onError: (error) {
          if (!mounted) {
            return;
          }
          _listenTimer?.cancel();
          final noMatch = error.errorMsg == 'error_no_match';
          setState(() {
            _listening = false;
            _isCorrect = false;
            _errorMessage = noMatch ? null : error.errorMsg;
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
      setState(() {
        _available = available;
        _initializing = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _available = false;
        _initializing = false;
      });
    }
  }

  Future<void> _startListening() async {
    if (!_available || _listening) {
      return;
    }

    setState(() {
      _listening = true;
      _isCorrect = null;
      _recognized = '';
      _errorMessage = null;
    });
    _recognizedController.clear();
    _listenTimer?.cancel();
    _listenTimer = Timer(const Duration(seconds: 12), () {
      if (!mounted || !_listening) {
        return;
      }
      _speech.stop().catchError((_) {});
      setState(() {
        _listening = false;
        _isCorrect = false;
      });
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
          _recognizedController.text = result.recognizedWords;
          setState(() => _recognized = result.recognizedWords);
          if (_matchesTarget(result.recognizedWords) || result.finalResult) {
            _evaluate(result.recognizedWords);
          }
        },
        listenOptions: SpeechListenOptions(
          localeId: _localeId,
          listenFor: const Duration(seconds: 10),
          pauseFor: const Duration(seconds: 4),
          partialResults: true,
          cancelOnError: false,
          listenMode: ListenMode.confirmation,
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      _listenTimer?.cancel();
      setState(() {
        _listening = false;
        _isCorrect = false;
        _errorMessage = error.toString();
      });
    }
  }

  bool _matchesTarget(String words) {
    final normalized = _normalize(words);
    if (normalized.isEmpty) {
      return false;
    }

    final romaji = _normalize(_target.romaji);
    final character = _normalize(_target.character);

    if (normalized == romaji || normalized == character) {
      return true;
    }

    if (character.isNotEmpty && normalized.contains(character)) {
      return true;
    }

    if (romaji.isNotEmpty && normalized.replaceAll(romaji, '').isEmpty) {
      return true;
    }

    if (romaji.length >= 2 && _distance(normalized, romaji) <= 1) {
      return true;
    }

    return false;
  }

  int _distance(String a, String b) {
    if ((a.length - b.length).abs() > 1) {
      return 99;
    }

    final table = List<List<int>>.generate(
      a.length + 1,
      (_) => List<int>.filled(b.length + 1, 0),
    );

    for (var i = 0; i <= a.length; i++) {
      table[i][0] = i;
    }
    for (var j = 0; j <= b.length; j++) {
      table[0][j] = j;
    }

    for (var i = 1; i <= a.length; i++) {
      for (var j = 1; j <= b.length; j++) {
        final cost = a[i - 1] == b[j - 1] ? 0 : 1;
        table[i][j] = min(
          min(table[i - 1][j] + 1, table[i][j - 1] + 1),
          table[i - 1][j - 1] + cost,
        );
      }
    }

    return table[a.length][b.length];
  }

  String _normalize(String value) {
    var result = value.toLowerCase();

    const diacritics = {
      'ą': 'a',
      'ć': 'c',
      'ę': 'e',
      'ł': 'l',
      'ń': 'n',
      'ó': 'o',
      'ś': 's',
      'ź': 'z',
      'ż': 'z',
    };

    diacritics.forEach((from, to) {
      result = result.replaceAll(from, to);
    });

    return result.replaceAll(
      RegExp(r'[^a-z0-9\u3040-\u30FF\u4E00-\u9FFF]'),
      '',
    );
  }

  void _evaluate(String words) {
    if (!_listening) {
      return;
    }
    _listenTimer?.cancel();
    final correct = _matchesTarget(words);

    setState(() {
      _listening = false;
      _isCorrect = correct;
    });

    if (correct) {
      Future<void>.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) {
          return;
        }
        setState(() {
          _isCorrect = null;
          _recognized = '';
          var nextIndex = _targetIndex;
          while (nextIndex == _targetIndex && _kana.length > 1) {
            nextIndex = _random.nextInt(_kana.length);
          }
          _targetIndex = nextIndex;
        });
      });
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
                        'Ćwiczenie mikrofon – ${widget.title}',
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 22,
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
                        padding: const EdgeInsets.symmetric(vertical: 22),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: _border),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Naciśnij mikrofon i wypowiedz znak',
                              style: TextStyle(
                                color: _accent.withValues(alpha: 0.8),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _target.character,
                              style: const TextStyle(
                                color: _accent,
                                fontSize: 64,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildStatus(),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: _available && !_listening
                            ? _startListening
                            : null,
                        style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          disabledBackgroundColor: _accent.withValues(
                            alpha: 0.3,
                          ),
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
                        icon: const Icon(Icons.mic_rounded),
                        label: Text(
                          _listening ? 'Słucham...' : 'Powiedz znak',
                        ),
                      ),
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
                      if (_errorMessage != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Błąd: $_errorMessage',
                          style: const TextStyle(
                            color: _wrong,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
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

  Widget _buildStatus() {
    if (_initializing) {
      return const Text(
        'Inicjalizacja mikrofonu...',
        textAlign: TextAlign.center,
        style: TextStyle(color: _text, fontSize: 14),
      );
    }

    if (!_available) {
      return const Text(
        'Rozpoznawanie mowy jest niedostępne na tym urządzeniu.',
        textAlign: TextAlign.center,
        style: TextStyle(color: _text, fontSize: 14, height: 1.5),
      );
    }

    if (_listening) {
      return const Text(
        'Słucham...',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: _accent,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    if (_isCorrect == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
              'Poprawna odpowiedź: ${_target.character}',
              style: const TextStyle(
                color: _text,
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
