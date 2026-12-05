import 'package:flutter/material.dart';

import '../../data/lesson_catalog.dart';
import '../../data/app_settings.dart';
import '../../data/number_lessons.dart';
import '../../models/lesson.dart';
import '../../utils/kana_romaji.dart';
import '../general/lesson_layout.dart';

class NumberLessonScreen extends StatelessWidget {
  const NumberLessonScreen({
    super.key,
    required this.topic,
    required this.numberLesson,
  });

  final LessonInfo topic;
  final NumberLesson numberLesson;

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<Color> _palette = [
    Color(0xFF00897B),
    Color(0xFF5C6BC0),
    Color(0xFFEF6C00),
    Color(0xFF8E24AA),
    Color(0xFF2E7D32),
    Color(0xFF00838F),
    Color(0xFFC62828),
  ];

  static const Map<String, String> _polishNumbers = <String, String>{
    'rei': 'zero', 'zero': 'zero', 'ichi': 'jeden', 'ni': 'dwa',
    'san': 'trzy', 'yon': 'cztery', 'shi': 'cztery', 'go': 'pięć',
    'roku': 'sześć', 'nana': 'siedem', 'shichi': 'siedem',
    'hachi': 'osiem', 'kyuu': 'dziewięć', 'juu': 'dziesięć',
    'juuichi': 'jedenaście', 'juuni': 'dwanaście',
    'hitotsu': 'jeden', 'futatsu': 'dwa', 'mittsu': 'trzy',
    'yottsu': 'cztery', 'itsutsu': 'pięć', 'muttsu': 'sześć',
    'nanatsu': 'siedem', 'yattsu': 'osiem', 'kokonotsu': 'dziewięć',
    'tou': 'dziesięć', 'hitori': 'jedna osoba', 'futari': 'dwie osoby',
    'tsuitachi': 'pierwszy dzień', 'futsuka': 'drugi dzień',
    'mikka': 'trzeci dzień', 'yokka': 'czwarty dzień',
    'itsuka': 'piąty dzień', 'muika': 'szósty dzień',
    'nanoka': 'siódmy dzień', 'youka': 'ósmy dzień',
    'kokonoka': 'dziewiąty dzień', 'tooka': 'dziesiąty dzień',
    'hatachi': 'dwadzieścia lat',
  };

  static const Map<String, List<String>> _categories =
      <String, List<String>>{
    'Wiek': <String>['rok', 'lata', 'lat'],
    'Ilość lat': <String>['rok', 'lata', 'lat'],
    'Ilość dni': <String>['dzień', 'dni', 'dni'],
    'Ilość tygodni': <String>['tydzień', 'tygodnie', 'tygodni'],
    'Ilość miesięcy': <String>['miesiąc', 'miesiące', 'miesięcy'],
    'Który miesiąc': <String>['miesiąc', 'miesiące', 'miesięcy'],
    'Godziny': <String>['godzina', 'godziny', 'godzin'],
    'Ilość godzin': <String>['godzina', 'godziny', 'godzin'],
    'Minuty': <String>['minuta', 'minuty', 'minut'],
    'Klasyfikatory – maszyny': <String>['maszyna', 'maszyny', 'maszyn'],
    'Klasyfikatory – płaskie': <String>['arkusz', 'arkusze', 'arkuszy'],
    'Klasyfikatory – długie': <String>[
      'długa rzecz',
      'długie rzeczy',
      'długich rzeczy',
    ],
    'Klasyfikatory – ludzie': <String>['osoba', 'osoby', 'osób'],
    'Klasyfikatory – okrągłe': <String>[
      'okrągła rzecz',
      'okrągłe rzeczy',
      'okrągłych rzeczy',
    ],
    'Klasyfikatory – kanciaste': <String>['pudełko', 'pudełka', 'pudełek'],
    'Klasyfikatory – napoje': <String>['kawa', 'kawy', 'kaw'],
  };

  static const Map<int, String> _ordinalDays = <int, String>{
    1: 'pierwszy dzień',
    2: 'drugi dzień',
    3: 'trzeci dzień',
    4: 'czwarty dzień',
    5: 'piąty dzień',
    6: 'szósty dzień',
    7: 'siódmy dzień',
    8: 'ósmy dzień',
    9: 'dziewiąty dzień',
    10: 'dziesiąty dzień',
    14: 'czternasty dzień',
    20: 'dwudziesty dzień',
    24: 'dwudziesty czwarty dzień',
  };

  static const Map<int, String> _monthNames = <int, String>{
    1: 'styczeń',
    2: 'luty',
    3: 'marzec',
    4: 'kwiecień',
    5: 'maj',
    6: 'czerwiec',
    7: 'lipiec',
    8: 'sierpień',
    9: 'wrzesień',
    10: 'październik',
    11: 'listopad',
    12: 'grudzień',
  };

  static String _polishForm(int number, List<String> forms) {
    if (number == 1) {
      return forms.first;
    }
    final lastTwo = number % 100;
    if (lastTwo >= 11 && lastTwo <= 14) {
      return forms.last;
    }
    final last = number % 10;
    if (last == 1) {
      return forms.last;
    }
    if (last >= 2 && last <= 4) {
      return forms[1];
    }
    return forms.last;
  }

  static bool _isRomajiNote(NumberRow row) {
    final note = row.note?.trim().toLowerCase();
    if (note == null || note.isEmpty) {
      return true;
    }
    final romaji = toRomaji(row.romaji).toLowerCase();
    String normalize(String value) =>
        value.replaceAll(RegExp(r'[\s/\-]+'), '');
    return normalize(note) == normalize(romaji);
  }

  static String _promptFor(NumberRow row, String label) {
    final romaji = toRomaji(row.romaji);
    final note = row.note?.trim();
    if (note != null && note.isNotEmpty && !_isRomajiNote(row)) {
      return note;
    }

    final match = RegExp(r'\d+').firstMatch(row.japanese);
    final number = match == null ? null : int.tryParse(match.group(0)!);
    if (number == null) {
      return _polishNumbers[romaji.toLowerCase()] ??
          'Podaj po japońsku: $romaji';
    }

    if (label == 'Który dzień w miesiącu') {
      return _ordinalDays[number] ?? '$number dzień';
    }
    if (label == 'Który miesiąc') {
      return _monthNames[number] ?? '$number miesiąc';
    }
    final forms = _categories[label];
    if (forms == null) {
      return _polishNumbers[romaji.toLowerCase()] ?? '$number';
    }
    return '$number ${_polishForm(number, forms)}';
  }

  static String _fullWidth(String value) => value.replaceAllMapped(
        RegExp(r'\d'),
        (match) => String.fromCharCode(
          match.group(0)!.codeUnitAt(0) + 0xFEE0,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final questions = <LessonQuestion>[
      for (final section in numberLesson.sections)
        for (final row in section.rows)
            LessonQuestion(
              prompt: _promptFor(row, numberLesson.label),
              answer: row.romaji,
            ),
    ];
    final lesson = Lesson(
      title: topic.title,
      description: '',
      sections: const [],
      examples: const [],
      questions: questions,
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: topic.id,
      manualQuestionsOnly: true,
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              numberLesson.label,
              style: const TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            for (var index = 0;
                index < numberLesson.sections.length;
                index++) ...[
              _sectionCard(
                context,
                numberLesson.sections[index],
                numberLesson.label == 'Który dzień w miesiącu'
                    ? _palette[1]
                    : _palette[index % _palette.length],
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  void _openLink(BuildContext context, NumberLink link) {
    final lesson = numberLessonFor(link.targetLabel);
    final id = numberTopicId(link.targetLabel);
    if (lesson == null || id == null) {
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NumberLessonScreen(
          topic: LessonInfo(
            id: id,
            title: link.label,
            icon: Icons.numbers_rounded,
          ),
          numberLesson: lesson,
        ),
      ),
    );
  }

  Widget _sectionCard(BuildContext context, NumberSection section, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 34,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        section.title,
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (section.subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          section.subtitle!,
                          style: TextStyle(
                            color: _text.withValues(alpha: 0.65),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, color: color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
            child: Column(
              children: [
                 for (var index = 0; index < section.rows.length; index++)
                   _row(
                     section.rows[index],
                     color,
                     index.isEven,
                     _isExceptionRow(section.rows[index]),
                   ),
                if (section.links.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final link in section.links)
                        ActionChip(
                          label: Text(link.label),
                          onPressed: () => _openLink(context, link),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _isExceptionRow(NumberRow row) {
    if (numberLesson.label != 'Który dzień w miesiącu') {
      return false;
    }
    final day = int.tryParse(row.japanese.replaceAll('日', ''));
    if (day == null) {
      return false;
    }
    return day <= 10 || day == 14 || day == 20 || day == 24;
  }

  Widget _row(
    NumberRow row,
    Color color,
    bool shaded,
    bool isException,
  ) {
    final romaji = toRomaji(row.romaji);
    final showNote = row.note != null && !_isRomajiNote(row);
    final rowColor = isException ? const Color(0xFF00796B) : color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: isException
            ? rowColor.withValues(alpha: 0.08)
            : shaded
            ? color.withValues(alpha: 0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isException
            ? Border.all(color: rowColor.withValues(alpha: 0.35))
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 72),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: rowColor.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: rowColor.withValues(alpha: isException ? 0.5 : 0.25),
              ),
            ),
            child: Text(
              _fullWidth(row.japanese),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: rowColor,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${row.romaji}${AppSettings.instance.showRomaji ? '　$romaji' : ''}',
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
                if (showNote) ...[
                  const SizedBox(height: 2),
                  Text(
                    isException ? '${row.note!} • wyjątek' : row.note!,
                    style: TextStyle(
                      color: isException ? const Color(0xFF00796B) : _text.withValues(alpha: 0.6),
                      fontSize: 11.5,
                      height: 1.3,
                      fontWeight: isException
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
