import 'package:material_ui/material_ui.dart';

import 'models/word_tile.dart';

abstract final class Styles {
  static const dirtyWhite = Color.fromRGBO(232, 228, 201, 1);
  static final darkGreen = Colors.green.shade900;

  /// By player number.
  static const playerColors = {
    1: Colors.green,
    2: Colors.orange,
    3: Colors.blue,
    4: Colors.pink,
  };

  static final tileText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: darkGreen,
  );

  static Color multiplierColor(Multiplier multiplier) => switch (multiplier) {
    Multiplier.none => dirtyWhite,
    Multiplier.x2Letter => const Color(0xFF90CAF9),
    Multiplier.x3Letter => const Color(0xFF42A5F5),
    Multiplier.x2Word => const Color(0xFFFFCDD2),
    Multiplier.x3Word => const Color(0xFFE57373),
  };
}
