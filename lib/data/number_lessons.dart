class NumberRow {
  const NumberRow({required this.japanese, required this.romaji, this.note});

  final String japanese;
  final String romaji;
  final String? note;
}

class NumberLink {
  const NumberLink({required this.label, required this.targetLabel});

  final String label;
  final String targetLabel;
}

class NumberSection {
  const NumberSection({
    required this.title,
    this.subtitle,
    required this.rows,
    this.links = const <NumberLink>[],
  });

  final String title;
  final String? subtitle;
  final List<NumberRow> rows;
  final List<NumberLink> links;
}

class NumberLesson {
  const NumberLesson({required this.label, required this.sections});

  final String label;
  final List<NumberSection> sections;
}

const List<NumberLesson> numberLessons = [
  NumberLesson(
    label: 'Liczby',
    sections: [
      NumberSection(
        title: 'Podstawowe liczby',
        rows: [
          NumberRow(japanese: '0', romaji: 'れい / ぜろ', note: 'rei / zero'),
          NumberRow(japanese: '1', romaji: 'いち', note: 'ichi'),
          NumberRow(japanese: '2', romaji: 'に', note: 'ni'),
          NumberRow(japanese: '3', romaji: 'さん', note: 'san'),
          NumberRow(japanese: '4', romaji: 'よん / し', note: 'yon / shi'),
          NumberRow(japanese: '5', romaji: 'ご', note: 'go'),
          NumberRow(japanese: '6', romaji: 'ろく', note: 'roku'),
          NumberRow(japanese: '7', romaji: 'なな / しち', note: 'nana / shichi'),
          NumberRow(japanese: '8', romaji: 'はち', note: 'hachi'),
          NumberRow(japanese: '9', romaji: 'きゅう', note: 'kyuu'),
          NumberRow(japanese: '10', romaji: 'じゅう', note: 'juu'),
        ],
      ),
      NumberSection(
        title: 'Przykłady',
        subtitle: 'Łączenie liczebników',
        rows: [
          NumberRow(japanese: '11', romaji: 'じゅう-いち', note: 'juu-ichi'),
          NumberRow(japanese: '20', romaji: 'に-じゅう', note: 'ni-juu'),
          NumberRow(japanese: '22', romaji: 'に-じゅう-に', note: 'ni-juu-ni'),
          NumberRow(japanese: '100', romaji: 'ひゃく', note: 'hyaku'),
          NumberRow(japanese: '200', romaji: 'にひゃく', note: 'nihyaku'),
          NumberRow(japanese: '300', romaji: 'さんびゃく', note: 'sanbyaku'),
          NumberRow(japanese: '400', romaji: 'よんひゃく', note: 'yonhyaku'),
          NumberRow(japanese: '600', romaji: 'ろっぴゃく', note: 'roppyaku'),
          NumberRow(japanese: '800', romaji: 'はっぴゃく', note: 'happyaku'),
          NumberRow(japanese: '510', romaji: 'ごひゃく-じゅう', note: 'gohyaku-juu'),
          NumberRow(
            japanese: '999',
            romaji: 'きゅう-ひゃく きゅう-じゅう きゅう',
            note: 'kyuu-hyaku kyuu-juu kyuu',
          ),
          NumberRow(japanese: '1000', romaji: 'せん', note: 'sen'),
          NumberRow(japanese: '2000', romaji: 'に-せん', note: 'ni-sen'),
          NumberRow(japanese: '3000', romaji: 'さんぜん', note: 'sanzen'),
          NumberRow(japanese: '6000', romaji: 'ろく-せん', note: 'roku-sen'),
          NumberRow(japanese: '8000', romaji: 'はっせん', note: 'hassen'),
          NumberRow(japanese: '9000', romaji: 'きゅう-せん', note: 'kyuu-sen'),
          NumberRow(japanese: '10000', romaji: 'いちまん', note: 'ichiman'),
          NumberRow(japanese: '4400', romaji: 'よんせんよんひゃく'),
          NumberRow(japanese: '5037', romaji: 'ごせんさんじゅうなな'),
          NumberRow(japanese: '50000', romaji: 'ごまん'),
          NumberRow(japanese: '80000', romaji: 'はちまん'),
          NumberRow(japanese: '100000', romaji: 'じゅうまん'),
          NumberRow(japanese: '1000000', romaji: 'やくまん'),
          NumberRow(japanese: '11000', romaji: 'いちまんせん'),
          NumberRow(
            japanese: '23450',
            romaji: 'にまんさんぜんよんひゃくごじゅう',
          ),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Wiek',
    sections: [
      NumberSection(
        title: 'Wiek – 歳 (さい / sai)',
        rows: [
          NumberRow(japanese: '1歳', romaji: 'いっさい', note: 'issai'),
          NumberRow(japanese: '2歳', romaji: 'にさい', note: 'nisai'),
          NumberRow(japanese: '3歳', romaji: 'さんさい', note: 'sansai'),
          NumberRow(japanese: '4歳', romaji: 'よんさい', note: 'yonsai'),
          NumberRow(japanese: '5歳', romaji: 'ごさい', note: 'gosai'),
          NumberRow(japanese: '6歳', romaji: 'ろくさい', note: 'rokusai'),
          NumberRow(japanese: '7歳', romaji: 'ななさい', note: 'nanasai'),
          NumberRow(japanese: '8歳', romaji: 'はっさい', note: 'hassai'),
          NumberRow(japanese: '9歳', romaji: 'きゅうさい', note: 'kyuusai'),
          NumberRow(japanese: '10歳', romaji: 'じゅっさい', note: 'jussai'),
        ],
      ),
      NumberSection(
        title: 'Przykłady',
        rows: [
          NumberRow(japanese: '11歳', romaji: 'じゅういさい'),
          NumberRow(japanese: '13歳', romaji: 'じゅうさんさい'),
          NumberRow(japanese: '18歳', romaji: 'じゅうはさい'),
          NumberRow(japanese: '20歳', romaji: 'はたち', note: 'hatachi'),
          NumberRow(japanese: '何歳', romaji: 'なんさい', note: 'ile lat?'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Godziny',
    sections: [
      NumberSection(
        title: 'Godzina – 時 (じ / ji)',
        subtitle: 'いちじ (ichiji), よじ (yoji), しちじ (shichiji), くじ (kuji)',
        rows: [
          NumberRow(japanese: '1時', romaji: 'いち-じ', note: 'ichi-ji'),
          NumberRow(japanese: '2時', romaji: 'に-じ', note: 'ni-ji'),
          NumberRow(japanese: '3時', romaji: 'さん-じ', note: 'san-ji'),
          NumberRow(japanese: '4時', romaji: 'よ-じ', note: 'yo-ji'),
          NumberRow(japanese: '5時', romaji: 'ご-じ', note: 'go-ji'),
          NumberRow(japanese: '6時', romaji: 'ろく-じ', note: 'roku-ji'),
          NumberRow(japanese: '7時', romaji: 'しち-じ', note: 'shichi-ji'),
          NumberRow(japanese: '8時', romaji: 'はち-じ', note: 'hachi-ji'),
          NumberRow(japanese: '9時', romaji: 'く-じ', note: 'ku-ji'),
          NumberRow(japanese: '10時', romaji: 'じゅう-じ', note: 'juu-ji'),
          NumberRow(japanese: '11時', romaji: 'じゅういちじ'),
          NumberRow(japanese: '12時', romaji: 'じゅうにじ'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Minuty',
    sections: [
      NumberSection(
        title: 'Minuta – 分 (ふん / fun)',
        rows: [
          NumberRow(japanese: '1分', romaji: 'いっぷん', note: 'ippun'),
          NumberRow(japanese: '2分', romaji: 'にふん', note: 'nifun'),
          NumberRow(japanese: '3分', romaji: 'さんぷん', note: 'sanpun'),
          NumberRow(japanese: '4分', romaji: 'よんふん', note: 'yonfun'),
          NumberRow(japanese: '5分', romaji: 'ごふん', note: 'gofun'),
          NumberRow(japanese: '6分', romaji: 'ろっぷん', note: 'roppun'),
          NumberRow(japanese: '7分', romaji: 'ななふん', note: 'nanafun'),
          NumberRow(japanese: '8分', romaji: 'はっぷん', note: 'happun'),
          NumberRow(japanese: '9分', romaji: 'きゅうふん', note: 'kyuufun'),
          NumberRow(japanese: '10分', romaji: 'じゅっぷん', note: 'juppun'),
          NumberRow(japanese: '11分', romaji: 'じゅう-いっぷん', note: 'juu-ippun'),
          NumberRow(japanese: '12分', romaji: 'じゅう-にふん', note: 'juu-nifun'),
          NumberRow(japanese: '20分', romaji: 'にじゅっぷん'),
          NumberRow(japanese: '30分', romaji: 'さんじゅっぷん'),
          NumberRow(japanese: '40分', romaji: 'よんじゅっぷん'),
          NumberRow(japanese: '50分', romaji: 'ごじゅっぷん'),
          NumberRow(japanese: '60分', romaji: 'ろくじゅっぷん'),
          NumberRow(japanese: '98分', romaji: 'きゅうじゅうはっぷん'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Który dzień w miesiącu',
    sections: [
      NumberSection(
        title: 'Dni miesiąca',
        subtitle:
            '1–10 nieregularne; 14, 20, 24 to wyjątki. Pozostałe '
            'tworzymy przez 日 (にち / nichi).',
        rows: [
          NumberRow(japanese: '1日', romaji: 'ついたち', note: 'tsuitachi'),
          NumberRow(japanese: '2日', romaji: 'ふつか', note: 'futsuka'),
          NumberRow(japanese: '3日', romaji: 'みっか', note: 'mikka'),
          NumberRow(japanese: '4日', romaji: 'よっか', note: 'yokka'),
          NumberRow(japanese: '5日', romaji: 'いつか', note: 'itsuka'),
          NumberRow(japanese: '6日', romaji: 'むいか', note: 'muika'),
          NumberRow(japanese: '7日', romaji: 'なのか', note: 'nanoka'),
          NumberRow(japanese: '8日', romaji: 'ようか', note: 'youka'),
          NumberRow(japanese: '9日', romaji: 'ここのか', note: 'kokonoka'),
          NumberRow(japanese: '10日', romaji: 'とおか', note: 'tooka'),
          NumberRow(
            japanese: '11日',
            romaji: 'じゅういちにち',
            note: 'juuichinichi',
          ),
          NumberRow(
            japanese: '12日',
            romaji: 'じゅうににち',
            note: 'juuninichi',
          ),
          NumberRow(
            japanese: '13日',
            romaji: 'じゅうさんにち',
            note: 'juusannichi',
          ),
          NumberRow(
            japanese: '14日',
            romaji: 'じゅうよっか',
            note: 'juuyokka',
          ),
          NumberRow(
            japanese: '15日',
            romaji: 'じゅうごにち',
            note: 'juugonichi',
          ),
          NumberRow(
            japanese: '16日',
            romaji: 'じゅうろくにち',
            note: 'juurokunichi',
          ),
          NumberRow(
            japanese: '17日',
            romaji: 'じゅうしちにち',
            note: 'juushichinichi',
          ),
          NumberRow(
            japanese: '18日',
            romaji: 'じゅうはちにち',
            note: 'juuhachinichi',
          ),
          NumberRow(
            japanese: '19日',
            romaji: 'じゅうくにち',
            note: 'juukunichi',
          ),
          NumberRow(japanese: '20日', romaji: 'はつか', note: 'hatsuka'),
          NumberRow(
            japanese: '21日',
            romaji: 'にじゅういちにち',
            note: 'nijuuichinichi',
          ),
          NumberRow(
            japanese: '22日',
            romaji: 'にじゅうににち',
            note: 'nijuuninichi',
          ),
          NumberRow(
            japanese: '23日',
            romaji: 'にじゅうさんにち',
            note: 'nijuusannichi',
          ),
          NumberRow(
            japanese: '24日',
            romaji: 'にじゅうよっか',
            note: 'nijuuyokka',
          ),
          NumberRow(
            japanese: '25日',
            romaji: 'にじゅうごにち',
            note: 'nijuugonichi',
          ),
          NumberRow(
            japanese: '26日',
            romaji: 'にじゅうろくにち',
            note: 'nijuurokunichi',
          ),
          NumberRow(
            japanese: '27日',
            romaji: 'にじゅうしちにち',
            note: 'nijuushichinichi',
          ),
          NumberRow(
            japanese: '28日',
            romaji: 'にじゅうはちにち',
            note: 'nijuuhachinichi',
          ),
          NumberRow(
            japanese: '29日',
            romaji: 'にじゅうくにち',
            note: 'nijuukunichi',
          ),
          NumberRow(
            japanese: '30日',
            romaji: 'さんじゅうにち',
            note: 'sanjuunichi',
          ),
          NumberRow(
            japanese: '31日',
            romaji: 'さんじゅういちにち',
            note: 'sanjuuichinichi',
          ),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Który miesiąc',
    sections: [
      NumberSection(
        title: 'Miesiące – 月 (がつ / gatsu)',
        rows: [
          NumberRow(japanese: '1月', romaji: 'いちがつ'),
          NumberRow(japanese: '4月', romaji: 'しがつ'),
          NumberRow(japanese: '7月', romaji: 'しちがつ'),
          NumberRow(japanese: '9月', romaji: 'くがつ'),
          NumberRow(japanese: '11月', romaji: 'じゅういちがつ'),
        ],
      ),
      NumberSection(
        title: 'Przykład daty',
        rows: [
          NumberRow(
            japanese: '11月23日',
            romaji: 'じゅういちがつにじゅうさんにち',
            note: '23 listopada',
          ),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Ilość dni',
    sections: [
      NumberSection(
        title: 'Ilość dni – 日 (にち / nichi)',
        subtitle: '〜かかる (kakaru) – trwać / zajmować',
        rows: [
          NumberRow(japanese: '1日', romaji: 'いちにち', note: 'jeden dzień'),
          NumberRow(japanese: '2日', romaji: 'ふつか'),
          NumberRow(japanese: '3日', romaji: 'みっか'),
          NumberRow(japanese: '4日', romaji: 'よっか'),
          NumberRow(japanese: '10日', romaji: 'とおか'),
          NumberRow(japanese: '20日', romaji: 'はつか'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Ilość godzin',
    sections: [
      NumberSection(
        title: 'Ilość godzin – 時間 (じかん / jikan)',
        rows: [
          NumberRow(japanese: '1時間', romaji: 'いちじかん'),
          NumberRow(japanese: '4時間', romaji: 'よじかん'),
          NumberRow(japanese: '7時間', romaji: 'ななじかん'),
          NumberRow(japanese: '9時間', romaji: 'くじかん'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Ilość tygodni',
    sections: [
      NumberSection(
        title: 'Tygodnie – 週間 (しゅうかん / shuukan)',
        rows: [
          NumberRow(japanese: '1週間', romaji: 'いっしゅうかん', note: 'isshuukan'),
          NumberRow(japanese: '2週間', romaji: 'にしゅうかん', note: 'nishuukan'),
          NumberRow(japanese: '3週間', romaji: 'さんしゅうかん', note: 'sanshuukan'),
          NumberRow(japanese: '4週間', romaji: 'よんしゅうかん', note: 'yonshuukan'),
          NumberRow(japanese: '5週間', romaji: 'ごしゅうかん', note: 'goshuukan'),
          NumberRow(japanese: '6週間', romaji: 'ろくしゅうかん', note: 'rokushuukan'),
          NumberRow(japanese: '7週間', romaji: 'ななしゅうかん', note: 'nanashuukan'),
          NumberRow(japanese: '8週間', romaji: 'はっしゅうかん', note: 'hasshuukan'),
          NumberRow(japanese: '9週間', romaji: 'きゅうしゅうかん', note: 'kyuushuukan'),
          NumberRow(
            japanese: '10週間',
            romaji: 'じゅっしゅうかん',
            note: 'jushuukan',
          ),
          NumberRow(
            japanese: '11週間',
            romaji: 'じゅういっしゅうかん',
            note: 'juuisshuukan',
          ),
          NumberRow(
            japanese: '12週間',
            romaji: 'じゅうにしゅうかん',
            note: 'juunishuukan',
          ),
          NumberRow(
            japanese: '13週間',
            romaji: 'じゅうさんしゅうかん',
            note: 'juusanshuukan',
          ),
          NumberRow(
            japanese: '14週間',
            romaji: 'じゅうよんしゅうかん',
            note: 'juuyonshuukan',
          ),
          NumberRow(
            japanese: '15週間',
            romaji: 'じゅうごしゅうかん',
            note: 'juugoshuukan',
          ),
          NumberRow(
            japanese: '16週間',
            romaji: 'じゅうろくしゅうかん',
            note: 'juurokushuukan',
          ),
          NumberRow(
            japanese: '17週間',
            romaji: 'じゅうななしゅうかん',
            note: 'juunanashuukan',
          ),
          NumberRow(
            japanese: '18週間',
            romaji: 'じゅうはっしゅうかん',
            note: 'juuhasshuukan',
          ),
          NumberRow(
            japanese: '19週間',
            romaji: 'じゅうきゅうしゅうかん',
            note: 'juukyuushuukan',
          ),
          NumberRow(
            japanese: '20週間',
            romaji: 'にじゅっしゅうかん',
            note: 'nijusshuukan',
          ),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Ilość miesięcy',
    sections: [
      NumberSection(
        title: 'Miesiące – ヶ月 / か月 (かげつ / kagetsu)',
        rows: [
          NumberRow(japanese: '1ヶ月', romaji: 'いかげつ'),
          NumberRow(japanese: '2ヶ月', romaji: 'にかげつ'),
          NumberRow(japanese: '4ヶ月', romaji: 'よんかげつ'),
          NumberRow(japanese: '7ヶ月', romaji: 'ななかげつ'),
          NumberRow(japanese: '8ヶ月', romaji: 'はちかげつ'),
          NumberRow(japanese: '9ヶ月', romaji: 'ゆうかげつ'),
          NumberRow(japanese: '10ヶ月', romaji: 'じゅう-かげつ'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Ilość lat',
    sections: [
      NumberSection(
        title: 'Lata – 年 (ねん / nen)',
        rows: [
          NumberRow(japanese: '1年', romaji: 'いちねん'),
          NumberRow(japanese: '4年', romaji: 'よねん'),
          NumberRow(japanese: '7年', romaji: 'ななねん'),
          NumberRow(japanese: '40年', romaji: 'よんじゅうねん'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory maszyny',
    sections: [
      NumberSection(
        title: 'Liczebnik na maszyny – 台 (だい / dai)',
        subtitle: '何台？ (なんだい / nandai)',
        rows: [
          NumberRow(japanese: '1台', romaji: 'いちだい', note: 'ichidai'),
          NumberRow(japanese: '2台', romaji: 'にだい', note: 'nidai'),
          NumberRow(japanese: '3台', romaji: 'さんだい', note: 'sandai'),
          NumberRow(japanese: '4台', romaji: 'よんだい', note: 'yondai'),
          NumberRow(japanese: '5台', romaji: 'ごだい', note: 'godai'),
          NumberRow(japanese: '6台', romaji: 'ろくだい', note: 'rokudai'),
          NumberRow(japanese: '7台', romaji: 'ななだい', note: 'nanadai'),
          NumberRow(japanese: '8台', romaji: 'はちだい', note: 'hachidai'),
          NumberRow(japanese: '9台', romaji: 'きゅうだい', note: 'kyuudai'),
          NumberRow(japanese: '10台', romaji: 'じゅうだい', note: 'juudai'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory płaskie',
    sections: [
      NumberSection(
        title: 'Liczebnik na płaskie przedmioty – 枚 (まい / mai)',
        subtitle: '何枚？ (なんまい / nanmai)',
        rows: [
          NumberRow(japanese: '1枚', romaji: 'いちまい', note: 'ichimai'),
          NumberRow(japanese: '2枚', romaji: 'にまい', note: 'nimai'),
          NumberRow(japanese: '3枚', romaji: 'さんまい', note: 'sanmai'),
          NumberRow(japanese: '4枚', romaji: 'よんまい', note: 'yonmai'),
          NumberRow(japanese: '5枚', romaji: 'ごまい', note: 'gomai'),
          NumberRow(japanese: '6枚', romaji: 'ろくまい', note: 'rokumai'),
          NumberRow(japanese: '7枚', romaji: 'ななまい', note: 'nanamai'),
          NumberRow(japanese: '8枚', romaji: 'はちまい', note: 'hachimai'),
          NumberRow(japanese: '9枚', romaji: 'きゅうまい', note: 'kyuumai'),
          NumberRow(japanese: '10枚', romaji: 'じゅうまい', note: 'juumai'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory długie',
    sections: [
      NumberSection(
        title: 'Liczebnik na długie przedmioty – 本 (ほん / hon)',
        subtitle: '何本？ (なんぼん / nanbon)',
        rows: [
          NumberRow(japanese: '1本', romaji: 'いっぽん', note: 'ippon'),
          NumberRow(japanese: '2本', romaji: 'にほん', note: 'nihon'),
          NumberRow(japanese: '3本', romaji: 'さんぼん', note: 'sanbon'),
          NumberRow(japanese: '4本', romaji: 'よんほん', note: 'yonhon'),
          NumberRow(japanese: '5本', romaji: 'ごほん', note: 'gohon'),
          NumberRow(japanese: '6本', romaji: 'ろっぽん', note: 'roppon'),
          NumberRow(japanese: '7本', romaji: 'ななほん', note: 'nanahon'),
          NumberRow(japanese: '8本', romaji: 'はっぽん', note: 'happon'),
          NumberRow(japanese: '9本', romaji: 'きゅうほん', note: 'kyuuhon'),
          NumberRow(japanese: '10本', romaji: 'じゅっぽん', note: 'juppon'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory ludzie',
    sections: [
      NumberSection(
        title: 'Liczebnik na ludzi – 人 (にん / nin)',
        subtitle: '何人？ (なんにん / nannin)',
        rows: [
          NumberRow(japanese: '1人', romaji: 'ひとり', note: 'hitori'),
          NumberRow(japanese: '2人', romaji: 'ふたり', note: 'futari'),
          NumberRow(japanese: '3人', romaji: 'さんにん', note: 'sannin'),
          NumberRow(japanese: '4人', romaji: 'よにん', note: 'yonin'),
          NumberRow(japanese: '5人', romaji: 'ごにん', note: 'gonin'),
          NumberRow(japanese: '6人', romaji: 'ろくにん', note: 'rokunin'),
          NumberRow(japanese: '7人', romaji: 'ななにん', note: 'nananin'),
          NumberRow(japanese: '8人', romaji: 'はちにん', note: 'hachinin'),
          NumberRow(japanese: '9人', romaji: 'きゅうにん', note: 'kyuunin'),
          NumberRow(japanese: '10人', romaji: 'じゅうにん', note: 'juunin'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory okrągłe',
    sections: [
      NumberSection(
        title: '〜つ – ogólny klasyfikator na okrągłe rzeczy',
        subtitle: 'np. jabłko • いくつ？ (ikutsu)',
        rows: [
          NumberRow(japanese: '1つ', romaji: 'ひとつ', note: 'hitotsu'),
          NumberRow(japanese: '2つ', romaji: 'ふたつ', note: 'futatsu'),
          NumberRow(japanese: '3つ', romaji: 'みっつ', note: 'mittsu'),
          NumberRow(japanese: '4つ', romaji: 'よっつ', note: 'yottsu'),
          NumberRow(japanese: '5つ', romaji: 'いつつ', note: 'itsutsu'),
          NumberRow(japanese: '6つ', romaji: 'むっつ', note: 'muttsu'),
          NumberRow(japanese: '7つ', romaji: 'ななつ', note: 'nanatsu'),
          NumberRow(japanese: '8つ', romaji: 'やっつ', note: 'yattsu'),
          NumberRow(japanese: '9つ', romaji: 'ここのつ', note: 'kokonotsu'),
          NumberRow(japanese: '10', romaji: 'とお / じゅう', note: 'too / juu'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory kanciaste',
    sections: [
      NumberSection(
        title: '〜個 (こ / ko) – ogólny klasyfikator na rzeczy kanciaste',
        subtitle: 'np. pudełko • 何個？ (なんこ / nanko)',
        rows: [
          NumberRow(japanese: '1個', romaji: 'いっこ', note: 'ikko'),
          NumberRow(japanese: '2個', romaji: 'にこ', note: 'niko'),
          NumberRow(japanese: '3個', romaji: 'さんこ', note: 'sanko'),
          NumberRow(japanese: '4個', romaji: 'よんこ', note: 'yonko'),
          NumberRow(japanese: '5個', romaji: 'ごこ', note: 'goko'),
          NumberRow(japanese: '6個', romaji: 'ろっこ', note: 'rokko'),
          NumberRow(japanese: '7個', romaji: 'ななこ', note: 'nanako'),
          NumberRow(japanese: '8個', romaji: 'はっこ', note: 'hakko'),
          NumberRow(japanese: '9個', romaji: 'きゅうこ', note: 'kyuuko'),
          NumberRow(japanese: '10個', romaji: 'じゅっこ', note: 'jukko'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Klasyfikatory napoje',
    sections: [
      NumberSection(
        title: '〜杯 (はい / hai) – hausty, drinki',
        subtitle: '何杯？ (なんばい / nanbai)',
        rows: [
          NumberRow(japanese: '1杯', romaji: 'いっぱい', note: 'ippai'),
          NumberRow(japanese: '2杯', romaji: 'にはい', note: 'nihai'),
          NumberRow(japanese: '3杯', romaji: 'さんばい', note: 'sanbai'),
          NumberRow(japanese: '4杯', romaji: 'よんはい', note: 'yonhai'),
          NumberRow(japanese: '5杯', romaji: 'ごはい', note: 'gohai'),
          NumberRow(japanese: '6杯', romaji: 'ろっぱい', note: 'roppai'),
          NumberRow(japanese: '7杯', romaji: 'ななはい', note: 'nanahai'),
          NumberRow(japanese: '8杯', romaji: 'はっぱい', note: 'happai'),
          NumberRow(japanese: '9杯', romaji: 'きゅうはい', note: 'kyuuhai'),
          NumberRow(japanese: '10杯', romaji: 'じゅっぱい', note: 'juppai'),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Liczebniki porządkowe',
    sections: [
      NumberSection(
        title: 'Klasyfikator + め (me) = porządek',
        subtitle:
            'Kiedy chcemy powiedzieć „trzecia osoba", „pierwsza gra", '
            '„druga gra", „siódma kawa", dodajemy め (me) do '
            'klasyfikatora: klasyfikator + め (me).',
        rows: [
          NumberRow(
            japanese: '1人目',
            romaji: 'ひとりめ',
            note: 'pierwsza osoba',
          ),
          NumberRow(
            japanese: '2人目',
            romaji: 'ふたりめ',
            note: 'druga osoba',
          ),
          NumberRow(
            japanese: '3人目',
            romaji: 'さんにんめ',
            note: 'trzecia osoba',
          ),
          NumberRow(
            japanese: '1台目',
            romaji: 'いちだいめ',
            note: 'pierwsza maszyna',
          ),
          NumberRow(
            japanese: '2台目',
            romaji: 'にだいめ',
            note: 'druga maszyna',
          ),
          NumberRow(
            japanese: '7杯目',
            romaji: 'ななはいめ',
            note: 'siódma kawa',
          ),
          NumberRow(
            japanese: '3回目',
            romaji: 'さんかいめ',
            note: 'trzeci raz',
          ),
        ],
        links: [
          NumberLink(
            label: 'Klasyfikatory maszyny',
            targetLabel: 'Klasyfikatory maszyny',
          ),
          NumberLink(
            label: 'Klasyfikatory płaskie',
            targetLabel: 'Klasyfikatory płaskie',
          ),
          NumberLink(
            label: 'Klasyfikatory długie',
            targetLabel: 'Klasyfikatory długie',
          ),
          NumberLink(
            label: 'Klasyfikatory ludzie',
            targetLabel: 'Klasyfikatory ludzie',
          ),
          NumberLink(
            label: 'Klasyfikatory okrągłe',
            targetLabel: 'Klasyfikatory okrągłe',
          ),
          NumberLink(
            label: 'Klasyfikatory kanciaste',
            targetLabel: 'Klasyfikatory kanciaste',
          ),
          NumberLink(
            label: 'Klasyfikatory napoje',
            targetLabel: 'Klasyfikatory napoje',
          ),
        ],
      ),
    ],
  ),
  NumberLesson(
    label: 'Ilość razy',
    sections: [
      NumberSection(
        title: '～回（かい）',
        subtitle: 'Ilość razy',
        rows: [
          NumberRow(japanese: '～回', romaji: 'かい', note: 'raz, razy'),
          NumberRow(japanese: '何回', romaji: 'なんかい', note: 'ile razy?'),
        ],
      ),
      NumberSection(
        title: 'Liczenie razy',
        rows: [
          NumberRow(japanese: '１回', romaji: 'いっかい', note: 'raz'),
          NumberRow(japanese: '２回', romaji: 'にかい', note: 'dwa razy'),
          NumberRow(japanese: '３回', romaji: 'さんかい', note: 'trzy razy'),
          NumberRow(japanese: '４回', romaji: 'よんかい', note: 'cztery razy'),
          NumberRow(japanese: '５回', romaji: 'ごかい', note: 'pięć razy'),
          NumberRow(japanese: '６回', romaji: 'ろっかい', note: 'sześć razy'),
          NumberRow(japanese: '７回', romaji: 'ななかい', note: 'siedem razy'),
          NumberRow(japanese: '８回', romaji: 'はっかい', note: 'osiem razy'),
          NumberRow(japanese: '９回', romaji: 'きゅうかい', note: 'dziewięć razy'),
          NumberRow(japanese: '１０回', romaji: 'じゅっかい', note: 'dziesięć razy'),
        ],
      ),
      NumberSection(
        title: 'Pytanie',
        rows: [
          NumberRow(
            japanese: '何回？',
            romaji: 'しゅうに なんかいぐらい ほんを よみますか？',
            note: 'Ile razy w tygodniu czytasz książkę?',
          ),
        ],
      ),
      NumberSection(
        title: 'Określenia czasu',
        rows: [
          NumberRow(japanese: '週に', romaji: 'しゅうに', note: 'w tygodniu'),
          NumberRow(
            japanese: '一週間に',
            romaji: 'いっしゅうかんに',
            note: 'w ciągu jednego tygodnia',
          ),
          NumberRow(japanese: '月に', romaji: 'つきに', note: 'w miesiącu'),
          NumberRow(
            japanese: '一ヶ月に',
            romaji: 'いっかげつに',
            note: 'w ciągu jednego miesiąca',
          ),
          NumberRow(japanese: '一年に', romaji: 'いちねんに', note: 'w ciągu roku'),
        ],
      ),
      NumberSection(
        title: 'Częstotliwość',
        subtitle: 'Przy まいしゅう i まいつき nie dodajemy partykuły に.',
        rows: [
          NumberRow(japanese: '毎週', romaji: 'まいしゅう', note: 'co tydzień'),
          NumberRow(japanese: '毎月', romaji: 'まいつき', note: 'co miesiąc'),
        ],
      ),
    ],
  ),
];

NumberLesson? numberLessonFor(String label) {
  for (final lesson in numberLessons) {
    if (lesson.label == label) {
      return lesson;
    }
  }
  return null;
}
