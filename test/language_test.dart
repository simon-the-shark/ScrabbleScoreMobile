import 'package:flutter_test/flutter_test.dart';
import 'package:scrabble_score/models/language.dart';
import 'package:scrabble_score/models/word_tile.dart';

void main() {
  test('letter and word multipliers, blanks', () {
    WordTile tile(
      String letter, {
      bool isBlank = false,
      Multiplier multiplier = Multiplier.none,
    }) => WordTile(
      letter,
      Language.pl.pointsOf(letter),
      isBlank: isBlank,
      multiplier: multiplier,
    );

    final word = [tile('K'), tile('O'), tile('T')];
    expect(word.text, 'kot');
    expect((word.letterScore, word.wordFactor), (5, 1));

    word[0] = word[0].withMultiplier(Multiplier.x3Letter);
    expect((word.letterScore, word.wordFactor), (9, 1));

    word[0] = word[0].withMultiplier(Multiplier.x3Word);
    word[1] = word[1].withMultiplier(Multiplier.x2Word);
    expect((word.letterScore, word.wordFactor), (5, 6));

    word[2] = tile('T', isBlank: true, multiplier: Multiplier.x3Letter);
    expect(word.letterScore, 3);
    expect(word[2].label, '(T)');
    expect(word.text, 'kot');
  });

  test('unused tiles', () {
    expect(
      Language.pl.finalAdjustments([
        [],
        ['K', 'Ź'],
        ['A', ' '],
      ]),
      [12, -11, -1],
    );
  });

  test('spoken words are split into letters', () {
    expect(Language.pl.split('żółw 2'), ['Ż', 'Ó', 'Ł', 'W']);
    expect(Language.en.split('café'), ['C', 'A', 'F', 'E']);
    expect(Language.de.split('Größe').join(), 'GRÖSSE');
    expect(Language.nl.split('ijs'), ['I', 'J', 'S']);
    expect(Language.nb.split('blåbær').join(), 'BLÅBÆR');
    expect(Language.sv.split('smörgås').join(), 'SMÖRGÅS');
    expect(Language.ca.split('col·legi'), ['C', 'O', 'L·L', 'E', 'G', 'I']);
    expect(Language.ca.split('canyó'), ['C', 'A', 'NY', 'O']);
    expect(Language.ca.split('quinze'), ['QU', 'I', 'N', 'Z', 'E']);
  });

  test('letters without a tile', () {
    expect(Language.sv.isBlankOnly('Q'), isTrue);
    expect(Language.sv.hasTile('Q'), isFalse);
    expect(Language.pl.hasLetter('Q'), isFalse);
    expect(Language.en.hasLetter(''), isFalse);
  });

  test('languages of phones', () {
    expect(Language.byCode('no'), Language.nb);
    expect(Language.byCode('fr'), isNull);
    expect(Language.byCode(null), isNull);
  });

  // Number of tiles by their value, so that a typo above does not go unnoticed.
  const letterCounts = {
    Language.pl: 32,
    Language.en: 26,
    Language.de: 29,
    Language.nl: 26,
    Language.nb: 26,
    Language.sv: 27,
    Language.ca: 27,
  };
  for (final language in Language.values) {
    test('${language.nativeName}: the keyboard has all the letters', () {
      final typed = {
        for (final row in language.keyboardRows)
          for (final key in row) ...[key, ?language.longPress[key]],
      }.where(language.hasLetter);
      final tiles = typed.where(language.hasTile);
      expect(tiles, hasLength(letterCounts[language]!));
      expect(language.longPress.values, everyElement(isIn(typed)));
    });
  }
}
