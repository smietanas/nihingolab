import '../models/lesson.dart';

const Lesson tensesLesson = Lesson(
  title: 'Czasy',
  description:
      'Japoński nie ma odrębnego czasu przyszłego – używa się czasu '
      'teraźniejszego lub konstrukcji zamiaru. Czas przeszły formy '
      'grzecznościowej tworzymy przez zamianę -masu na -mashita: 食べます → '
      '食べました (tabemashita – jadłem). Przeczenie w czasie przeszłym to '
      '-masen deshita.\n\n'
      'Czynność trwającą w tej chwili opisuje konstrukcja -te imasu: '
      '食べています (tabete imasu – jem teraz). Forma -te powstaje różnie '
      'w zależności od grupy czasownika.',
  questions: [
    LessonQuestion(
      prompt: 'Jaka końcówka tworzy czas przeszły formy grzecznościowej?',
      answer: 'mashita',
      alternatives: ['ました', '-mashita'],
    ),
    LessonQuestion(
      prompt: 'Jak brzmi „jadłem” od czasownika „tabemasu”?',
      answer: 'tabemashita',
      alternatives: ['たべました'],
    ),
    LessonQuestion(
      prompt: 'Która konstrukcja opisuje czynność trwającą w tej chwili?',
      answer: 'te imasu',
      alternatives: ['teimasu', 'te iru', 'ています'],
    ),
  ],
);
