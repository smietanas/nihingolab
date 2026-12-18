import 'dart:math';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../components/bottom_menu.dart';
import '../../data/kana.dart';
import '../../data/kana_word_library.dart';
import '../../data/remote_list_catalog.dart';
import '../../models/kana_word.dart';
import '../../utils/kana_word_import.dart';

class KanaWordsExerciseScreen extends StatefulWidget {
  const KanaWordsExerciseScreen({super.key});

  @override
  State<KanaWordsExerciseScreen> createState() =>
      _KanaWordsExerciseScreenState();
}

class _KanaWordsExerciseScreenState extends State<KanaWordsExerciseScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);
  static const Color _green = Color(0xFF2E7D32);
  static const Color _yellow = Color(0xFFF9A825);
  static const Color _red = Color(0xFFC62828);

  final KanaWordLibrary _library = KanaWordLibrary.instance;
  final Random _random = Random();
  final TextEditingController _hiraController = TextEditingController();
  final TextEditingController _kataController = TextEditingController();
  final TextEditingController _romajiController = TextEditingController();
  final TextEditingController _polishController = TextEditingController();
  final ScrollController _tileScrollController = ScrollController();
  late final List<GlobalKey> _sectionKeys = List<GlobalKey>.generate(
    hiraganaGroups.length,
    (_) => GlobalKey(),
  );

  int _tab = 0;
  String? _message;
  String? _error;

  int _targetIndex = 0;
  List<String?> _entered = <String?>[];
  List<String> _tiles = <String>[];
  final Set<String> _wrongTiles = <String>{};
  final Set<String> _misplacedTiles = <String>{};
  final Set<int> _usedTileIndices = <int>{};
  bool _solved = false;
  bool _easyMode = true;
  bool _useKatakana = false;
  bool _showRomaji = false;
  bool _showJapanese = false;

  KanaScript get _script =>
      _useKatakana ? KanaScript.katakana : KanaScript.hiragana;

  List<KanaWord> get _words => _library.itemsFor(_script);

  KanaWord? get _target =>
      _words.isEmpty ? null : _words[_targetIndex % _words.length];

  List<String> get _expected =>
      _target?.scriptText(_useKatakana).split('') ?? [];

  List<String> get _allKana {
    final groups = _useKatakana ? katakanaGroups : hiraganaGroups;
    return groups
        .expand((group) => group.entries.map((entry) => entry.character))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _prepareRound();
  }

  @override
  void dispose() {
    _hiraController.dispose();
    _kataController.dispose();
    _romajiController.dispose();
    _polishController.dispose();
    _tileScrollController.dispose();
    super.dispose();
  }

  void _prepareRound() {
    _entered = List<String?>.filled(_expected.length, null);
    _wrongTiles.clear();
    _misplacedTiles.clear();
    _usedTileIndices.clear();
    _solved = false;
    _showRomaji = false;
    _showJapanese = false;

    final base = _easyMode ? _expected : _allKana;
    _tiles = List<String>.from(base)..shuffle(_random);
  }

  void _drawNext() {
    if (_words.isEmpty) return;
    var next = _targetIndex;
    while (next == _targetIndex && _words.length > 1) {
      next = _random.nextInt(_words.length);
    }
    setState(() {
      _targetIndex = next;
      _prepareRound();
    });
  }

  void _toggleEasy() {
    setState(() {
      _easyMode = !_easyMode;
      _prepareRound();
    });
  }

  void _toggleScript() {
    setState(() {
      _useKatakana = !_useKatakana;
      _prepareRound();
    });
  }

  void _scrollToSection(int index) {
    final context = _sectionKeys[index].currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: 0,
    );
  }

  void _scrollToTop() {
    _tileScrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onTileTap(String character, {int? tileIndex}) {
    if (_solved || _words.isEmpty) return;

    final next = _entered.indexWhere((slot) => slot == null);
    if (next < 0) return;

    if (_expected[next] == character) {
      setState(() {
        _entered[next] = character;
        if (_easyMode && tileIndex != null) {
          _usedTileIndices.add(tileIndex);
        }
      });
      if (_entered.every((slot) => slot != null)) {
        setState(() => _solved = true);
        Future<void>.delayed(const Duration(milliseconds: 900), () {
          if (!mounted) return;
          _drawNext();
        });
      }
      return;
    }

    final misplaced = _expected.sublist(next).contains(character);
    final flash = misplaced ? _misplacedTiles : _wrongTiles;
    setState(() => flash.add(character));
    Future<void>.delayed(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      setState(() => flash.remove(character));
    });
  }

  void _addSingle() {
    final kana = _script == KanaScript.hiragana
        ? _hiraController.text.trim()
        : _kataController.text.trim();
    final source = [
      kana,
      '',
      _romajiController.text.trim(),
      _polishController.text.trim(),
    ].join('\t');
    try {
      final words = parseKanaWords(source);
      final added = _library.addAll(words, _script);
      setState(() {
        _message = added > 0
            ? 'Dodano słowo: ${words.first.polish}'
            : 'Takie słowo już jest.';
        _error = null;
      });
      if (added > 0) {
        _hiraController.clear();
        _kataController.clear();
        _romajiController.clear();
        _polishController.clear();
      }
    } catch (error) {
      setState(() {
        _error = error.toString();
        _message = null;
      });
    }
  }

  Future<void> _downloadWordList() async {
    final preset = remoteListPresets.firstWhere(
      (item) =>
          item.id ==
          (_script == KanaScript.hiragana
              ? 'hiragana_words'
              : 'katakana_words'),
    );
    try {
      final response = await http
          .get(Uri.parse(preset.url))
          .timeout(const Duration(seconds: 20));
      if (response.statusCode != 200) {
        throw Exception('Błąd HTTP ${response.statusCode}');
      }
      final words = parseKanaWords(response.body);
      if (!mounted) return;
      final added = _library.addAll(words, _script);
      setState(() {
        _message = 'Dodano słów: $added z listy „${preset.name}”';
        _error = null;
      });
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = 'Nie udało się pobrać listy: $error';
          _message = null;
        });
      }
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
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        'Ćwiczenia – słowka',
                        style: TextStyle(
                          color: _accent,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: _tabButton(0, 'Ćwiczenia', Icons.games_rounded),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _tabButton(1, 'Dodaj słowka', Icons.add_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: AnimatedBuilder(
                  animation: _library,
                  builder: (context, _) =>
                      _tab == 0 ? _buildGame() : _buildAddTab(),
                ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton(int index, String label, IconData icon) {
    final selected = _tab == index;
    return Material(
      color: selected ? _accent : Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: selected ? 2 : 0,
      child: InkWell(
        onTap: () => setState(() => _tab = index),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? _accent : _border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: selected ? Colors.white : _accent, size: 18),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : _accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddTab() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      itemCount: 1 + _words.length,
      itemBuilder: (context, index) {
        if (index == 0) return _addForm();
        final word = _words[index - 1];
        return Card(
          margin: const EdgeInsets.only(bottom: 6),
          child: ListTile(
            title: Text('${word.hiragana}  ${word.romaji}'),
            subtitle: Text('${word.scriptText(_useKatakana)} · ${word.polish}'),
            trailing: IconButton(
              onPressed: () => _library.remove(word, _script),
              icon: const Icon(Icons.delete_outline_rounded),
              color: _red,
              tooltip: 'Usuń',
            ),
          ),
        );
      },
    );
  }

  Widget _addForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: _scriptToggle()),
            const SizedBox(width: 8),
            IconButton(
              onPressed: _downloadWordList,
              icon: const Icon(Icons.cloud_download_rounded),
              color: _accent,
              tooltip: 'Pobierz listę słówek',
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFFF3E2C6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: _border),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (_script == KanaScript.hiragana)
          _field(_hiraController, 'Hiragana (np. くるま)')
        else
          _field(_kataController, 'Katakana (np. クルマ)'),
        const SizedBox(height: 8),
        _field(_romajiController, 'Romaji (np. kuruma)'),
        const SizedBox(height: 8),
        _field(_polishController, 'Polskie tłumaczenie (np. samochód)'),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: _addSingle,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Dodaj słowo'),
        ),
        const SizedBox(height: 18),
        if (_message != null) ...[
          const SizedBox(height: 12),
          Text(_message!, style: const TextStyle(color: _green, fontSize: 13)),
        ],
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: const TextStyle(color: _red, fontSize: 13)),
        ],
        const SizedBox(height: 18),
        _section('Lista słówek (${_words.length})'),
      ],
    );
  }

  Widget _scriptToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          Text(
            'Hiragana',
            style: TextStyle(
              color: _useKatakana ? _text.withValues(alpha: 0.6) : _accent,
              fontSize: 14,
              fontWeight: _useKatakana ? FontWeight.w500 : FontWeight.w700,
            ),
          ),
          Switch(
            value: _useKatakana,
            onChanged: (value) {
              setState(() {
                _useKatakana = value;
                _prepareRound();
              });
            },
            activeThumbColor: _accent,
            activeTrackColor: _accent.withValues(alpha: 0.4),
          ),
          Text(
            'Katakana',
            style: TextStyle(
              color: _useKatakana ? _accent : _text.withValues(alpha: 0.6),
              fontSize: 14,
              fontWeight: _useKatakana ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: _accent,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _navButton({
    required IconData icon,
    required String tooltip,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 68,
      child: Tooltip(
        message: tooltip,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: _accent, size: 20),
                const SizedBox(height: 4),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _toolButton({
    required IconData icon,
    required String tooltip,
    required String label,
    required bool active,
    required VoidCallback onPressed,
    bool inverted = false,
  }) {
    final background = inverted
        ? Colors.white
        : active
        ? _accent
        : Colors.white.withValues(alpha: 0.7);
    final foreground = inverted || !active ? _accent : Colors.white;

    return SizedBox(
      width: 68,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onPressed,
            icon: Icon(icon, size: 22),
            tooltip: tooltip,
            color: foreground,
            style: IconButton.styleFrom(
              backgroundColor: background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: inverted
                      ? _accent
                      : active
                      ? _accent
                      : _border,
                  width: inverted ? 2 : 1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: inverted || active
                  ? _accent
                  : _text.withValues(alpha: 0.7),
              fontSize: 11,
              fontWeight: inverted || active
                  ? FontWeight.w700
                  : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGame() {
    final target = _target;
    if (target == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Brak słówek. Dodaj je w zakładce „Dodaj słowka”.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _text, fontSize: 15, height: 1.5),
          ),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _toolButton(
                icon: Icons.swap_horiz_rounded,
                tooltip: _useKatakana ? 'Hiragana' : 'Katakana',
                label: _useKatakana ? 'Katakana' : 'Hiragana',
                active: _useKatakana,
                onPressed: _toggleScript,
              ),
              _toolButton(
                icon: _easyMode
                    ? Icons.stars_rounded
                    : Icons.star_border_rounded,
                tooltip: _easyMode ? 'Tryb trudny' : 'Tryb łatwy',
                label: _easyMode ? 'Easy' : 'Hard',
                active: true,
                inverted: !_easyMode,
                onPressed: _toggleEasy,
              ),
              _toolButton(
                icon: Icons.lightbulb_outline_rounded,
                tooltip: 'Romaji',
                label: 'Romaji',
                active: _showRomaji,
                onPressed: () => setState(() => _showRomaji = !_showRomaji),
              ),
              _toolButton(
                icon: Icons.visibility_outlined,
                tooltip: 'Pokaż słowo',
                label: 'Słowo',
                active: _showJapanese,
                onPressed: () => setState(() => _showJapanese = !_showJapanese),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _border),
            ),
            child: Column(
              children: [
                Text(
                  _solved ? 'Dobrze!' : 'Z jakich znaków składa się słowo?',
                  style: TextStyle(
                    color: _solved ? _green : _accent.withValues(alpha: 0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  target.polish,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                if (_showJapanese) ...[
                  const SizedBox(height: 4),
                  Text(
                    target.scriptText(_useKatakana),
                    style: const TextStyle(color: _text, fontSize: 18),
                  ),
                ],
                if (_showRomaji) ...[
                  const SizedBox(height: 4),
                  Text(
                    target.romaji,
                    style: const TextStyle(
                      color: _text,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var index = 0; index < _expected.length; index++)
                      Container(
                        width: 38,
                        height: 42,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: _entered[index] == null
                              ? const Color(0xFFF3E2C6)
                              : const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _entered[index] == null ? _border : _green,
                          ),
                        ),
                        child: Text(
                          _entered[index] ?? '_',
                          style: TextStyle(
                            color: _entered[index] == null ? _accent : _green,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (!_easyMode) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _navButton(
                  icon: Icons.text_fields_rounded,
                  tooltip: 'Podstawowe',
                  label: 'Podstawowe',
                  onPressed: () => _scrollToSection(0),
                ),
                _navButton(
                  icon: Icons.volume_up_rounded,
                  tooltip: 'Dakuten i handakuten',
                  label: 'Dakuten',
                  onPressed: () => _scrollToSection(1),
                ),
                _navButton(
                  icon: Icons.auto_awesome_rounded,
                  tooltip: 'Połączone',
                  label: 'Połączone',
                  onPressed: () => _scrollToSection(2),
                ),
                _navButton(
                  icon: Icons.arrow_upward_rounded,
                  tooltip: 'Na górę',
                  label: 'Góra',
                  onPressed: _scrollToTop,
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        Expanded(
          child: _easyMode
              ? SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      for (var index = 0; index < _tiles.length; index++)
                        _tile(
                          _tiles[index],
                          width: 58,
                          height: 58,
                          tileIndex: index,
                          disabled: _usedTileIndices.contains(index),
                        ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  controller: _tileScrollController,
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (
                        var groupIndex = 0;
                        groupIndex < hiraganaGroups.length;
                        groupIndex++
                      ) ...[
                        Padding(
                          key: _sectionKeys[groupIndex],
                          padding: const EdgeInsets.only(top: 4, bottom: 8),
                          child: Text(
                            hiraganaGroups[groupIndex].title,
                            style: const TextStyle(
                              color: _accent,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        GridView.count(
                          crossAxisCount: 6,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 1,
                          children: [
                            for (final entry
                                in hiraganaGroups[groupIndex].entries)
                              _tile(
                                _useKatakana
                                    ? _toKatakana(entry.character)
                                    : entry.character,
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _section('Dodatkowe'),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final character
                                in _useKatakana
                                    ? const <String>['ッ', 'ー']
                                    : const <String>['っ'])
                              _tile(character),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          child: OutlinedButton.icon(
            onPressed: _drawNext,
            icon: const Icon(Icons.shuffle_rounded),
            label: const Text('Losuj inne słowo'),
          ),
        ),
      ],
    );
  }

  String _toKatakana(String value) {
    final buffer = StringBuffer();
    for (final character in value.split('')) {
      final code = character.codeUnitAt(0);
      if (code >= 0x3041 && code <= 0x3096) {
        buffer.write(String.fromCharCode(code + 0x60));
      } else {
        buffer.write(character);
      }
    }
    return buffer.toString();
  }

  Widget _tile(
    String character, {
    double? width,
    double? height,
    int? tileIndex,
    bool disabled = false,
  }) {
    final misplaced = !disabled && _misplacedTiles.contains(character);
    final wrong = !disabled && _wrongTiles.contains(character);
    final background = disabled
        ? const Color(0xFFD7D7D7)
        : misplaced
        ? const Color(0xFFFFF3CD)
        : wrong
        ? const Color(0xFFFDECEA)
        : Colors.white.withValues(alpha: 0.94);
    final border = disabled
        ? const Color(0xFFBDBDBD)
        : misplaced
        ? _yellow
        : wrong
        ? _red
        : _border;

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: disabled
            ? null
            : () => _onTileTap(character, tileIndex: tileIndex),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Text(
            character,
            style: TextStyle(
              color: disabled
                  ? const Color(0xFF9E9E9E)
                  : misplaced
                  ? _yellow
                  : wrong
                  ? _red
                  : _text,
              fontSize: 21,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
