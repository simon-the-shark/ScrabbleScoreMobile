import 'package:material_ui/material_ui.dart';

class ScrabbleHelper {
  static const dirtyWhite = Color.fromRGBO(232, 228, 201, 1);
  static const letters = {
    'A': 1, 'Ą': 5, 'B': 3, 'C': 2, 'Ć': 6, 'D': 2, 'E': 1, 'Ę': 5, //
    'F': 5, 'G': 3, 'H': 3, 'I': 1, 'J': 3, 'K': 2, 'L': 2, 'Ł': 3,
    'M': 2, 'N': 1, 'Ń': 7, 'O': 1, 'Ó': 5, 'P': 2, 'R': 1, 'S': 1,
    'Ś': 5, 'T': 2, 'U': 3, 'W': 1, 'Y': 2, 'Z': 1, 'Ź': 9, 'Ż': 5,
    ' ': 0,
  };
  static const playerColors = {
    1: Colors.green,
    2: Colors.orange,
    3: Colors.blue,
    4: Colors.pink,
  };
  static final darkGreen = Colors.green.shade900;
  static final textStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: darkGreen,
  );

  /// In [word] a blank is written as three elements: "(", letter, ")".
  static int calculateScoreWithLetterMultipliers(
    List<String> word,
    Map<int, Multiplier> multipliers,
  ) {
    var score = 0;
    for (var i = 0; i < word.length; i++) {
      if (i > 0 && word[i - 1] == '(') continue;
      final multiplier = multipliers[i] ?? Multiplier.none;
      final factor = multiplier.type == MultiplierType.letter
          ? multiplier.value
          : 1;
      score += (letters[word[i]] ?? 0) * factor;
    }
    return score;
  }

  /// [word] as it should be looked up in a dictionary.
  static String plainWord(List<String> word) =>
      word.where(letters.containsKey).join().toLowerCase();

  /// Everybody loses the value of their unused tiles, and whoever has none
  /// left gains the value of all the others'.
  static List<int> finalAdjustments(List<List<String>> unusedTiles) {
    final values = [
      for (final tiles in unusedTiles)
        tiles.fold(0, (sum, tile) => sum + (letters[tile] ?? 0)),
    ];
    final total = values.fold(0, (sum, value) => sum + value);
    return [
      for (var i = 0; i < unusedTiles.length; i++)
        unusedTiles[i].isEmpty ? total : -values[i],
    ];
  }
}

enum MultiplierType { letter, word, none }

enum Multiplier {
  none('Brak premii', 1, MultiplierType.none, ScrabbleHelper.dirtyWhite),
  x2Letter(
    'Podwójna premia literowa',
    2,
    MultiplierType.letter,
    Color(0xFF90CAF9),
  ),
  x3Letter(
    'Potrójna premia literowa',
    3,
    MultiplierType.letter,
    Color(0xFF42A5F5),
  ),
  x2Word('Podwójna premia słowna', 2, MultiplierType.word, Color(0xFFFFCDD2)),
  x3Word('Potrójna premia słowna', 3, MultiplierType.word, Color(0xFFE57373));

  const Multiplier(this.label, this.value, this.type, this.color);

  final String label;
  final int value;
  final MultiplierType type;
  final Color color;
}
