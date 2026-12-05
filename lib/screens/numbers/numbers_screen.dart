import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/flip_category_tile.dart';
import '../../components/search_field.dart';
import '../../components/responsive_grid.dart';
import '../../components/square_category_tile.dart';
import '../../data/lesson_catalog.dart';
import '../../data/number_lessons.dart';
import '../../data/number_topics.dart';
import '../general/topic_lesson_screen.dart';
import 'number_lesson_screen.dart';

class NumbersScreen extends StatefulWidget {
  const NumbersScreen({super.key});

  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _jpColor = Color(0xFF7B1FA2);

  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openTopic(int index, NumberTopic topic) {
    final numberLesson = numberLessonFor(topic.label);
    final id = numberTopicId(topic.label) ?? 'num_$index';
    final info = LessonInfo(id: id, title: topic.label, icon: topic.icon);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => numberLesson == null
            ? TopicLessonScreen(topic: info)
            : NumberLessonScreen(topic: info, numberLesson: numberLesson),
      ),
    );
  }

  Widget _tile(int index, NumberTopic topic) {
    final backLabel = switch (topic.id) {
      'timesCount' => '~かい',
      'age' => '~さい',
      'hours' => '~じ',
      'minutes' => '~ふん　~ぷん',
      'hourCount' => '~じかん',
      'monthDay' => '~にち',
      'weekCount' => '~しゅうかん',
      'monthName' => '~がつ',
      'monthCount' => '~げつ',
      'yearCount' => '~ねん',
      'ordinal' => 'klasyfikator + め',
      'classMachines' => '~だい',
      'classFlat' => '~まい',
      'classLong' => '~ほん　~ぼん　~ぽん',
      'classPeople' => '~にん',
      'classRound' => '~つ',
      'classSquare' => '~こ',
      'classDrinks' => 'はい　ぱい　ばい',
      _ => null,
    };

    if (backLabel != null) {
      return FlipCategoryTile(
        label: topic.label,
        icon: topic.icon,
        maxLines: 3,
        back: Text(
          backLabel,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _jpColor,
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            height: 1.4,
          ),
        ),
        onPressed: () => _openTopic(index, topic),
      );
    }

    return SquareCategoryTile(
      label: topic.label,
      icon: topic.icon,
      maxLines: 3,
      onPressed: () => _openTopic(index, topic),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lowerQuery = _query.toLowerCase();
    final topics = <({int index, NumberTopic topic})>[
      for (var index = 0; index < numberTopics.length; index++)
        (index: index, topic: numberTopics[index]),
    ]
        .where(
          (entry) => entry.topic.label.toLowerCase().contains(lowerQuery),
        )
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
                        'Liczbowe',
                        style: TextStyle(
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
                        child: ResponsiveCategoryGrid(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1,
                          children: [
                            for (final entry in topics)
                              _tile(entry.index, entry.topic),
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
