import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/examples_library.dart';
import '../../data/kana_word_library.dart';
import '../../data/lesson_catalog.dart';
import '../../data/questions_library.dart';
import '../../data/remote_list.dart';
import '../../data/remote_list_catalog.dart';
import '../../data/sentences_library.dart';
import '../../models/kana_word.dart';
import '../../models/lesson.dart';
import '../../models/translation_pair.dart';
import '../../utils/kana_word_import.dart';

const Color _accent = Color(0xFF8C5A2B);
const Color _text = Color(0xFF5C4632);
const Color _border = Color(0xFFE6D5BC);

const List<String> _targets = [
  'Przykłady',
  'Pytania',
  'Zdania',
  'Hiragana',
  'Katakana',
];
const String _savedKey = 'remote_lists_v1';

class RemoteListsAdminPanel extends StatefulWidget {
  const RemoteListsAdminPanel({super.key});

  @override
  State<RemoteListsAdminPanel> createState() => _RemoteListsAdminPanelState();
}

class _RemoteListsAdminPanelState extends State<RemoteListsAdminPanel> {
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();

  List<RemotePair>? _preview;
  String? _previewName;
  List<({String name, String url})> _saved = [];
  String? _error;
  String? _message;
  bool _busy = false;
  String _target = _targets.first;
  String? _lessonId;

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _loadSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_savedKey);
    if (raw == null) return;

    final decoded = jsonDecode(raw);
    if (decoded is! List) return;

    final saved = <({String name, String url})>[];
    for (final entry in decoded) {
      if (entry is Map && entry['name'] is String && entry['url'] is String) {
        saved.add((name: entry['name'], url: entry['url']));
      }
    }
    if (mounted) setState(() => _saved = saved);
  }

  Future<void> _saveCurrent() async {
    final name = _nameController.text.trim();
    final url = _urlController.text.trim();
    if (name.isEmpty || url.isEmpty) return;

    final saved = [
      ..._saved.where((item) => item.name != name),
      (name: name, url: url),
    ];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _savedKey,
      jsonEncode([
        for (final item in saved) {'name': item.name, 'url': item.url},
      ]),
    );
    if (mounted) setState(() => _saved = saved);
  }

  Future<void> _fetch([RemoteListPreset? preset]) async {
    final name = (preset?.name ?? _nameController.text).trim();
    final url = (preset?.url ?? _urlController.text).trim();

    final uri = Uri.tryParse(url);
    if (url.isEmpty ||
        uri == null ||
        !uri.hasScheme ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      setState(() => _error = 'Nieprawidłowy adres URL listy');
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
      _message = null;
      _preview = null;
      _previewName = name;
      _nameController.text = name;
      _urlController.text = url;
    });

    try {
      final response = await http.get(uri);
      if (response.statusCode != 200) {
        throw Exception(
          response.statusCode == 401
              ? 'Bina jest prywatny – ustaw publiczny odczyt w JSONBin'
              : 'Błąd HTTP ${response.statusCode}',
        );
      }
      final pairs = parseRemoteList(response.body);
      if (!mounted) return;
      setState(() => _preview = pairs);
      await _saveCurrent();
    } catch (error) {
      if (mounted) {
        setState(() => _error = 'Nie pasuje model danych: $error');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _add() {
    final pairs = _preview;
    if (pairs == null) return;

    if (_target == 'Przykłady' && _lessonId == null) {
      setState(() => _error = 'Wybierz lekcję docelową');
      return;
    }

    var added = 0;
    switch (_target) {
      case 'Przykłady':
        for (final pair in pairs) {
          if (ExamplesLibrary.instance.add(
            _lessonId!,
            LessonExample(
              japanese: pair.japanese,
              romaji: '',
              translation: pair.polish,
            ),
          )) {
            added++;
          }
        }
      case 'Pytania':
        added = QuestionsLibrary.instance.addAll([
          for (final pair in pairs)
            TranslationPair(japanese: pair.japanese, polish: pair.polish),
        ]);
      case 'Zdania':
        added = SentencesLibrary.instance.addAll([
          for (final pair in pairs)
            TranslationPair(japanese: pair.japanese, polish: pair.polish),
        ]);
      case 'Hiragana':
      case 'Katakana':
        {
          final words = <KanaWord>[];
          for (final pair in pairs) {
            try {
              words.add(
                parseKanaWords('${pair.japanese}\t${pair.polish}').first,
              );
            } catch (_) {
              continue;
            }
          }
          added = KanaWordLibrary.instance.addAll(
            words,
            _target == 'Hiragana' ? KanaScript.hiragana : KanaScript.katakana,
          );
        }
    }

    setState(() {
      _message = 'Dodano $added z ${pairs.length} pozycji';
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lessons = allLessons();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Listy z internetu',
            style: TextStyle(
              color: _accent,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Gotowe listy poniżej — kliknij kafelek, pobierz i wybierz, '
            'gdzie zaimportować. Biny muszą mieć włączony publiczny odczyt.',
            style: TextStyle(color: _text, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 16),
          for (final preset in remoteListPresets) ...[
            _presetTile(preset),
            const SizedBox(height: 10),
          ],
          if (_saved.isNotEmpty) ...[
            const SizedBox(height: 6),
            const Text(
              'Zapisane listy',
              style: TextStyle(
                color: _accent,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final item in _saved)
                  ActionChip(
                    label: Text(item.name),
                    onPressed: () => _fetch(
                      RemoteListPreset(
                        id: item.name,
                        name: item.name,
                        url: item.url,
                        description: '',
                      ),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          const Divider(color: _border),
          const SizedBox(height: 12),
          const Text(
            'Dodaj własną listę',
            style: TextStyle(
              color: _accent,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nazwa listy',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlController,
            decoration: const InputDecoration(
              labelText: 'Adres URL JSON',
              hintText: 'https://api.jsonbin.io/v3/b/<id>/latest',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy ? null : () => _fetch(),
            icon: const Icon(Icons.download_rounded),
            label: const Text('Pobierz'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 13),
            ),
          ],
          if (_message != null) ...[
            const SizedBox(height: 12),
            Text(
              _message!,
              style: const TextStyle(color: Colors.green, fontSize: 13),
            ),
          ],
          if (_preview != null) _previewCard(lessons),
        ],
      ),
    );
  }

  Widget _presetTile(RemoteListPreset preset) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          leading: const CircleAvatar(
            backgroundColor: Color(0xFFF3E2C6),
            child: Icon(Icons.cloud_download_rounded, color: _accent),
          ),
          title: Text(
            preset.name,
            style: const TextStyle(
              color: _accent,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            preset.description,
            style: const TextStyle(color: _text, fontSize: 12),
          ),
          trailing: const Icon(Icons.download_rounded, color: _accent),
          onTap: _busy ? null : () => _fetch(preset),
        ),
      ),
    );
  }

  Widget _previewCard(List<LessonInfo> lessons) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${_previewName ?? 'Lista'}: ${_preview!.length} pozycji',
            style: const TextStyle(
              color: _accent,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          for (final pair in _preview!.take(3))
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '${pair.japanese} – ${pair.polish}',
                style: const TextStyle(
                  color: _text,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _target,
            decoration: const InputDecoration(labelText: 'Zaimportuj do'),
            items: [
              for (final target in _targets)
                DropdownMenuItem(value: target, child: Text(target)),
            ],
            onChanged: (value) =>
                setState(() => _target = value ?? _targets.first),
          ),
          if (_target == 'Przykłady') ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _lessonId,
              decoration: const InputDecoration(labelText: 'Lekcja docelowa'),
              items: [
                for (final lesson in lessons)
                  DropdownMenuItem(value: lesson.id, child: Text(lesson.title)),
              ],
              onChanged: (value) => setState(() => _lessonId = value),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton(onPressed: _add, child: const Text('Dodaj')),
        ],
      ),
    );
  }
}
