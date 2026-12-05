import '../models/lesson.dart';

const Lesson verbsLesson = Lesson(
  title: 'Czasowniki',
  description:
      'Japońskie czasowniki dzielą się na trzy grupy. Grupa 1 (godan) to '
      'czasowniki, których forma słownikowa kończy się na -u, -ku, -gu, -su, '
      '-tsu, -nu, -bu, -mu lub -ru (np. 書く kaku – pisać). Grupa 2 (ichidan) '
      'kończy się na -iru lub -eru (np. 食べる taberu – jeść), a grupa 3 to '
      'dwa czasowniki nieregularne: する suru (robić) i 来る kuru (przyjść).\n\n'
      'Forma grzecznościowa (ます, -masu) powstaje przez dodanie końcówki '
      'do tempa czasownika: 食べます tabemasu, 書きます kakimasu. Forma '
      'słownikowa jest używana w mowie potocznej i w słownikach.',
  questions: [
    LessonQuestion(
      prompt: 'Ile grup czasowników wyróżniamy w języku japońskim?',
      answer: '3',
      alternatives: ['trzy'],
    ),
    LessonQuestion(
      prompt: 'Jak brzmi grzecznościowa końcówka czasownika w czasie '
          'teraźniejszym?',
      answer: 'masu',
      alternatives: ['ます', '-masu'],
    ),
    LessonQuestion(
      prompt: 'Jak nazywa się podstawowa, niegrzecznościowa forma czasownika?',
      answer: 'forma slownikowa',
      alternatives: ['slownikowa', 'dictionary form'],
    ),
  ],
);
