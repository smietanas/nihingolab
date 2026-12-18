import 'dart:convert';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../components/bottom_menu.dart';
import '../../components/deck_picker.dart';
import '../../components/kanji_admin_panel.dart';
import '../../components/search_field.dart';
import '../../components/responsive_grid.dart';
import '../../components/square_category_tile.dart';
import '../../components/update_gate.dart';
import '../../components/verb_forms_admin_panel.dart';
import '../../data/app_settings.dart';
import '../../data/flashcard_library.dart';
import '../../data/grammar_guess_library.dart';
import '../../data/grammar_sections.dart';
import '../../data/lesson_catalog.dart';
import '../../data/listening_library.dart';
import '../../data/questions_library.dart';
import '../../data/remote_list.dart';
import '../../data/remote_list_catalog.dart';
import '../../data/sentences_library.dart';
import '../../models/flashcard.dart';
import '../../models/listening_item.dart';
import '../../models/translation_pair.dart';
import '../../utils/anki_import.dart';
import '../../utils/grammar_guess_import.dart';
import '../../utils/json_import.dart';
import '../../utils/state_backup.dart';
import 'lesson_admin_screen.dart';
import 'feedback_screen.dart';
import 'remote_lists_admin_panel.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);

  final ListeningLibrary _library = ListeningLibrary.instance;
  final SentencesLibrary _sentences = SentencesLibrary.instance;
  final QuestionsLibrary _questions = QuestionsLibrary.instance;
  final GrammarGuessLibrary _grammarGuesses = GrammarGuessLibrary.instance;
  final FlashcardLibrary _flashcards = FlashcardLibrary.instance;

  final Set<ListeningItem> _selectedListening = <ListeningItem>{};
  final Set<TranslationPair> _selectedSentences = <TranslationPair>{};
  final Set<TranslationPair> _selectedQuestions = <TranslationPair>{};

  AudioPlayer? _player;
  int? _section;
  String? _category;
  GrammarSection? _grammarSection;
  List<LessonInfo>? _lessons;
  bool _menuLoading = true;

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _cardSearchController = TextEditingController();
  String _query = '';
  String _cardQuery = '';
  String _selectedDeckId = defaultDeckId;

  FlashcardDeck? get _selectedDeck {
    final deck = _flashcards.decks
        .where((item) => item.id == _selectedDeckId)
        .toList();
    return deck.isEmpty ? null : deck.first;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final lessons = allLessons();
      if (!mounted) {
        return;
      }
      setState(() {
        _lessons = lessons;
        _menuLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _cardSearchController.dispose();
    _player?.dispose();
    super.dispose();
  }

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

  String _fileName(String path) {
    return path.split(RegExp(r'[\\/]')).last;
  }

  Future<void> _addItem([ListeningItem? item]) async {
    final wordController = TextEditingController(text: item?.word ?? '');
    final meaningController = TextEditingController(text: item?.meaning ?? '');
    var audioPath = item?.audioPath;
    String? pickError;

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          Future<void> pickFile() async {
            try {
              final picked = await FilePicker.pickFile();
              if (picked == null || !context.mounted) {
                return;
              }

              var path = picked.path;
              if (path == null) {
                if (kIsWeb) {
                  path = picked.uri.toString();
                } else {
                  final directory = await getApplicationDocumentsDirectory();
                  final rawName = picked.name.replaceAll(
                    RegExp(r'[^A-Za-z0-9._-]'),
                    '_',
                  );
                  final safeName = rawName.isEmpty ? 'audio' : rawName;
                  final targetPath =
                      '${directory.path}/audio_'
                      '${DateTime.now().millisecondsSinceEpoch}_$safeName';
                  final target = File(targetPath);
                  try {
                    await picked.xFile.saveTo(targetPath);
                  } catch (_) {
                    await target.writeAsBytes(await picked.readAsBytes());
                  }
                  path = targetPath;
                }
              }

              if (!context.mounted) {
                return;
              }
              setDialogState(() {
                audioPath = path;
                pickError = null;
              });
            } catch (error) {
              if (!context.mounted) {
                return;
              }
              setDialogState(() {
                pickError = 'Nie udało się wczytać pliku: $error';
              });
            }
          }

          return AlertDialog(
            title: Text(item == null ? 'Dodaj utwór' : 'Edytuj utwór'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: wordController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Odpowiedź po japońsku',
                  ),
                ),
                TextField(
                  controller: meaningController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Znaczenie (po polsku)',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        audioPath == null
                            ? 'Nie wybrano pliku'
                            : _fileName(audioPath!),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: audioPath == null
                              ? _text.withValues(alpha: 0.6)
                              : _text,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: pickFile,
                      child: const Text('Wybierz plik'),
                    ),
                  ],
                ),
                if (pickError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    pickError!,
                    style: const TextStyle(
                      color: Color(0xFFC62828),
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Anuluj'),
              ),
              FilledButton(
                onPressed:
                    wordController.text.trim().isEmpty ||
                        meaningController.text.trim().isEmpty ||
                        audioPath == null
                    ? null
                    : () => Navigator.of(dialogContext).pop(true),
                child: Text(item == null ? 'Dodaj' : 'Zapisz'),
              ),
            ],
          );
        },
      ),
    );

    if (added == true && audioPath != null) {
      final edited = ListeningItem(
        word: wordController.text.trim(),
        meaning: meaningController.text.trim(),
        audioPath: audioPath!,
      );
      if (item == null) {
        _library.add(edited);
      } else {
        _library.update(item, edited);
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      wordController.dispose();
      meaningController.dispose();
    });
  }

  Future<void> _showStateBackup() async {
    final nameController = TextEditingController();
    Future<List<StateSnapshot>> snapshotsFuture = listSnapshots().catchError(
      (Object _) => <StateSnapshot>[],
    );

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          Future<void> reloadSnapshots() async {
            snapshotsFuture = listSnapshots().catchError(
              (Object _) => <StateSnapshot>[],
            );
            setDialogState(() {});
          }

          void showMessage(String message) {
            if (mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(message)));
            }
          }

          return AlertDialog(
            title: const Text('Kopia zapasowa stanu'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Zapisz zdania, pytania, przykłady, fiszki, formy '
                    'czasowników, przypięcia i listy kanji do pliku lub '
                    'bezpośrednio w aplikacji. Nagrania audio nie są '
                    'częścią kopii.',
                    style: TextStyle(fontSize: 13, height: 1.45),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nazwa zapisanego stanu',
                      hintText: 'np. przed powtórką',
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () async {
                      try {
                        final saved = await saveSnapshot(nameController.text);
                        nameController.clear();
                        await reloadSnapshots();
                        showMessage('Zapisano stan: ${saved.name}');
                      } catch (error) {
                        showMessage('Nie udało się zapisać: $error');
                      }
                    },
                    icon: const Icon(Icons.save_rounded),
                    label: const Text('Zapisz stan w aplikacji'),
                  ),
                  const SizedBox(height: 14),
                  const Divider(),
                  const Text(
                    'Zapisane stany',
                    style: TextStyle(
                      color: _accent,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FutureBuilder<List<StateSnapshot>>(
                    future: snapshotsFuture,
                    builder: (context, snapshotData) {
                      final snapshots =
                          snapshotData.data ?? const <StateSnapshot>[];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (snapshots.isEmpty)
                            const Text(
                              'Brak zapisanych stanów.',
                              style: TextStyle(color: _text, fontSize: 13),
                            )
                          else
                            for (final snapshot in snapshots)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: _border),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              snapshot.name,
                                              style: const TextStyle(
                                                color: _text,
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              '${_two(snapshot.createdAt.day)}.'
                                              '${_two(snapshot.createdAt.month)}.'
                                              '${snapshot.createdAt.year} '
                                              '${_two(snapshot.createdAt.hour)}:'
                                              '${_two(snapshot.createdAt.minute)}',
                                              style: TextStyle(
                                                color: _text.withValues(
                                                  alpha: 0.6,
                                                ),
                                                fontSize: 11.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          try {
                                            await restoreSnapshot(snapshot.id);
                                            showMessage(
                                              'Przywrócono stan: ${snapshot.name}',
                                            );
                                          } catch (error) {
                                            showMessage(
                                              'Nie udało się przywrócić: $error',
                                            );
                                          }
                                        },
                                        icon: const Icon(Icons.restore_rounded),
                                        color: _accent,
                                        tooltip: 'Przywróć ten stan',
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          try {
                                            await deleteSnapshot(snapshot.id);
                                            await reloadSnapshots();
                                            showMessage(
                                              'Usunięto zapisany stan.',
                                            );
                                          } catch (error) {
                                            showMessage(
                                              'Nie udało się usunąć: $error',
                                            );
                                          }
                                        },
                                        icon: const Icon(
                                          Icons.delete_outline_rounded,
                                        ),
                                        color: const Color(0xFFC62828),
                                        tooltip: 'Usuń zapisany stan',
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                        ],
                      );
                    },
                  ),
                  const Divider(),
                  FilledButton.icon(
                    onPressed: () async {
                      File? exported;
                      try {
                        exported = await exportState();
                        if (!mounted) {
                          return;
                        }
                        await SharePlus.instance.share(
                          ShareParams(
                            files: [XFile(exported.path)],
                            subject: 'NihingoLab – kopia zapasowa stanu',
                          ),
                        );
                      } catch (error) {
                        showMessage(
                          exported == null
                              ? 'Nie udało się zapisać pliku: $error'
                              : 'Plik zapisany: ${exported.path}. '
                                    'Udostępnianie niedostępne: $error',
                        );
                      }
                    },
                    icon: const Icon(Icons.ios_share_rounded),
                    label: const Text('Eksportuj i wyślij'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () async {
                      try {
                        final picked = await FilePicker.pickFile();
                        if (picked == null) {
                          return;
                        }
                        final text = utf8.decode(
                          await picked.readAsBytes(),
                          allowMalformed: true,
                        );
                        await importStateText(text);
                        showMessage('Stan aplikacji został wczytany.');
                      } catch (error) {
                        showMessage('Nie udało się wczytać: $error');
                      }
                    },
                    icon: const Icon(Icons.file_upload_rounded),
                    label: const Text('Importuj z pliku'),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Zamknij'),
              ),
            ],
          );
        },
      ),
    );

    Future<void>.delayed(
      const Duration(milliseconds: 300),
      nameController.dispose,
    );
  }

  Future<void> _showSettings() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ustawienia'),
        content: AnimatedBuilder(
          animation: AppSettings.instance,
          builder: (context, _) => SwitchListTile(
            title: const Text('Podpisy romaji'),
            subtitle: const Text(
              'Pokazuj romaji pod japońskim tekstem jako pomoc '
              'dla początkującego.',
            ),
            value: AppSettings.instance.showRomaji,
            onChanged: (value) => AppSettings.instance.setShowRomaji(value),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Zamknij'),
          ),
        ],
      ),
    );
  }

  String _two(int value) => value.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final section = _section;
    final category = _category;
    final grammarSection = _grammarSection;
    final title = grammarSection != null
        ? grammarSection.title
        : category != null
        ? (category == 'Gramatyka' ? 'Gramatyki' : category)
        : switch (section) {
            0 => 'Zdania',
            1 => 'Pytania',
            2 => 'Odgadnij ze słuchu',
            3 => 'Odgadnij gramatyki',
            4 => 'Fiszki',
            5 => 'Zgadnij formę czasownika',
            6 => 'Kanji',
            7 => 'Listy z internetu',
            _ => 'Panel administratora',
          };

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
                      onPressed: () {
                        if (grammarSection != null) {
                          setState(() {
                            _grammarSection = null;
                            _query = '';
                            _searchController.clear();
                          });
                        } else if (section == null && category == null) {
                          Navigator.of(context).maybePop();
                        } else {
                          setState(() {
                            _section = null;
                            _category = null;
                            _grammarSection = null;
                          });
                        }
                      },
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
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
              if (section == null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
                  child: SearchField(
                    controller: _searchController,
                    hintText: category == null
                        ? 'Szukaj lekcji lub sekcji...'
                        : 'Szukaj lekcji...',
                    onChanged: (value) => setState(() => _query = value),
                    onClear: () => setState(() => _query = ''),
                  ),
                ),
              Expanded(
                child: grammarSection != null
                    ? _buildGrammarTopics()
                    : category == 'Gramatyka'
                    ? _buildGrammarSections()
                    : category != null
                    ? _buildCategoryLessons()
                    : section == null
                    ? _buildAdminMenu()
                    : AnimatedBuilder(
                        animation: Listenable.merge([
                          _library,
                          _sentences,
                          _questions,
                          _grammarGuesses,
                          _flashcards,
                        ]),
                        builder: (context, _) => switch (section) {
                          0 => _buildSentencesAdmin(),
                          1 => _buildQuestionsAdmin(),
                          2 => _buildListeningAdmin(),
                          3 => _buildGrammarGuessAdmin(),
                          4 => _buildFlashcardsAdmin(),
                          5 => const VerbFormsAdminPanel(),
                          6 => const KanjiAdminPanel(),
                          7 => const RemoteListsAdminPanel(),
                          _ => const KanjiAdminPanel(),
                        },
                      ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdminMenu() {
    if (_menuLoading) {
      return const Center(child: CircularProgressIndicator(color: _accent));
    }

    final query = _query.toLowerCase();
    final sections = <({String label, IconData icon, VoidCallback onTap})>[
      (
        label: 'Zdania',
        icon: Icons.brush_rounded,
        onTap: () => setState(() => _section = 0),
      ),
      (
        label: 'Pytania',
        icon: Icons.help_outline_rounded,
        onTap: () => setState(() => _section = 1),
      ),
      (
        label: 'Odgadnij ze słuchu',
        icon: Icons.hearing_rounded,
        onTap: () => setState(() => _section = 2),
      ),
      (
        label: 'Odgadnij gramatyki',
        icon: Icons.psychology_rounded,
        onTap: () => setState(() => _section = 3),
      ),
      (
        label: 'Fiszki',
        icon: Icons.auto_stories_rounded,
        onTap: () => setState(() => _section = 4),
      ),
      (
        label: 'Zgadnij formę czasownika',
        icon: Icons.edit_note_rounded,
        onTap: () => setState(() => _section = 5),
      ),
      (
        label: 'Kanji',
        icon: Icons.font_download_rounded,
        onTap: () => setState(() => _section = 6),
      ),
      (
        label: 'Listy z internetu',
        icon: Icons.cloud_download_rounded,
        onTap: () => setState(() => _section = 7),
      ),
      (
        label: 'Wyślij feedback',
        icon: Icons.feedback_rounded,
        onTap: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const FeedbackScreen()));
        },
      ),
      (
        label: 'Sprawdź aktualizację',
        icon: Icons.system_update_rounded,
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Sprawdzam aktualizację…')),
          );
          UpdateGate.requestCheck(showResult: true);
        },
      ),
      (
        label: 'Kopia zapasowa stanu',
        icon: Icons.backup_rounded,
        onTap: _showStateBackup,
      ),
      (label: 'Ustawienia', icon: Icons.settings_rounded, onTap: _showSettings),
    ].where((section) => section.label.toLowerCase().contains(query)).toList();

    if (sections.isEmpty) {
      return const Center(
        child: Text(
          'Brak pasujących lekcji',
          style: TextStyle(color: Color(0xFF5C4632), fontSize: 15),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: _tilesGrid([
        for (final section in sections)
          SquareCategoryTile(
            label: section.label,
            icon: section.icon,
            onPressed: section.onTap,
          ),
      ]),
    );
  }

  void _openGrammarTopic(GrammarTopic topic) {
    final id = grammarTopicLessonId(topic.label);
    if (id == null) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LessonAdminScreen(
          lesson: LessonInfo(id: id, title: topic.label, icon: topic.icon),
        ),
      ),
    );
  }

  Future<void> _addGrammarGuess() async {
    final sentenceController = TextEditingController();
    final translationController = TextEditingController();
    final grammarController = TextEditingController();

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          constraints: const BoxConstraints(maxWidth: 600),
          title: const Text('Dodaj fragment'),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Fragment po japońsku',
                    style: TextStyle(
                      color: _text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 150,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _border),
                    ),
                    child: TextField(
                      controller: sentenceController,
                      onChanged: (_) => setDialogState(() {}),
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: const InputDecoration(
                        hintText: '例：これは わたしの ほん です。',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: translationController,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Tłumaczenie (opcjonalnie)',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Użyta gramatyka (klucz)',
                    style: TextStyle(
                      color: _text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 150,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _border),
                    ),
                    child: TextField(
                      controller: grammarController,
                      onChanged: (_) => setDialogState(() {}),
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: const InputDecoration(
                        hintText: '例：の, に, ～てください',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed:
                  sentenceController.text.trim().isEmpty ||
                      grammarController.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Dodaj'),
            ),
          ],
        ),
      ),
    );

    if (added == true) {
      final inserted = _grammarGuesses.add(
        GrammarGuessItem(
          sentence: sentenceController.text.trim(),
          translation: translationController.text.trim(),
          grammar: grammarController.text.trim(),
        ),
      );
      if (!inserted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Taki fragment już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      sentenceController.dispose();
      translationController.dispose();
      grammarController.dispose();
    });
  }

  Future<void> _importGrammarGuesses() async {
    final controller = TextEditingController();
    String? error;

    final imported = await showDialog<List<GrammarGuessItem>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            try {
              final items = parseGrammarGuesses(controller.text);
              Navigator.of(dialogContext).pop(items);
            } catch (exception) {
              setDialogState(() => error = exception.toString());
            }
          }

          Future<void> pickFile() async {
            try {
              final picked = await FilePicker.pickFile();
              if (picked == null) {
                return;
              }
              final text = utf8.decode(
                await picked.readAsBytes(),
                allowMalformed: true,
              );
              if (!context.mounted) {
                return;
              }
              setDialogState(() {
                controller.text = text;
                error = null;
              });
            } catch (exception) {
              if (!context.mounted) {
                return;
              }
              setDialogState(
                () => error = 'Nie udało się wczytać pliku: $exception',
              );
            }
          }

          return AlertDialog(
            title: const Text('Import fragmentów'),
            content: SizedBox(
              width: 520,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: pickFile,
                      icon: const Icon(Icons.attach_file_rounded, size: 18),
                      label: const Text('Wybierz plik .json / .txt'),
                    ),
                  ),
                  TextField(
                    controller: controller,
                    maxLines: 8,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText:
                          '[\n  ["tekst", "tłumaczenie", "の, に"],\n'
                          '  ["...", "...", "..."]\n]',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      error!,
                      style: const TextStyle(
                        color: Color(0xFFC62828),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Anuluj'),
              ),
              FilledButton(onPressed: submit, child: const Text('Importuj')),
            ],
          );
        },
      ),
    );

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);

    if (imported == null || imported.isEmpty) {
      return;
    }

    final added = _grammarGuesses.addMany(imported);
    final skipped = imported.length - added;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            skipped > 0
                ? 'Zaimportowano $added fragmentów, pominięto $skipped duplikatów.'
                : 'Zaimportowano $added fragmentów.',
          ),
        ),
      );
    }
  }

  Future<void> _addFlashcard() async {
    final wordController = TextEditingController();
    final translationController = TextEditingController();
    final deckName = _selectedDeck?.name ?? 'Domyślna';

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dodaj fiszkę'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    'Talia: $deckName',
                    style: const TextStyle(
                      color: _text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextField(
                  controller: wordController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Słowo po japońsku',
                  ),
                ),
                TextField(
                  controller: translationController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(labelText: 'Tłumaczenie'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed:
                  wordController.text.trim().isEmpty ||
                      translationController.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Dodaj'),
            ),
          ],
        ),
      ),
    );

    if (added == true) {
      final inserted = _flashcards.add(
        wordController.text.trim(),
        translationController.text.trim(),
        deckId: _selectedDeckId,
      );
      if (!inserted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Taka fiszka już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      wordController.dispose();
      translationController.dispose();
    });
  }

  Future<void> _renameDeck(String deckId, String currentName) async {
    final controller = TextEditingController(text: currentName);
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Zmień nazwę talii'),
          content: TextField(
            controller: controller,
            onChanged: (_) => setDialogState(() {}),
            decoration: const InputDecoration(labelText: 'Nazwa talii'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed: controller.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Zapisz'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      final updated = _flashcards.renameDeck(deckId, controller.text.trim());
      if (!updated && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Talia o takiej nazwie już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);
  }

  Future<void> _createDeck() async {
    final controller = TextEditingController();

    final created = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Nowa talia'),
          content: TextField(
            controller: controller,
            onChanged: (_) => setDialogState(() {}),
            decoration: const InputDecoration(labelText: 'Nazwa talii'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed: controller.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Utwórz'),
            ),
          ],
        ),
      ),
    );

    if (created == true) {
      final deck = _flashcards.createDeck(controller.text.trim());
      if (deck != null) {
        setState(() => _selectedDeckId = deck.id);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Talia o takiej nazwie już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);
  }

  Future<void> _deleteDeck() async {
    final deck = _selectedDeck;
    if (deck == null || deck.id == defaultDeckId) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Usuń talię'),
        content: Text('Czy usunąć talię "${deck.name}" wraz z jej fiszkami?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Anuluj'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Usuń'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      _flashcards.removeDeck(deck.id);
      setState(() => _selectedDeckId = defaultDeckId);
    }
  }

  Future<void> _importAnki() async {
    final controller = TextEditingController();
    var reverse = false;
    String? error;
    final deckName = _selectedDeck?.name ?? 'Domyślna';

    final imported = await showDialog<List<FlashcardInput>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            try {
              var items = parseAnkiExport(controller.text);
              if (reverse) {
                items = [
                  for (final item in items)
                    (word: item.translation, translation: item.word),
                ];
              }
              Navigator.of(dialogContext).pop(items);
            } catch (exception) {
              setDialogState(
                () => error = exception.toString().replaceFirst(
                  'FormatException: ',
                  '',
                ),
              );
            }
          }

          Future<void> pickFile() async {
            try {
              final pickedFiles = await FilePicker.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['txt', 'tsv', 'csv', 'json'],
              );
              if (pickedFiles.isEmpty) {
                return;
              }
              final bytes = await pickedFiles.first.readAsBytes();
              final text = utf8.decode(bytes, allowMalformed: true);
              if (!context.mounted) {
                return;
              }
              setDialogState(() {
                controller.text = text;
                error = null;
              });
            } catch (exception) {
              if (!context.mounted) {
                return;
              }
              setDialogState(
                () => error = 'Nie udało się wczytać pliku: $exception',
              );
            }
          }

          return AlertDialog(
            title: const Text('Import z Anki'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Import do talii: $deckName',
                    style: const TextStyle(
                      color: _text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Wklej eksport z Anki lub wybierz plik. '
                    'Pierwsza kolumna to słowo, druga tłumaczenie.',
                    style: TextStyle(color: _text, fontSize: 12.5),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: pickFile,
                      icon: const Icon(Icons.attach_file_rounded, size: 18),
                      label: const Text('Wybierz plik .txt / .csv / .json'),
                    ),
                  ),
                  TextField(
                    controller: controller,
                    maxLines: 8,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'ねこ\tkot\nいぬ\tpies',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                    ),
                  ),
                  CheckboxListTile(
                    value: reverse,
                    onChanged: (value) =>
                        setDialogState(() => reverse = value ?? false),
                    title: const Text('Zamień przód i tył kart'),
                    activeColor: _accent,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      error!,
                      style: const TextStyle(
                        color: Color(0xFFC62828),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Anuluj'),
              ),
              FilledButton(onPressed: submit, child: const Text('Importuj')),
            ],
          );
        },
      ),
    );

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);

    if (imported == null || imported.isEmpty) {
      return;
    }

    final added = _flashcards.addMany(imported, deckId: _selectedDeckId);
    final skipped = imported.length - added;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            skipped > 0
                ? 'Zaimportowano $added fiszek, pominięto $skipped duplikatów.'
                : 'Zaimportowano $added fiszek.',
          ),
        ),
      );
    }
  }

  Future<void> _editFlashcard(Flashcard card) async {
    final wordController = TextEditingController(text: card.word);
    final translationController = TextEditingController(text: card.translation);
    var deckId = card.deckId;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Edytuj fiszkę'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: wordController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Słowo po japońsku',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: translationController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(labelText: 'Tłumaczenie'),
                ),
                const SizedBox(height: 16),
                DeckPicker(
                  decks: _flashcards.decks,
                  selectedId: deckId,
                  counts: {
                    for (final deck in _flashcards.decks)
                      deck.id: _flashcards.cardCountForDeck(deck.id),
                  },
                  onSelected: (value) => setDialogState(() => deckId = value),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed:
                  wordController.text.trim().isEmpty ||
                      translationController.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Zapisz'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      final updated = _flashcards.update(
        card,
        word: wordController.text.trim(),
        translation: translationController.text.trim(),
        deckId: deckId,
      );
      if (!updated && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fiszka o takich danych już istnieje.')),
        );
      } else if (deckId != card.deckId && mounted) {
        setState(() => _selectedDeckId = deckId);
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      wordController.dispose();
      translationController.dispose();
    });
  }

  Widget _buildFlashcardsAdmin() {
    final decks = _flashcards.decks;
    final selectedDeckId = decks.any((deck) => deck.id == _selectedDeckId)
        ? _selectedDeckId
        : defaultDeckId;
    final cards = _flashcards.cardsForDeck(selectedDeckId);
    final query = _cardQuery.toLowerCase().trim();
    final visibleCards = query.isEmpty
        ? cards
        : cards
              .where(
                (card) =>
                    card.word.toLowerCase().contains(query) ||
                    card.translation.toLowerCase().contains(query),
              )
              .toList();
    final deckName =
        decks
            .where((deck) => deck.id == selectedDeckId)
            .map((deck) => deck.name)
            .firstOrNull ??
        'Domyślna';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Fiszki: ${_flashcards.cards.length}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: _addFlashcard,
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Dodaj fiszkę'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: Row(
            children: [
              Expanded(
                child: DeckPicker(
                  decks: decks,
                  selectedId: selectedDeckId,
                  counts: {
                    for (final deck in decks)
                      deck.id: _flashcards.cardCountForDeck(deck.id),
                  },
                  onSelected: (value) =>
                      setState(() => _selectedDeckId = value),
                ),
              ),
              IconButton(
                onPressed: _createDeck,
                icon: const Icon(Icons.create_new_folder_outlined),
                color: _accent,
                tooltip: 'Nowa talia',
              ),
              IconButton(
                onPressed: () => _renameDeck(selectedDeckId, deckName),
                icon: const Icon(Icons.edit_outlined),
                color: _accent,
                tooltip: 'Zmień nazwę talii',
              ),
              IconButton(
                onPressed: selectedDeckId == defaultDeckId ? null : _deleteDeck,
                icon: const Icon(Icons.delete_outline_rounded),
                color: const Color(0xFFC62828),
                tooltip: 'Usuń talię',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Karty w talii "$deckName": ${cards.length}',
                  style: const TextStyle(color: _text, fontSize: 12.5),
                ),
              ),
              IconButton(
                onPressed: _importAnki,
                icon: const Icon(Icons.file_upload_rounded),
                color: _accent,
                tooltip: 'Import z Anki',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: SearchField(
            controller: _cardSearchController,
            hintText: 'Szukaj karty w tej talii...',
            onChanged: (value) => setState(() => _cardQuery = value),
            onClear: () => setState(() => _cardQuery = ''),
          ),
        ),
        Expanded(
          child: cards.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Brak fiszek w talii "$deckName". '
                      'Dodaj słowo albo zaimportuj listę z Anki.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: _text, fontSize: 15),
                    ),
                  ),
                )
              : visibleCards.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Brak kart pasujących do "$_cardQuery".',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: _text, fontSize: 15),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                  itemCount: visibleCards.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final card = visibleCards[index];
                    final date = card.nextReview.toLocal();
                    final dateText = '${date.day}.${date.month}.${date.year}';
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card.word,
                                  style: const TextStyle(
                                    color: _accent,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  card.translation,
                                  style: const TextStyle(
                                    color: _text,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Powtórka: $dateText · '
                                  '${card.intervalDays} dni',
                                  style: TextStyle(
                                    color: _text.withValues(alpha: 0.6),
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _editFlashcard(card),
                            icon: const Icon(Icons.edit_outlined),
                            color: _accent,
                            tooltip: 'Edytuj',
                          ),
                          IconButton(
                            onPressed: () => _flashcards.remove(card),
                            icon: const Icon(Icons.delete_outline_rounded),
                            color: const Color(0xFFC62828),
                            tooltip: 'Usuń',
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildGrammarGuessAdmin() {
    final items = _grammarGuesses.items;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Fragmenty: ${items.length}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: _addGrammarGuess,
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Dodaj fragment'),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _importGrammarGuesses,
                icon: const Icon(Icons.file_upload_rounded),
                color: _accent,
                tooltip: 'Import listy',
              ),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Brak fragmentów. Dodaj pierwszy fragment do ćwiczenia.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _text, fontSize: 15),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.sentence,
                                  style: const TextStyle(
                                    color: _accent,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                if (item.translation.isNotEmpty) ...[
                                  Text(
                                    item.translation,
                                    style: const TextStyle(
                                      color: _text,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                ],
                                Text(
                                  'Gramatyka: ${item.grammar}',
                                  style: const TextStyle(
                                    color: _text,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _grammarGuesses.remove(item),
                            icon: const Icon(Icons.delete_outline_rounded),
                            color: const Color(0xFFC62828),
                            tooltip: 'Usuń',
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildGrammarSections() {
    final query = _query.toLowerCase();
    final sections = grammarSections
        .where((section) => section.title.toLowerCase().contains(query))
        .toList();

    if (sections.isEmpty) {
      return const Center(
        child: Text(
          'Brak pasujących działów',
          style: TextStyle(color: Color(0xFF5C4632), fontSize: 15),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: _tilesGrid([
        for (final section in sections)
          SquareCategoryTile(
            label: section.title,
            icon: section.icon,
            maxLines: 3,
            onPressed: () {
              if (section.topics.length == 1) {
                _openGrammarTopic(section.topics.first);
                return;
              }
              setState(() {
                _grammarSection = section;
                _query = '';
                _searchController.clear();
              });
            },
          ),
      ]),
    );
  }

  Widget _buildGrammarTopics() {
    final section = _grammarSection!;
    final query = _query.toLowerCase();
    final topics = section.topics
        .where((topic) => topic.label.toLowerCase().contains(query))
        .toList();

    if (topics.isEmpty) {
      return const Center(
        child: Text(
          'Brak pasujących tematów',
          style: TextStyle(color: Color(0xFF5C4632), fontSize: 15),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: _tilesGrid([
        for (final topic in topics)
          SquareCategoryTile(
            label: topic.label,
            icon: topic.icon,
            maxLines: 3,
            onPressed: () => _openGrammarTopic(topic),
          ),
      ]),
    );
  }

  Widget _buildCategoryLessons() {
    final category = _category!;
    final query = _query.toLowerCase();
    final lessons = (_lessons ?? const <LessonInfo>[])
        .where(
          (lesson) =>
              _groupFor(lesson.id) == category &&
              lesson.title.toLowerCase().contains(query),
        )
        .toList();

    if (lessons.isEmpty) {
      return const Center(
        child: Text(
          'Brak pasujących lekcji',
          style: TextStyle(color: Color(0xFF5C4632), fontSize: 15),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: _tilesGrid([
        for (final lesson in lessons)
          SquareCategoryTile(
            label: lesson.title,
            icon: lesson.icon,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => LessonAdminScreen(lesson: lesson),
              ),
            ),
          ),
      ]),
    );
  }

  static String _groupFor(String id) {
    const generalIds = {
      'particles',
      'verbs',
      'adjectives',

      'pytania',
      'demonstratives',
      'imasuArimasu',
      'sukiKirai',
      'totemoAmari',
    };
    const grammarIds = {
      'forma_te',
      'formaProstaCzasowniki',
      'formaProstaPrzymiotniki',
      'komentowanie',
      'opisywanie_stanu',
      'doswiadczenie',
      'tatari',
      'nominalizacja',
      'dawanieOtrzymywanie',
      'miecCos',
      'pozycja',
      'karaMade',
      'poniewazKara',
      'tai',
      'kute',
      'maeni',
      'teRenyuu',
      'teKara',
      'nai',
      'nakereba',
      'nakutemo',
      'teImasu',
      'teMoi',
      'teIkenai',
      'teKudasai',
      'naideKudasai',
      'toki',
      'kata',
      'ichiban',
      'yori',
      'hoshi',
      'mashou',
      'masenka',
    };

    if (generalIds.contains(id) || id.startsWith('gen_')) {
      return 'Ogólne';
    }
    if (grammarIds.contains(id) || id.startsWith('g_')) {
      return 'Gramatyka';
    }
    if (isNumberTopicId(id)) {
      return 'Liczbowe';
    }
    return 'Ogólne';
  }

  Widget _tilesGrid(List<Widget> tiles) {
    return ResponsiveCategoryGrid(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1,
      children: tiles,
    );
  }

  Future<void> _addSentence() async {
    final polishController = TextEditingController();
    final japaneseController = TextEditingController();

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dodaj zdanie'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: polishController,
                onChanged: (_) => setDialogState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Zdanie po polsku',
                ),
              ),
              TextField(
                controller: japaneseController,
                onChanged: (_) => setDialogState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Tłumaczenie po japońsku',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed:
                  polishController.text.trim().isEmpty ||
                      japaneseController.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Dodaj'),
            ),
          ],
        ),
      ),
    );

    if (added == true) {
      _sentences.add(
        TranslationPair(
          japanese: japaneseController.text.trim(),
          polish: polishController.text.trim(),
        ),
      );
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      polishController.dispose();
      japaneseController.dispose();
    });
  }

  Future<void> _downloadRemotePairs({required bool forQuestions}) async {
    final preset = remoteListPresets.firstWhere(
      (item) =>
          item.id == (forQuestions ? 'conversation_questions' : 'no_sentences'),
    );
    try {
      final response = await http
          .get(Uri.parse(preset.url))
          .timeout(const Duration(seconds: 20));
      if (response.statusCode != 200) {
        throw Exception('Błąd HTTP ${response.statusCode}');
      }
      final pairs = [
        for (final pair in parseRemoteList(response.body))
          TranslationPair(japanese: pair.japanese, polish: pair.polish),
      ];
      if (!mounted) return;
      final added = forQuestions
          ? _questions.addAll(pairs)
          : _sentences.addAll(pairs);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Dodano $added pozycji z listy „${preset.name}”'),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nie udało się pobrać listy: $error')),
      );
    }
  }

  Future<void> _importPairs({required bool forQuestions}) async {
    final controller = TextEditingController();
    String? error;

    final imported = await showDialog<List<TranslationPair>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            try {
              final items = parseAdminPairs(
                controller.text,
                forQuestions: forQuestions,
              );
              Navigator.of(dialogContext).pop(items);
            } catch (exception) {
              setDialogState(() => error = exception.toString());
            }
          }

          Future<void> pickJsonFile() async {
            try {
              final picked = await FilePicker.pickFile();
              if (picked == null) {
                return;
              }
              final bytes = await picked.readAsBytes();
              final text = utf8.decode(bytes, allowMalformed: true);
              if (!context.mounted) {
                return;
              }
              setDialogState(() {
                controller.text = text;
                error = null;
              });
            } catch (exception) {
              if (!context.mounted) {
                return;
              }
              setDialogState(
                () => error = 'Nie udało się wczytać pliku: $exception',
              );
            }
          }

          return AlertDialog(
            title: Text(forQuestions ? 'Import pytań' : 'Import zdań'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: pickJsonFile,
                      icon: const Icon(Icons.attach_file_rounded, size: 18),
                      label: const Text('Wybierz plik .txt / .json'),
                    ),
                  ),
                  TextField(
                    controller: controller,
                    maxLines: 8,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: forQuestions
                          ? 'Pytanie po polsku\nPytanie po Japońsku'
                          : 'Zdanie po polsku\nZdanie po Japońsku',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      error!,
                      style: const TextStyle(
                        color: Color(0xFFC62828),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Anuluj'),
              ),
              FilledButton(onPressed: submit, child: const Text('Importuj')),
            ],
          );
        },
      ),
    );

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);

    if (imported == null || imported.isEmpty) {
      return;
    }

    final added = forQuestions
        ? _questions.addAll(imported)
        : _sentences.addAll(imported);
    final skipped = imported.length - added;

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            skipped > 0
                ? 'Zaimportowano $added pozycji, pominięto $skipped duplikatów.'
                : 'Zaimportowano $added pozycji.',
          ),
        ),
      );
    }
  }

  void _toggleAll<T>(Set<T> selected, List<T> items) {
    setState(() {
      if (items.isNotEmpty && selected.length == items.length) {
        selected.clear();
      } else {
        selected
          ..clear()
          ..addAll(items);
      }
    });
  }

  void _toggleOne<T>(Set<T> selected, T item) {
    setState(() {
      if (!selected.add(item)) {
        selected.remove(item);
      }
    });
  }

  Widget _selectionBar({
    required bool allSelected,
    required VoidCallback onToggleAll,
    required int selectedCount,
    required VoidCallback onDelete,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Row(
        children: [
          Checkbox(
            value: allSelected,
            onChanged: (_) => onToggleAll(),
            activeColor: _accent,
          ),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onToggleAll,
              child: Text(
                allSelected ? 'Odznacz wszystkie' : 'Zaznacz wszystkie',
                style: const TextStyle(color: _text, fontSize: 13.5),
              ),
            ),
          ),
          TextButton.icon(
            onPressed: selectedCount == 0 ? null : onDelete,
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: Text('Usuń ($selectedCount)'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFC62828),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addQuestion() async {
    final polishController = TextEditingController();
    final japaneseController = TextEditingController();

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dodaj pytanie'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: polishController,
                onChanged: (_) => setDialogState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Pytanie po polsku',
                ),
              ),
              TextField(
                controller: japaneseController,
                onChanged: (_) => setDialogState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Tłumaczenie po japońsku',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Anuluj'),
            ),
            FilledButton(
              onPressed:
                  polishController.text.trim().isEmpty ||
                      japaneseController.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Dodaj'),
            ),
          ],
        ),
      ),
    );

    if (added == true) {
      _questions.add(
        TranslationPair(
          japanese: japaneseController.text.trim(),
          polish: polishController.text.trim(),
        ),
      );
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      polishController.dispose();
      japaneseController.dispose();
    });
  }

  Widget _buildQuestionsAdmin() {
    final items = _questions.items;
    final selected = items.where(_selectedQuestions.contains).toSet();
    final allSelected = items.isNotEmpty && selected.length == items.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Pytania: ${items.length}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _downloadRemotePairs(forQuestions: true),
                icon: const Icon(Icons.cloud_download_rounded),
                color: _accent,
                tooltip: 'Pobierz listę pytań',
              ),
              IconButton(
                onPressed: () => _importPairs(forQuestions: true),
                icon: const Icon(Icons.paste_rounded),
                color: _accent,
                tooltip: 'Wklej listę',
              ),
              FilledButton.icon(
                onPressed: _addQuestion,
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Dodaj pytanie'),
              ),
            ],
          ),
        ),
        if (items.isNotEmpty)
          _selectionBar(
            allSelected: allSelected,
            selectedCount: selected.length,
            onToggleAll: () => _toggleAll(_selectedQuestions, items),
            onDelete: () {
              _questions.removeAll(selected);
              setState(_selectedQuestions.clear);
            },
          ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Brak pytań. Dodaj pierwsze pytanie albo '
                      'zaimportuj listę z pliku.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _text, fontSize: 15),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: _selectedQuestions.contains(item),
                            onChanged: (_) =>
                                _toggleOne(_selectedQuestions, item),
                            activeColor: _accent,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.polish,
                                  style: const TextStyle(
                                    color: _text,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.japanese,
                                  style: const TextStyle(
                                    color: _accent,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _questions.remove(item),
                            icon: const Icon(Icons.delete_outline_rounded),
                            color: const Color(0xFFC62828),
                            tooltip: 'Usuń',
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSentencesAdmin() {
    final items = _sentences.items;
    final selected = items.where(_selectedSentences.contains).toSet();
    final allSelected = items.isNotEmpty && selected.length == items.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Zdania: ${items.length}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _downloadRemotePairs(forQuestions: false),
                icon: const Icon(Icons.cloud_download_rounded),
                color: _accent,
                tooltip: 'Pobierz listę zdań',
              ),
              IconButton(
                onPressed: () => _importPairs(forQuestions: false),
                icon: const Icon(Icons.paste_rounded),
                color: _accent,
                tooltip: 'Wklej listę',
              ),
              FilledButton.icon(
                onPressed: _addSentence,
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Dodaj zdanie'),
              ),
            ],
          ),
        ),
        if (items.isNotEmpty)
          _selectionBar(
            allSelected: allSelected,
            selectedCount: selected.length,
            onToggleAll: () => _toggleAll(_selectedSentences, items),
            onDelete: () {
              _sentences.removeAll(selected);
              setState(_selectedSentences.clear);
            },
          ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Text(
                    'Brak zdań. Dodaj pierwsze zdanie albo '
                    'zaimportuj listę z pliku.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: _text, fontSize: 15),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: _selectedSentences.contains(item),
                            onChanged: (_) =>
                                _toggleOne(_selectedSentences, item),
                            activeColor: _accent,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.polish,
                                  style: const TextStyle(
                                    color: _text,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.japanese,
                                  style: const TextStyle(
                                    color: _accent,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _sentences.remove(item),
                            icon: const Icon(Icons.delete_outline_rounded),
                            color: const Color(0xFFC62828),
                            tooltip: 'Usuń',
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildListeningAdmin() {
    final items = _library.items;
    final selected = items.where(_selectedListening.contains).toSet();
    final allSelected = items.isNotEmpty && selected.length == items.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Materiały dźwiękowe: ${items.length}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: _addItem,
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Dodaj utwór'),
              ),
            ],
          ),
        ),
        if (items.isNotEmpty)
          _selectionBar(
            allSelected: allSelected,
            selectedCount: selected.length,
            onToggleAll: () => _toggleAll(_selectedListening, items),
            onDelete: () {
              _library.removeAll(selected);
              setState(_selectedListening.clear);
            },
          ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Brak utworów. Dodaj pierwszy materiał dźwiękowy.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _text, fontSize: 15, height: 1.5),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: _selectedListening.contains(item),
                            onChanged: (_) =>
                                _toggleOne(_selectedListening, item),
                            activeColor: _accent,
                          ),
                          IconButton(
                            onPressed: () => _play(item.audioPath),
                            icon: const Icon(Icons.play_arrow_rounded),
                            color: _accent,
                            tooltip: 'Odtwórz',
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.word,
                                  style: const TextStyle(
                                    color: _accent,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.meaning,
                                  style: const TextStyle(
                                    color: _text,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _fileName(item.audioPath),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: _text.withValues(alpha: 0.6),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _addItem(item),
                            icon: const Icon(Icons.edit_outlined),
                            color: _accent,
                            tooltip: 'Edytuj',
                          ),
                          IconButton(
                            onPressed: () => _library.remove(item),
                            icon: const Icon(Icons.delete_outline_rounded),
                            color: const Color(0xFFC62828),
                            tooltip: 'Usuń',
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
