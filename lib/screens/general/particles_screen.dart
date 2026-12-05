import 'package:flutter/material.dart';

import '../../data/particles_lesson.dart';
import 'lesson_layout.dart';

class ParticlesScreen extends StatelessWidget {
  const ParticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LessonLayout(lesson: particlesLesson, lessonId: 'particles');
  }
}
