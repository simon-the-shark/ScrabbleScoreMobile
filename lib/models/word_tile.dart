enum MultiplierType { none, letter, word }

enum Multiplier {
  none(1, MultiplierType.none),
  x2Letter(2, MultiplierType.letter),
  x3Letter(3, MultiplierType.letter),
  x2Word(2, MultiplierType.word),
  x3Word(3, MultiplierType.word);

  const Multiplier(this.value, this.type);

  final int value;
  final MultiplierType type;
}

/// A tile laid on the board.
class WordTile {
  const WordTile(
    this.letter,
    int points, {
    this.isBlank = false,
    this.multiplier = Multiplier.none,
  }) : points = isBlank ? 0 : points;

  /// May consist of several characters, e.g. L·L in Catalan.
  final String letter;

  /// Without the [multiplier].
  final int points;
  final bool isBlank;

  /// Of the square underneath.
  final Multiplier multiplier;

  String get label => isBlank ? '($letter)' : letter;

  WordTile withMultiplier(Multiplier multiplier) =>
      WordTile(letter, points, isBlank: isBlank, multiplier: multiplier);
}

extension Word on List<WordTile> {
  /// Before applying the [wordFactor].
  int get letterScore => fold(
    0,
    (sum, tile) => sum + tile.points * tile._factor(MultiplierType.letter),
  );

  int get wordFactor =>
      fold(1, (factor, tile) => factor * tile._factor(MultiplierType.word));

  /// As it should be looked up in a dictionary.
  String get text => map((tile) => tile.letter).join().toLowerCase();
}

extension on WordTile {
  int _factor(MultiplierType type) =>
      multiplier.type == type ? multiplier.value : 1;
}
