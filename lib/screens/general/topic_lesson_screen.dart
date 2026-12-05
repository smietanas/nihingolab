import 'package:flutter/material.dart';

import '../../data/lesson_catalog.dart';
import '../../models/lesson.dart';
import 'lesson_layout.dart';

class TopicLessonScreen extends StatelessWidget {
  const TopicLessonScreen({super.key, required this.topic});

  final LessonInfo topic;

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: topic.title,
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: topic.id,
      lessonContent: const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Opis lekcji pojawi się wkrótce. Możesz już dodawać zdania '
            'w panelu administratora — pojawią się w Przykładach '
            'i Powtórce.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF5C4632),
              fontSize: 15,
              height: 1.55,
            ),
          ),
        ),
      ),
    );
  }
}
