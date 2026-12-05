import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GrammarGuessItem {
  const GrammarGuessItem({
    required this.sentence,
    required this.grammar,
    this.translation = '',
  });

  final String sentence;
  final String grammar;
  final String translation;
}

const List<GrammarGuessItem> _defaultGrammarGuesses = [
  GrammarGuessItem(
    sentence: 'これは わたしの ほん です。',
    grammar: 'の',
    translation: 'To jest moja książka.',
  ),
  GrammarGuessItem(
    sentence: 'わたしは がっこうに いきます。',
    grammar: 'に',
    translation: 'Idę do szkoły.',
  ),
  GrammarGuessItem(
    sentence: 'たべた ことが あります。',
    grammar: '〜たことがあります',
    translation: 'Zdarzyło mi się to zjeść.',
  ),
  GrammarGuessItem(
    sentence: '''まいあさ、わたしは しちじに おきます。
あさごはんを たべてから、コーヒーを のみます。
それから、でんしゃで かいしゃへ いきます。
かいしゃでは、パソコンを つかって しごとを します。
よるは つかれているので、はやく ねます。''',
    translation: '''Każdego ranka wstaję o siódmej.
Po zjedzeniu śniadania piję kawę.
Potem jadę pociągiem do pracy.
W pracy używam komputera i pracuję.
Wieczorem jestem zmęczony, dlatego wcześnie kładę się spać.''',
    grammar: '～に, ～てから, ～で, ～では, ～ので, ～ています',
  ),
  GrammarGuessItem(
    sentence: '''にほんのたべもの
わたしは すしが すきです。
でも、からい たべものは あまり すきじゃありません。
きのう、ともだちと レストランへ いきました。
そこで、ラーメンを たべて、ジュースを のみました。
そのレストランは おいしかったので、また いきたいです。''',
    translation: '''Japońskie jedzenie.
Lubię sushi.
Ale niezbyt lubię ostre jedzenie.
Wczoraj poszedłem z przyjacielem do restauracji.
Zjedliśmy tam ramen i wypiliśmy sok.
Ta restauracja była smaczna, dlatego chciałbym tam wrócić.''',
    grammar: '～が すきです, あまり～ません, ～と, ～て, ～かった, ～たいです',
  ),
  GrammarGuessItem(
    sentence: '''ともだちとのやくそく
あした、ともだちと えいがを みに いきます。
えいがは ごご さんじに はじまります。
えいがを みたあとで、カフェで はなすつもりです。
ともだちは あたらしい カメラを かいたいと いっていました。
わたしも いっしょに みせへ いこうと おもいます。''',
    translation: '''Spotkanie z przyjacielem.
Jutro idę z przyjacielem obejrzeć film.
Film zaczyna się o trzeciej po południu.
Po obejrzeniu filmu zamierzamy porozmawiać w kawiarni.
Przyjaciel powiedział, że chce kupić nowy aparat.
Myślę, że pójdę razem z nim do sklepu.''',
    grammar: '～に いきます, ～に はじまります, ～たあとで, ～つもりです, ～たい, ～と いっていました, ～ようと おもいます',
  ),
  GrammarGuessItem(
    sentence: '''こどものころ、よく こうえんで あそびました。
ともだちと サッカーを したり、おにごっこを したりしました。
あめが ふったときは、うちで ゲームを しました。
そのころは、べんきょうが あまり すきじゃありませんでした。
でも、いまは にほんごを べんきょうすることが すきです。''',
    translation: '''Kiedy byłem dzieckiem, często bawiłem się w parku.
Grałem z przyjaciółmi w piłkę nożną i bawiliśmy się w berka.
Kiedy padał deszcz, grałem w gry w domu.
W tamtych czasach niezbyt lubiłem naukę.
Ale teraz lubię uczyć się japońskiego.''',
    grammar: '～のころ, ～たり～たりする, ～とき, ～は, ～ことが すきです',
  ),
  GrammarGuessItem(
    sentence: '''にほんへ いきたい
わたしは いつか にほんへ いきたいです。
とうきょうだけではなく、きょうとや おおさかにも いってみたいです。
にほんへ いったことが ないので、いろいろな ところを みたいです。
にほんの でんしゃは とても はやいそうです。
でも、にほんごを もっと べんきょうしてから いきたいです。''',
    translation: '''Chcę pojechać do Japonii.
Chciałbym kiedyś pojechać do Japonii.
Chciałbym odwiedzić nie tylko Tokio, ale także Kioto i Osakę.
Ponieważ nigdy nie byłem w Japonii, chciałbym zobaczyć wiele różnych miejsc.
Podobno japońskie pociągi są bardzo szybkie.
Ale najpierw chcę jeszcze pouczyć się japońskiego, a dopiero potem pojechać do Japonii.''',
    grammar: 'いつか, ～だけではなく～も, ～てみたい, ～たことが ない, ～そうです, ～てから, もっと',
  ),
];

const Map<String, String> _defaultTranslations = <String, String>{
  'これは わたしの ほん です。': 'To jest moja książka.',
  'わたしは がっこうに いきます。': 'Idę do szkoły.',
  'たべた ことが あります。': 'Zdarzyło mi się to zjeść.',
};

class GrammarGuessLibrary extends ChangeNotifier {
  GrammarGuessLibrary._();

  static final GrammarGuessLibrary instance = GrammarGuessLibrary._();
  static const String _storageKey = 'grammar_guess_v1';
  static const String _initializedKey = 'grammar_guess_initialized_v1';

  final List<GrammarGuessItem> _items = [..._defaultGrammarGuesses];

  List<GrammarGuessItem> get items => List.unmodifiable(_items);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null) {
        await prefs.setBool(_initializedKey, true);
        await _persist();
        return;
      }

      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        return;
      }

      final loaded = <GrammarGuessItem>[];
      for (final entry in decoded) {
        if (entry is Map) {
          final sentence = entry['sentence'];
          final grammar = entry['grammar'];
          if (sentence is String && grammar is String) {
            final translation = entry['translation'];
            loaded.add(
              GrammarGuessItem(
                sentence: sentence,
                grammar: grammar,
                translation: translation is String && translation.isNotEmpty
                    ? translation
                    : _defaultTranslations[sentence] ?? '',
              ),
            );
          }
        }
      }

      if (prefs.getBool(_initializedKey) != true) {
        for (final item in _defaultGrammarGuesses) {
          final exists = loaded.any(
            (current) =>
                current.sentence == item.sentence &&
                current.grammar == item.grammar,
          );
          if (!exists) {
            loaded.add(item);
          }
        }
        await prefs.setBool(_initializedKey, true);
        await _persist();
      }

      _items
        ..clear()
        ..addAll(loaded);
      notifyListeners();
    } catch (_) {
      // Keep defaults when storage is unavailable.
    }
  }

  Future<void> flush() async {
    await _persist();
  }

  bool add(GrammarGuessItem item) {
    final exists = _items.any(
      (existing) =>
          existing.sentence == item.sentence &&
          existing.grammar == item.grammar,
    );
    if (exists) {
      return false;
    }

    _items.add(item);
    notifyListeners();
    unawaited(_persist());
    return true;
  }

  int addMany(List<GrammarGuessItem> entries) {
    var added = 0;
    for (final entry in entries) {
      final exists = _items.any(
        (existing) =>
            existing.sentence == entry.sentence &&
            existing.grammar == entry.grammar,
      );
      if (!exists) {
        _items.add(entry);
        added++;
      }
    }
    if (added > 0) {
      notifyListeners();
      unawaited(_persist());
    }
    return added;
  }

  void remove(GrammarGuessItem item) {
    _items.remove(item);
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode([
          for (final item in _items)
            {
              'sentence': item.sentence,
              'grammar': item.grammar,
              'translation': item.translation,
            },
        ]),
      );
    } catch (_) {
      // Ignore persistence errors.
    }
  }
}
