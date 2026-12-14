import 'dart:math';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../components/bottom_menu.dart';
import '../../components/kana_scroll_rail.dart';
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
  final TextEditingController _bulkController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  final ScrollController _tileScrollController = ScrollController();
  late final List<GlobalKey> _sectionKeys = List<GlobalKey>.generate(
    hiraganaGroups.length,
    (_) => GlobalKey(),
  );

  int _tab = 0;
  String? _message;
  String? _error;
  List<KanaWord>? _remoteWords;
  bool _busy = false;

  int _targetIndex = 0;
  List<String?> _entered = <String?>[];
  List<String> _tiles = <String>[];
  final Set<String> _wrongTiles = <String>{};
  final Set<String> _misplacedTiles = <String>{};
  bool _solved = false;
  bool _easyMode = false;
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
    _bulkController.dispose();
    _urlController.dispose();
    _tileScrollController.dispose();
    super.dispose();
  }

  void _prepareRound() {
    _entered = List<String?>.filled(_expected.length, null);
    _wrongTiles.clear();
    _misplacedTiles.clear();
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

  void _onTileTap(String character) {
    if (_solved || _words.isEmpty) return;

    final next = _entered.indexWhere((slot) => slot == null);
    if (next < 0) return;

    if (_expected[next] == character) {
      setState(() => _entered[next] = character);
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

  void _addBulk() {
    try {
      final words = parseKanaWords(_bulkController.text);
      final added = _library.addAll(words, _script);
      setState(() {
        _message = 'Dodano słów: $added';
        _error = null;
      });
      if (added > 0) _bulkController.clear();
    } catch (error) {
      setState(() {
        _error = error.toString();
        _message = null;
      });
    }
  }

  Future<void> _fetchRemote([RemoteListPreset? preset]) async {
    if (preset != null) {
      setState(() {
        _useKatakana = preset.id.startsWith('katakana');
        _prepareRound();
      });
    }
    final url = (preset?.url ?? _urlController.text).trim();
    final uri = Uri.tryParse(url);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      setState(() => _error = 'Nieprawidłowy adres URL listy');
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
      _message = null;
      _remoteWords = null;
      _urlController.text = url;
    });
    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('Błąd HTTP ${response.statusCode}');
      }
      final words = parseKanaWords(response.body);
      if (!mounted) return;
      setState(() {
        _remoteWords = words;
        _message = 'Pobrano słów: ${words.length}';
      });
    } catch (error) {
      if (mounted) setState(() => _error = 'Nie udało się pobrać: $error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _addRemote() {
    final words = _remoteWords;
    if (words == null) return;
    final added = _library.addAll(words, _script);
    setState(() {
      _message = 'Dodano słów: $added';
      _remoteWords = null;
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
                      child: _tabButton(0, 'Dodaj słowka', Icons.add_rounded),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _tabButton(1, 'Ćwiczenia', Icons.games_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: AnimatedBuilder(
                  animation: _library,
                  builder: (context, _) =>
                      _tab == 0 ? _buildAddTab() : _buildGame(),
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
        _scriptToggle(),
        const SizedBox(height: 14),
        _section('Dodaj pojedynczo'),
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
        _section('Dodaj z listy'),
        TextField(
          controller: _bulkController,
          maxLines: 5,
          style: const TextStyle(fontSize: 13),
          decoration: const InputDecoration(
            hintText: 'くるま kuruma samochód\nねこ neko kot',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _addBulk,
          icon: const Icon(Icons.playlist_add_rounded),
          label: const Text('Dodaj z listy'),
        ),
        const SizedBox(height: 18),
        _section('Import z internetu'),
        Wrap(
          spacing: 8,
          children: [
            for (final preset in remoteListPresets.where(
              (item) =>
                  item.id == 'hiragana_words' || item.id == 'katakana_words',
            ))
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _fetchRemote(preset),
                icon: Icon(
                  preset.id.startsWith('hiragana')
                      ? Icons.text_fields_rounded
                      : Icons.abc_rounded,
                  size: 16,
                ),
                label: Text(preset.name),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _urlController,
          decoration: const InputDecoration(
            hintText: 'https://…/lista.json',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _busy ? null : _fetchRemote,
          icon: const Icon(Icons.cloud_download_rounded),
          label: Text(_busy ? 'Pobieranie…' : 'Pobierz listę'),
        ),
        if (_remoteWords != null) ...[
          const SizedBox(height: 8),
          Text(
            'Podgląd: ${_remoteWords!.take(4).map((word) => word.hiragana).join(', ')}',
            style: const TextStyle(color: _text, fontSize: 12.5),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _addRemote,
            icon: const Icon(Icons.check_rounded),
            label: Text('Dodaj ${_remoteWords!.length} słówek'),
          ),
        ],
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
    return Row(
      children: [
        Expanded(child: _scriptButton('Hiragana', KanaScript.hiragana)),
        const SizedBox(width: 10),
        Expanded(child: _scriptButton('Katakana', KanaScript.katakana)),
      ],
    );
  }

  Widget _scriptButton(String label, KanaScript script) {
    final selected = _script == script;
    return Material(
      color: selected ? _accent : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: () {
          if (selected) return;
          setState(() {
            _useKatakana = script == KanaScript.katakana;
            _prepareRound();
          });
        },
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? _accent : _border),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : _accent,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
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

  Widget _toolButton({
    required IconData icon,
    required String tooltip,
    required bool active,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      tooltip: tooltip,
      color: active ? Colors.white : _accent,
      style: IconButton.styleFrom(
        backgroundColor: active ? _accent : Colors.white.withValues(alpha: 0.7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: active ? _accent : _border),
        ),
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _toolButton(
                icon: Icons.swap_horiz_rounded,
                tooltip: _useKatakana ? 'Hiragana' : 'Katakana',
                active: _useKatakana,
                onPressed: _toggleScript,
              ),
              _toolButton(
                icon: _easyMode
                    ? Icons.stars_rounded
                    : Icons.star_border_rounded,
                tooltip: _easyMode ? 'Tryb trudny' : 'Tryb łatwy',
                active: _easyMode,
                onPressed: _toggleEasy,
              ),
              _toolButton(
                icon: Icons.lightbulb_outline_rounded,
                tooltip: 'Romaji',
                active: _showRomaji,
                onPressed: () => setState(() => _showRomaji = !_showRomaji),
              ),
              _toolButton(
                icon: Icons.visibility_outlined,
                tooltip: 'Pokaż słowo',
                active: _showJapanese,
                onPressed: () => setState(() => _showJapanese = !_showJapanese),
              ),
              const Spacer(),
              Text(
                _easyMode ? 'easy' : 'hard',
                style: const TextStyle(
                  color: _accent,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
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
                      for (final character in _tiles)
                        _tile(character, width: 58, height: 58),
                    ],
                  ),
                )
              : Stack(
                  children: [
                    SingleChildScrollView(
                      controller: _tileScrollController,
                      padding: const EdgeInsets.fromLTRB(20, 4, 56, 24),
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
                    Positioned(
                      right: 8,
                      top: 0,
                      bottom: 0,
                      child: Align(
                        alignment: const Alignment(0, -0.6),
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

  Widget _tile(String character, {double? width, double? height}) {
    final misplaced = _misplacedTiles.contains(character);
    final wrong = _wrongTiles.contains(character);
    final background = misplaced
        ? const Color(0xFFFFF3CD)
        : wrong
        ? const Color(0xFFFDECEA)
        : Colors.white.withValues(alpha: 0.94);
    final border = misplaced
        ? _yellow
        : wrong
        ? _red
        : _border;

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: () => _onTileTap(character),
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
              color: misplaced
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
