import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../data/verb_forms_library.dart';
import '../models/verb_form_entry.dart';
import '../theme/app_theme.dart';
import '../utils/verb_forms_import.dart';
import 'segmented_tab_bar.dart';

class VerbFormsAdminPanel extends StatefulWidget {
  const VerbFormsAdminPanel({super.key});

  @override
  State<VerbFormsAdminPanel> createState() => _VerbFormsAdminPanelState();
}

class _VerbFormsAdminPanelState extends State<VerbFormsAdminPanel> {
  final VerbFormsLibrary _library = VerbFormsLibrary.instance;

  Future<void> _addVerbForm() async {
    final polishController = TextEditingController();
    final plainController = TextEditingController();
    final masuController = TextEditingController();
    final teController = TextEditingController();
    final naiController = TextEditingController();
    final mashitaController = TextEditingController();
    final masenController = TextEditingController();
    final masendeshitaController = TextEditingController();
    final taiController = TextEditingController();
    var groupIndex = 0;

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dodaj czasownik'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: polishController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Znaczenie po polsku',
                  ),
                ),
                TextField(
                  controller: plainController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Forma prosta (np. たべる)',
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedTabBar(
                  labels: const ['—', 'いちだん', 'ごだん'],
                  index: groupIndex,
                  onChanged: (index) => setDialogState(() => groupIndex = index),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: masuController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～ます (opcjonalnie)',
                  ),
                ),
                TextField(
                  controller: teController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～て (opcjonalnie)',
                  ),
                ),
                TextField(
                  controller: naiController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～ない (opcjonalnie)',
                  ),
                ),
                TextField(
                  controller: mashitaController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～ました (opcjonalnie)',
                  ),
                ),
                TextField(
                  controller: masenController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～ません (opcjonalnie)',
                  ),
                ),
                TextField(
                  controller: masendeshitaController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～ませんでした (opcjonalnie)',
                  ),
                ),
                TextField(
                  controller: taiController,
                  decoration: const InputDecoration(
                    labelText: 'Forma ～たい (opcjonalnie)',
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
              onPressed: polishController.text.trim().isEmpty ||
                      plainController.text.trim().isEmpty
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
        polish: polishController.text.trim(),
        plain: plainController.text.trim(),
        group: groupIndex == 0 ? null : groupIndex == 1 ? VerbGroup.ichidan : VerbGroup.godan,
        masu: masuController.text.trim(),
        te: teController.text.trim(),
        nai: naiController.text.trim(),
        mashita: mashitaController.text.trim(),
        masen: masenController.text.trim(),
        masendeshita: masendeshitaController.text.trim(),
        tai: taiController.text.trim(),
      );
      if (!inserted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Taki czasownik już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      polishController.dispose();
      plainController.dispose();
      masuController.dispose();
      teController.dispose();
      naiController.dispose();
      mashitaController.dispose();
      masenController.dispose();
      masendeshitaController.dispose();
      taiController.dispose();
    });
  }

  Future<void> _importVerbForms() async {
    final controller = TextEditingController();
    String? error;

    final imported = await showDialog<List<VerbFormInput>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            try {
              Navigator.of(dialogContext).pop(
                parseVerbFormsFile(controller.text),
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
                allowedExtensions: ['txt', 'csv', 'tsv'],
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
            title: const Text('Import czasowników'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Jeden czasownik w linii (10 pól): '
                    '1 grupa, 2 znaczenie po polsku, 3 forma prosta, '
                    '4 ～ます, 5 ～て, 6 ～ない, 7 ～ました, '
                    '8 ～ません, 9 ～ませんでした, 10 ～たい. '
                    'Separator: 、 lub przecinek.',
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
                      hintText: 'いちだん、jeść、たべる、たべます、たべて、'
                          'たべない、たべました、たべません、'
                          'たべませんでした、たべたい',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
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
                ? 'Zaimportowano $added czasowników, pominięto $skipped duplikatów.'
                : 'Zaimportowano $added czasowników.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _library,
      builder: (context, _) {
        final items = _library.items;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Czasowniki: ${items.length}',
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _importVerbForms,
                    icon: const Icon(Icons.file_upload_rounded),
                    color: AppColors.accent,
                    tooltip: 'Importuj z pliku',
                  ),
                  FilledButton.icon(
                    onPressed: _addVerbForm,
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
                    label: const Text('Dodaj czasownik'),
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
                          'Brak czasowników. Dodaj znaczenie po polsku '
                          'i formę prostą, np. たべる.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final entry = items[index];
                        final forms = <String>[
                          if (entry.hasForm(VerbForm.masu))
                            'ます: ${entry.masu}',
                          if (entry.hasForm(VerbForm.te)) 'て: ${entry.te}',
                          if (entry.hasForm(VerbForm.nai))
                            'ない: ${entry.nai}',
                          if (entry.hasForm(VerbForm.mashita))
                            'ました: ${entry.mashita}',
                          if (entry.hasForm(VerbForm.masen))
                            'ません: ${entry.masen}',
                          if (entry.hasForm(VerbForm.masendeshita))
                            'ませんでした: ${entry.masendeshita}',
                          if (entry.hasForm(VerbForm.tai))
                            'たい: ${entry.tai}',
                        ];
                        return Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      [
                                        if (entry.group != null)
                                          entry.group!.label,
                                        '${entry.plain} · ${entry.polish}',
                                      ].join(' · '),
                                      style: const TextStyle(
                                        color: AppColors.accent,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      forms.isEmpty
                                          ? 'Brak dodatkowych form'
                                          : forms.join('  ·  '),
                                      style: TextStyle(
                                        color: AppColors.text.withValues(
                                          alpha: 0.75,
                                        ),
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
          ],
        );
      },
    );
  }
}
