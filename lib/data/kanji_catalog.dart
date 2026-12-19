import '../models/kanji_entry.dart';
import 'kanji_basic300.dart';
import 'kanji_n4.dart';
import 'kanji_n5.dart';

typedef KanjiCatalogLevel = ({String title, List<KanjiEntry> entries});

const List<KanjiCatalogLevel> kanjiCatalog = <KanjiCatalogLevel>[
  (title: 'Kanji N5', entries: kanjiN5Entries),
  (title: 'Kanji N4', entries: kanjiN4Entries),
  (title: 'Podstawowe 300', entries: kanjiBasic300Entries),
];
