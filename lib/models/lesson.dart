import 'package:flutter/widgets.dart';

import '../utils/answer_matcher.dart';

class Lesson {
  const Lesson({
    required this.title,
    required this.description,
    required this.questions,
    this.sections = const [],
    this.examples = const [],
  });

  final String title;
  final String description;
  final List<LessonQuestion> questions;
  final List<LessonSection> sections;
  final List<LessonExample> examples;
}

class LessonExample {
  const LessonExample({
    required this.japanese,
    required this.romaji,
    required this.translation,
  });

  final String japanese;
  final String romaji;
  final String translation;
}

class ConnectionRow {
  const ConnectionRow(this.japanese, this.romaji, this.meaning);

  final String japanese;
  final String romaji;
  final String meaning;
}

class ConnectionGroup {
  const ConnectionGroup({
    required this.title,
    required this.rows,
  });

  final String title;
  final List<ConnectionRow> rows;
}

class ParticleExample {
  const ParticleExample({required this.japanese, required this.translation});

  final String japanese;
  final String translation;
}

abstract class ParticleDetail {
  const ParticleDetail();
}

class ParticleTextDetail extends ParticleDetail {
  const ParticleTextDetail(this.text);

  final String text;
}

class ParticleSubtitleDetail extends ParticleDetail {
  const ParticleSubtitleDetail(this.text);

  final String text;
}

class ParticleExamplesDetail extends ParticleDetail {
  const ParticleExamplesDetail(this.examples);

  final List<ParticleExample> examples;
}

class LessonSection {
  const LessonSection({
    required this.icon,
    required this.title,
    required this.shortDescription,
    required this.longDescription,
    this.connectionsTitle,
    this.connectionGroups = const [],
    this.particleDetails = const [],
  });

  final IconData icon;
  final String title;
  final String shortDescription;
  final String longDescription;
  final String? connectionsTitle;
  final List<ConnectionGroup> connectionGroups;
  final List<ParticleDetail> particleDetails;
}

class LessonQuestion {
  const LessonQuestion({
    required this.prompt,
    required this.answer,
    this.alternatives = const [],
    this.hint,
  });

  final String prompt;
  final String answer;
  final List<String> alternatives;
  final String? hint;

  bool accepts(String input) {
    if (AnswerMatcher.normalize(input).isEmpty) {
      return false;
    }

    return [answer, ...alternatives].any(
      (candidate) => AnswerMatcher.matches(input, candidate),
    );
  }
}
