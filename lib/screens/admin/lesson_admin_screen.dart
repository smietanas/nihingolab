import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../data/app_settings.dart';
import '../../data/examples_library.dart';
import '../../data/lesson_catalog.dart';
import '../../models/lesson.dart';

class LessonAdminScreen extends StatefulWidget {
  const LessonAdminScreen({super.key, required this.lesson});

  final LessonInfo lesson;

  @override
  State<LessonAdminScreen> createState() => _LessonAdminScreenState();
}

class _LessonAdminScreenState extends State<LessonAdminScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);

  final ExamplesLibrary _examples = ExamplesLibrary.instance;

  Future<void> _addExample() async {
    final japaneseController = TextEditingController();
    final romajiController = TextEditingController();
    final translationController = TextEditingController();

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dodaj zdanie'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: japaneseController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Zdanie po japońsku',
                  ),
                ),
                TextField(
                  controller: romajiController,
                  decoration: const InputDecoration(labelText: 'Romaji'),
                ),
                TextField(
                  controller: translationController,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Tłumaczenie',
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
              onPressed: japaneseController.text.trim().isEmpty ||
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
      final inserted = _examples.add(
        widget.lesson.id,
        LessonExample(
          japanese: japaneseController.text.trim(),
          romaji: romajiController.text.trim(),
          translation: translationController.text.trim(),

        ),
      );
      if (!inserted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Takie zdanie już istnieje.')),
        );
      }
    }

    Future<void>.delayed(const Duration(milliseconds: 300), () {
      japaneseController.dispose();
      romajiController.dispose();
      translationController.dispose();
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
                    Expanded(
                      child: Text(
                        widget.lesson.title,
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
              Expanded(
                child: AnimatedBuilder(
                  animation: _examples,
                  builder: (context, _) => _buildExamples(),
                ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExamples() {
    final examples = _examples.forLesson(widget.lesson.id);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Zdania: ${examples.length}${widget.lesson.id == 'yori' ? ' (より i ほうが)' : ''}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: _addExample,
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
                label: const Text('Dodaj zdania'),
              ),
            ],
          ),
        ),
        Expanded(
          child: examples.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Brak zdań. Dodaj pierwsze zdanie do tej lekcji.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _text,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                  itemCount: examples.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final example = examples[index];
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
                                  example.japanese,
                                  style: const TextStyle(
                                    color: _accent,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (example.romaji.isNotEmpty &&
                                    AppSettings.instance.showRomaji) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    example.romaji,
                                    style: TextStyle(
                                      color: _text.withValues(alpha: 0.7),
                                      fontSize: 12.5,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 4),
                                Text(
                                  example.translation,
                                  style: const TextStyle(
                                    color: _text,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _examples.remove(
                              widget.lesson.id,
                              example,
                            ),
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
