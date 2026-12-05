import '../models/flashcard.dart';

const int qualityBad = 1;
const int qualityHard = 3;
const int qualityGood = 4;
const int qualityEasy = 5;

Flashcard applySm2(Flashcard card, int quality, DateTime now) {
  var ease = card.easeFactor +
      switch (quality) {
        qualityBad => -0.3,
        qualityHard => -0.05,
        qualityGood => 0.05,
        qualityEasy => 0.1,
        _ => 0.0,
      };
  if (ease < 1.3) {
    ease = 1.3;
  }
  if (ease > 3.2) {
    ease = 3.2;
  }

  if (quality < qualityHard) {
    return card.copyWith(
      repetitions: 0,
      intervalDays: 1,
      easeFactor: ease,
      nextReview: now.add(const Duration(days: 1)),
    );
  }

  final int repetitions = card.repetitions + 1;
  final int interval;

  if (card.repetitions == 0) {
    interval = switch (quality) {
      qualityHard => 2,
      qualityGood => 3,
      qualityEasy => 4,
      _ => 1,
    };
  } else {
    final multiplier = switch (quality) {
      qualityHard => 1.2,
      qualityGood => 1.5,
      qualityEasy => 2.0,
      _ => 1.0,
    };
    final minimum = switch (quality) {
      qualityHard => 2,
      qualityGood => 3,
      qualityEasy => 4,
      _ => 1,
    };
    final grown = (card.intervalDays * multiplier).round();
    interval = grown < minimum + 1 ? minimum + 1 : grown;
  }

  return card.copyWith(
    repetitions: repetitions,
    intervalDays: interval,
    easeFactor: ease,
    nextReview: now.add(Duration(days: interval)),
  );
}
