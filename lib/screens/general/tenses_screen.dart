import 'package:flutter/material.dart';

import '../../data/tenses_lesson.dart';
import 'lesson_layout.dart';

class TensesScreen extends StatelessWidget {
  const TensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LessonLayout(lesson: tensesLesson, lessonId: 'tenses');
  }
}
