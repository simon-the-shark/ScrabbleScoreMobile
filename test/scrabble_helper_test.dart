import 'package:flutter_test/flutter_test.dart';
import 'package:scrabble_score/helpers/scrabble_helper.dart';

void main() {
  test('letter multipliers and blanks', () {
    int score(
      List<String> word, [
      Map<int, Multiplier> multipliers = const {},
    ]) => ScrabbleHelper.calculateScoreWithLetterMultipliers(word, multipliers);

    expect(score(['K', 'O', 'T']), 5);
    expect(score(['K', 'O', 'T'], {0: Multiplier.x3Letter}), 9);
    expect(score(['K', 'O', 'T'], {0: Multiplier.x2Word}), 5);
    expect(score(['K', '(', 'O', ')', 'T'], {2: Multiplier.x3Letter}), 4);
    expect(ScrabbleHelper.plainWord(['K', '(', 'O', ')', 'T']), 'kot');
  });

  test('unused tiles', () {
    expect(
      ScrabbleHelper.finalAdjustments([
        [],
        ['K', 'Ź'],
        ['A', ' '],
      ]),
      [12, -11, -1],
    );
  });
}
