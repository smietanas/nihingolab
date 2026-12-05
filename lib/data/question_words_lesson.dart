class QuestionWordRow {
  const QuestionWordRow({
    required this.japanese,
    required this.romaji,
    this.note,
  });

  final String japanese;
  final String romaji;
  final String? note;
}

class QuestionWordSection {
  const QuestionWordSection({
    required this.title,
    this.description,
    required this.rows,
  });

  final String title;
  final String? description;
  final List<QuestionWordRow> rows;
}

const List<QuestionWordSection> questionWordSections = [
  QuestionWordSection(
    title: '何 (なん・なに)',
    description:
        'なん przed: なにぬねの, たちつてと, だぢづでど oraz przed '
        'klasyfikatorami.\nなに w pozostałych przypadkach.\n'
        '何で czytane なんで – dlaczego / czym.',
    rows: [
      QuestionWordRow(
        japanese: 'なんの ほんですか？',
        romaji: 'Nan no hon desu ka?',
        note: 'Jaka to jest książka?',
      ),
      QuestionWordRow(
        japanese: 'なんですか？',
        romaji: 'Nan desu ka?',
        note: 'Co to jest?',
      ),
      QuestionWordRow(
        japanese: 'なんで いきますか？',
        romaji: 'Nande ikimasu ka?',
        note: 'Dlaczego jedziesz?',
      ),
      QuestionWordRow(
        japanese: 'なんさい？',
        romaji: 'Nansai?',
        note: 'Ile ktoś ma lat?',
      ),
      QuestionWordRow(
        japanese: 'なんじ？',
        romaji: 'Nanji?',
        note: 'Która godzina?',
      ),
      QuestionWordRow(
        japanese: 'なんぷん？',
        romaji: 'Nanpun?',
        note: 'Ile minut?',
      ),
    ],
  ),
  QuestionWordSection(
    title: 'Kto',
    rows: [
      QuestionWordRow(japanese: 'だれ', romaji: 'dare', note: 'kto'),
      QuestionWordRow(
        japanese: 'どなた',
        romaji: 'donata',
        note: 'kto (grzeczniej)',
      ),
      QuestionWordRow(japanese: 'だれと', romaji: 'dare to', note: 'z kim'),
    ],
  ),
  QuestionWordSection(
    title: 'Co / Czy / Jaki',
    rows: [
      QuestionWordRow(japanese: 'なに / なん', romaji: 'nani / nan', note: 'co'),
    ],
  ),
  QuestionWordSection(
    title: 'Gdzie',
    rows: [
      QuestionWordRow(japanese: 'どこ', romaji: 'doko', note: 'gdzie'),
      QuestionWordRow(
        japanese: 'どちら',
        romaji: 'dochira',
        note: 'gdzie / która strona (formalnie)',
      ),
      QuestionWordRow(
        japanese: 'どこへ / どこに',
        romaji: 'doko e / doko ni',
        note: 'dokąd',
      ),
      QuestionWordRow(japanese: 'どこから', romaji: 'doko kara', note: 'skąd'),
    ],
  ),
  QuestionWordSection(
    title: 'Kiedy / Czas',
    rows: [
      QuestionWordRow(japanese: 'いつ', romaji: 'itsu', note: 'kiedy'),
      QuestionWordRow(
        japanese: 'なんじ',
        romaji: 'nanji',
        note: 'która godzina',
      ),
      QuestionWordRow(
        japanese: 'なんがつ',
        romaji: 'nangatsu',
        note: 'który miesiąc',
      ),
      QuestionWordRow(
        japanese: 'なんにち',
        romaji: 'nannichi',
        note: 'który dzień',
      ),
      QuestionWordRow(
        japanese: 'なんねん',
        romaji: 'nannen',
        note: 'który rok',
      ),
    ],
  ),
  QuestionWordSection(
    title: 'Jak',
    rows: [
      QuestionWordRow(
        japanese: 'どう',
        romaji: 'dou',
        note: 'jak / w jaki sposób',
      ),
    ],
  ),
  QuestionWordSection(
    title: 'Jaki / Jakiego rodzaju',
    rows: [
      QuestionWordRow(
        japanese: 'どんな',
        romaji: 'donna',
        note: 'jaki / jakiego rodzaju',
      ),
    ],
  ),
  QuestionWordSection(
    title: 'Ile',
    rows: [
      QuestionWordRow(
        japanese: 'いくつ',
        romaji: 'ikutsu',
        note: 'ile (rzeczy, wiek)',
      ),
      QuestionWordRow(
        japanese: 'なんにん',
        romaji: 'nannin',
        note: 'ile osób',
      ),
      QuestionWordRow(
        japanese: 'なんぷん',
        romaji: 'nanpun',
        note: 'ile minut',
      ),
    ],
  ),
  QuestionWordSection(
    title: 'Dlaczego / Po co',
    rows: [
      QuestionWordRow(
        japanese: 'なぜ / どうして',
        romaji: 'naze / doushite',
        note: 'dlaczego',
      ),
      QuestionWordRow(
        japanese: 'なにのために',
        romaji: 'nani no tame ni',
        note: 'po co / w jakim celu',
      ),
    ],
  ),
  QuestionWordSection(
    title: 'Ile kosztuje / Ile czasu',
    rows: [
      QuestionWordRow(
        japanese: 'いくら',
        romaji: 'ikura',
        note: 'ile kosztuje',
      ),
      QuestionWordRow(
        japanese: 'どのぐらい かかりましたか',
        romaji: 'dono gurai kakarimashita ka',
        note: 'ile ci to zajęło',
      ),
    ],
  ),
];
