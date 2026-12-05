import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../data/kanji_library.dart';
import '../models/flashcard.dart';
import '../models/kanji_entry.dart';
import '../theme/app_theme.dart';
import '../utils/kanji_import.dart';
import 'deck_picker.dart';

class KanjiAdminPanel extends StatefulWidget {
  const KanjiAdminPanel({super.key});

  @override
  State<KanjiAdminPanel> createState() => _KanjiAdminPanelState();
}

class _KanjiAdminPanelState extends State<KanjiAdminPanel> {
  final KanjiLibrary _library = KanjiLibrary.instance;

  String _listId = defaultKanjiListId;

  List<FlashcardDeck> get _decks {
    return [
      for (final list in _library.lists)
        FlashcardDeck(
          id: list.id,
          name: list.name,
          createdAt: list.createdAt,
        ),
    ];
  }

  DeckPicker _listPicker({required String selectedId, required ValueChanged<String> onSelected}) {
    return DeckPicker(
      decks: _decks,
      selectedId: selectedId,
      tooltip: 'Wybierz listę',
      sheetTitle: 'Wybierz listę kanji',
      sheetHint: 'Wybierz listę, do której dodasz znaki.',
      allLabel: 'Wszystkie listy',
      onSelected: onSelected,
    );
  }

  Future<void> _renameList(String listId, String currentName) async {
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
      final updated = _library.renameList(listId, controller.text.trim());
      if (!updated && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Talia o takiej nazwie już istnieje.'),
          ),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);
  }

  Future<void> _createList() async {
    final controller = TextEditingController();
    final created = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Nowa talia kanji'),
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
      final list = _library.createList(controller.text.trim());
      if (list != null) {
        setState(() => _listId = list.id);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Talia o takiej nazwie już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), controller.dispose);
  }

  Future<void> _deleteList() async {
    if (!_library.hasList(_listId)) {
      return;
    }
    final name = _library.lists
        .where((list) => list.id == _listId)
        .map((list) => list.name)
        .firstOrNull;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Usuń talię'),
        content: Text('Czy usunąć talię "$name" i jej kanji?'),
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
      _library.removeList(_listId);
      setState(
        () => _listId = _library.lists.isEmpty ? '' : _library.lists.first.id,
      );
    }
  }

  Future<void> _addKanji() async {
    final characterController = TextEditingController();
    final meaningController = TextEditingController();
    final onyomiController = TextEditingController();
    final kunyomiController = TextEditingController();
    final strokesController = TextEditingController();
    final examplesController = TextEditingController();
    var targetList = _listId;

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dodaj kanji'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: characterController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(labelText: 'Znak kanji'),
                ),
                TextField(
                  controller: meaningController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Znaczenie po polsku',
                  ),
                ),
                TextField(
                  controller: onyomiController,
                  decoration: const InputDecoration(
                    labelText: 'Onyomi (przecinkami)',
                  ),
                ),
                TextField(
                  controller: kunyomiController,
                  decoration: const InputDecoration(
                    labelText: 'Kunyomi (przecinkami)',
                  ),
                ),
                TextField(
                  controller: strokesController,
                  decoration: const InputDecoration(
                    labelText: 'Liczba kresek',
                  ),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: examplesController,
                  decoration: const InputDecoration(
                    labelText: 'Przykładowe wyrazy (przecinkami)',
                  ),
                ),
                const SizedBox(height: 12),
                _listPicker(
                  selectedId: targetList,
                  onSelected: (value) => setDialogState(
                    () => targetList = value,
                  ),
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
              onPressed: characterController.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: const Text('Dodaj'),
            ),
          ],
        ),
      ),
    );

    if (added == true) {
      final inserted = _library.add(
        (
          character: characterController.text.trim(),
          meaning: meaningController.text.trim(),
          onyomi: _split(onyomiController.text),
          kunyomi: _split(kunyomiController.text),
          strokes: int.tryParse(strokesController.text.trim()) ?? 0,
          examples: _split(examplesController.text)
              .map((word) => KanjiExample(word: word))
              .toList(),
          listId: targetList,
        ),
      );
      if (!inserted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ten kanji jest już na tej liście.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      characterController.dispose();
      meaningController.dispose();
      onyomiController.dispose();
      kunyomiController.dispose();
      strokesController.dispose();
      examplesController.dispose();
    });
  }

  Future<void> _importKanji() async {
    final controller = TextEditingController();
    String? error;
    var targetList = _listId;

    final imported = await showDialog<List<KanjiInput>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            try {
              Navigator.of(dialogContext).pop(
                parseKanjiFile(controller.text, listId: targetList),
              );
            } catch (exception) {
              setDialogState(
                () => error = exception
                    .toString()
                    .replaceFirst('FormatException: ', ''),
              );
            }
          }

          Future<void> pickFile() async {
            try {
              final files = await FilePicker.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['txt', 'csv', 'tsv', 'json'],
              );
              if (files.isEmpty) {
                return;
              }
              final bytes = await files.first.readAsBytes();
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
            title: const Text('Import kanji'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Jeden znak w linii: kanji, znaczenie, onyomi, '
                    'kunyomi, kreski, przykłady. Separator: 、 lub przecinek. '
                    'Możesz też wkleić listę JSON z polami kanji, onyomi, '
                    'kunyomi, meaning i examples.',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: pickFile,
                      icon: const Icon(Icons.attach_file_rounded, size: 18),
                      label: const Text('Wybierz plik .txt / .csv'),
                    ),
                  ),
                  TextField(
                    controller: controller,
                    maxLines: 8,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: '一、jeden、いち、ひと、1、一人',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _listPicker(
                    selectedId: targetList,
                  onSelected: (value) => setDialogState(
                    () => targetList = value,
                  ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      error!,
                      style: const TextStyle(
                        color: AppColors.error,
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
              FilledButton(
                onPressed: submit,
                child: const Text('Importuj'),
              ),
            ],
          );
        },
      ),
    );

    Future<void>.delayed(
      const Duration(milliseconds: 300),
      controller.dispose,
    );

    if (imported == null || imported.isEmpty) {
      return;
    }
    final added = _library.addMany(imported);
    final skipped = imported.length - added;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            skipped > 0
                ? 'Zaimportowano $added kanji, pominięto $skipped duplikatów.'
                : 'Zaimportowano $added kanji.',
          ),
        ),
      );
    }
  }

  List<String> _split(String value) {
    return value
        .split(RegExp(r'[,、;/\s]+'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _library,
      builder: (context, _) {
        final selectedId = _library.hasList(_listId) ? _listId : '';
        final entries = selectedId.isEmpty
            ? <KanjiEntry>[]
            : _library.entriesIn(selectedId);
        final listName = _library.lists
            .where((list) => list.id == selectedId)
            .map((list) => list.name)
            .firstOrNull;

        return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 6),
            child: Row(
              children: [
                Expanded(
                  child: _library.lists.isEmpty
                      ? const Text(
                          'Brak talii. Utwórz pierwszą.',
                          style: TextStyle(color: AppColors.text, fontSize: 13),
                        )
                      : _listPicker(
                          selectedId: selectedId,
                          onSelected: (value) => setState(() => _listId = value),
                        ),
                ),
                IconButton(
                  onPressed: _createList,
                  icon: const Icon(Icons.create_new_folder_outlined),
                  color: AppColors.accent,
                  tooltip: 'Nowa talia',
                ),
                IconButton(
                  onPressed: selectedId.isEmpty
                      ? null
                      : () => _renameList(selectedId, listName ?? ''),
                  icon: const Icon(Icons.edit_outlined),
                  color: AppColors.accent,
                  tooltip: 'Zmień nazwę talii',
                ),
                IconButton(
                  onPressed: selectedId.isEmpty ? null : _deleteList,
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: AppColors.error,
                  tooltip: 'Usuń talię',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 6, 24, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Kanji: ${entries.length}',
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: selectedId.isEmpty ? null : _importKanji,
                  icon: const Icon(Icons.file_upload_rounded),
                  color: AppColors.accent,
                  tooltip: 'Importuj z pliku',
                ),
                FilledButton.icon(
                  onPressed: selectedId.isEmpty ? null : _addKanji,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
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
                  label: const Text('Dodaj kanji'),
                ),
              ],
            ),
          ),
          Expanded(
            child: entries.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Brak kanji na tej liście.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.text, fontSize: 15),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 48,
                              child: Text(
                                entry.character,
                                style: const TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.meaning,
                                    style: const TextStyle(
                                      color: AppColors.text,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    entry.readings.join('、'),
                                    style: const TextStyle(
                                      color: AppColors.accent,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => _library.remove(entry),
                              icon: const Icon(Icons.delete_outline_rounded),
                              color: AppColors.error,
                              tooltip: 'Usuń',
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ]);
      },
    );
  }
}
