import 'package:material_ui/material_ui.dart';

import '../models/word_tile.dart';
import '../styles.dart';

class ScrabbleTile extends StatelessWidget {
  const ScrabbleTile({
    super.key,
    required this.letter,
    required this.points,
    this.multiplier = Multiplier.none,
    this.onTap,
    this.sideSize = 60,
    this.fontSize = 18,
    this.smallFontSize = 15,
  });

  final String letter;
  final int points;
  final Multiplier multiplier;
  final VoidCallback? onTap;
  final double sideSize;
  final double fontSize;
  final double smallFontSize;

  @override
  Widget build(BuildContext context) {
    final style = Styles.tileText;
    return GestureDetector(
      onTap: onTap,
      child: SizedBox.square(
        dimension: sideSize,
        child: Card(
          color: Styles.multiplierColor(multiplier),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          // The tile has a fixed size, so has the text.
          child: MediaQuery.withNoTextScaling(
            child: Stack(
              children: [
                Positioned(
                  bottom: 1,
                  right: 3,
                  child: Text(
                    '$points',
                    style: style.copyWith(fontSize: smallFontSize, height: 1.2),
                  ),
                ),
                if (multiplier.type == MultiplierType.letter)
                  Positioned(
                    bottom: 1,
                    left: 3,
                    child: Text(
                      'x${multiplier.value}',
                      style: style.copyWith(fontSize: 11),
                    ),
                  ),
                Center(
                  child: Text(
                    letter,
                    style: style.copyWith(fontSize: fontSize),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
