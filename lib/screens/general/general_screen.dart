import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/search_field.dart';
import '../../components/flip_category_tile.dart';
import '../../components/particle_text.dart';
import '../../components/responsive_grid.dart';
import '../../components/square_category_tile.dart';
import '../../data/general_topics.dart';
import '../../data/lesson_catalog.dart';
import 'adjectives_screen.dart';
import 'cos_kiedys_screen.dart';
import 'days_of_week_screen.dart';
import 'demonstratives_screen.dart';
import 'imasu_arimasu_screen.dart';
import 'months_screen.dart';
import 'suki_kirai_screen.dart';
import 'totemo_amari_screen.dart';
import 'particles_screen.dart';
import 'poniewaz_kara_screen.dart';
import 'question_words_screen.dart';
import 'topic_lesson_screen.dart';
import 'verbs_screen.dart';

class GeneralScreen extends StatefulWidget {
  const GeneralScreen({super.key});

  @override
  State<GeneralScreen> createState() => _GeneralScreenState();
}

class _GeneralScreenState extends State<GeneralScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _searchVisible = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _searchVisible = !_searchVisible;
      if (!_searchVisible) {
        _query = '';
        _searchController.clear();
      }
    });
  }

  Widget _topicScreen(GeneralTopic topic) {
    return switch (topic.label) {
      'Partykuły' => const ParticlesScreen(),
      'Przymiotniki' => const AdjectivesScreen(),
      'Czasowniki' => const VerbsScreen(),
      'Żywe\nNieżywe' => const ImasuArimasuScreen(),
      'Pytania – spis' => const QuestionWordsScreen(),
      'to, tamto, ten, ta, tamta itp' =>
        const DemonstrativesScreen(),
      'Stopniowanie' => const SukiKiraiScreen(),
      'Bardzo\nnie bardzo' => const TotemoAmariScreen(),
      'Coś, kiedyś, gdzieś itp.' => const CosKiedysScreen(),
      'Dni tygodnia' => const DaysOfWeekScreen(),
      'Ponieważ' => const PoniewazKaraScreen(),
      'Miesiące' => const MonthsScreen(),
      _ => TopicLessonScreen(
          topic: LessonInfo(
            id: topic.id,
            title: topic.label,
            icon: topic.icon,
          ),
        ),
    };
  }

  static const Color _jpColor = Color(0xFF7B1FA2);

  Widget _backLine(String japanese, [String? polish]) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          japanese,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _jpColor,
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            height: 1.3,
          ),
        ),
        if (polish != null)
          Text(
            polish,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _text.withValues(alpha: 0.75),
              fontSize: 10,
              height: 1.2,
            ),
          ),
      ],
    );
  }

  Widget _backGroup(List<Widget> lines) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < lines.length; index++) ...[
          if (index > 0) const SizedBox(height: 8),
          lines[index],
        ],
      ],
    );
  }

  Widget _tile(GeneralTopic topic) {
    final Widget? back = switch (topic.label) {
      'Partykuły' => ParticleText(
          text: 'は　の　も　に　で　と　が　へ　から　を',
          style: const TextStyle(
            color: _accent,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            height: 1.5,
          ),
        ),
      'Przymiotniki' => _backGroup([
          _backLine('~い'),
          _backLine('~な'),
        ]),
      'Czasowniki' => _backGroup([
          _backLine('いちだん'),
          _backLine('ごだん'),
        ]),
      'Stopniowanie' => _backGroup([
          _backLine('すき', 'lubić'),
          _backLine('きらい', 'nie lubić'),
        ]),
      'Żywe\nNieżywe' => _backGroup([
          _backLine('います', 'żywe'),
          _backLine('あります', 'nieżywe'),
        ]),
      'Bardzo\nnie bardzo' => _backGroup([
          _backLine('とても', 'bardzo'),
          _backLine('あまり', 'nie bardzo'),
        ]),
      'Ponieważ' => _backLine('から', 'ponieważ'),
      'to, tamto, ten, ta, tamta itp' => _backGroup([
          _backLine('これ　それ　あれ'),
          _backLine('この　その　あの'),
        ]),
      _ => null,
    };

    if (back != null) {
      return FlipCategoryTile(
        label: topic.label,
        icon: topic.icon,
        back: back,
        maxLines: 3,
        onPressed: () => _openTopic(topic),
      );
    }

    return SquareCategoryTile(
      label: topic.label,
      icon: topic.icon,
      maxLines: 3,
      onPressed: () => _openTopic(topic),
    );
  }

  void _openTopic(GeneralTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => _topicScreen(topic)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lowerQuery = _query.toLowerCase();
    final topics = generalTopics
        .where((topic) => topic.label.toLowerCase().contains(lowerQuery))
        .toList();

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
                        'Ogólne',
                        style: TextStyle(
                          color: _accent,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _toggleSearch,
                      icon: Icon(
                        _searchVisible
                            ? Icons.close_rounded
                            : Icons.search_rounded,
                      ),
                      color: _accent,
                      tooltip: _searchVisible
                          ? 'Ukryj wyszukiwanie'
                          : 'Szukaj',
                    ),
                  ],
                ),
              ),
              if (_searchVisible)
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 4),
                  child: SearchField(
                    controller: _searchController,
                    hintText: 'Szukaj tematu...',
                    onChanged: (value) => setState(() => _query = value),
                    onClear: () => setState(() => _query = ''),
                  ),
                ),
              Expanded(
                child: topics.isEmpty
                    ? const Center(
                        child: Text(
                          'Brak pasujących tematów',
                          style: TextStyle(
                            color: Color(0xFF5C4632),
                            fontSize: 15,
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 12,
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) => GridView.count(
                            crossAxisCount: categoryGridColumns(
                              constraints.maxWidth,
                            ),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 1,
                            children: [
                              for (final topic in topics) _tile(topic),
                            ],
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
}
