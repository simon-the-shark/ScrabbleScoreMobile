import 'package:material_ui/material_ui.dart';

import 'models/word_tile.dart';

abstract final class Styles {
  static const dirtyWhite = Color.fromRGBO(232, 228, 201, 1);
  static final darkGreen = Colors.green.shade900;

  /// By player number. Dark enough to be readable on [dirtyWhite].
  static const playerColors = {
    1: Color(0xFF2E7D32),
    2: Color(0xFFB34700),
    3: Color(0xFF1565C0),
    4: Color(0xFFC2185B),
  };

  static final tileText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: darkGreen,
  );

  static Color multiplierColor(Multiplier multiplier) => switch (multiplier) {
    Multiplier.none => dirtyWhite,
    Multiplier.x2Letter => const Color(0xFF90CAF9),
    Multiplier.x3Letter => const Color(0xFF64B5F6),
    Multiplier.x2Word => const Color(0xFFFFCDD2),
    Multiplier.x3Word => const Color(0xFFEF9A9A),
  };
}
