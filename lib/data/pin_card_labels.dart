import '../data/grammar_backs.dart';
import 'pin_library.dart';

const Map<String, String> _frontLabels = <String, String>{
  'います / あります – żywe i nieżywe': 'Żywe Nieżywe',
  'Bardzo i nie bardzo': 'Bardzo nie bardzo',
  'Ponieważ / から': 'Ponieważ',
  'to, tamto, ten, ta, tamta itp': 'To, tamto, ten, ta, tamta',
  'これ / それ / あれ\nこの / その / あの': 'To, tamto, ten, ta, tamta',
};

const Map<String, String> _japaneseLabels = <String, String>{
  'います / あります – żywe i nieżywe': 'います　あります',
  'Bardzo i nie bardzo': 'とても　あまり',
  'Ponieważ / から': 'から',
  'to, tamto, ten, ta, tamta itp': 'これ　それ　あれ\nこの　その　あの',
  'これ / それ / あれ\nこの / その / あの': 'これ　それ　あれ\nこの　その　あの',
  'particles': 'は　の　も　に　で　と　が　へ　から　を',
  'adjectives': 'い　な',
  'verbs': 'ます　ない　て',
  'pytania': 'なん　だれ　どこ　いつ',
  'numbers': 'いち　に　さん　よん　ご',
  'timesCount': '～かい',
  'age': '～さい',
  'hours': '～じ',
  'minutes': '～ふん　～ぷん',
  'hourCount': '～じかん',
  'monthDay': '～にち',
  'dayCount': '～にち',
  'weekCount': '～しゅうかん',
  'monthName': '～がつ',
  'monthCount': '～げつ',
  'yearCount': '～ねん',
  'ordinal': '～め',
  'classMachines': '～だい',
  'classFlat': '～まい',
  'classLong': '～ほん　～ぼん　～ぽん',
  'classPeople': '～にん',
  'classRound': '～つ',
  'classSquare': '～こ',
  'classDrinks': 'はい　ぱい　ばい',
};

final RegExp _japanesePattern = RegExp(r'[\u3040-\u30ff\u4e00-\u9fff～〜]+');

String pinFrontTitle(String title) {
  final mapped = _frontLabels[title] ?? grammarDisplayLabel(title);
  return mapped.split(' – ').first.split(' / ').first.split('\n').first.trim();
}

String pinJapaneseBack(PinnedLesson pin) {
  final mapped = grammarBackLabel(pin.title) ?? _japaneseLabels[pin.title];
  if (mapped != null) return mapped;

  final byId = _japaneseLabels[pin.id];
  if (byId != null) return byId;

  final matches = _japanesePattern
      .allMatches(pin.title)
      .map((match) => match.group(0))
      .whereType<String>()
      .toList();
  if (matches.isNotEmpty) return matches.join(' ');

  return pin.title;
}
