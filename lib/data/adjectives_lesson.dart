import '../models/lesson.dart';

const Lesson adjectivesLesson = Lesson(
  title: 'Przymiotniki',
  description:
      'Istnieją dwa typy przymiotników. Przymiotniki い (np. '
      '高い takai – wysoki) odmieniają się samodzielnie i kończą się na -i. '
      'Przymiotniki な (np. 静かな shizukana – cichy) zachowują się podobnie '
      'do rzeczowników i wymagają partykuły な przed rzeczownikiem.\n\n'
      'Przeczenie przymiotnika い tworzymy, zamieniając końcowe -i na '
      '-kunai: 高い → 高くない (takakunai). Przeczenie przymiotnika な '
      'tworzymy przez じゃない: 静かじゃない (shizuka ja nai).',
  questions: [
    LessonQuestion(
      prompt: 'Który typ przymiotnika kończy się na -i?',
      answer: 'i',
      alternatives: ['い'],
    ),
    LessonQuestion(
      prompt: 'Który typ przymiotnika wymaga な przed rzeczownikiem?',
      answer: 'na',
      alternatives: ['な'],
    ),
    LessonQuestion(
      prompt: 'Jak brzmi przeczenie przymiotnika い „takai”?',
      answer: 'takakunai',
      alternatives: ['たかくない'],
    ),
  ],
);
