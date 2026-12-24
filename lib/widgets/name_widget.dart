import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';
import 'logo.dart';
import 'scrabble_tile.dart';

class NameWidget extends StatelessWidget {
  const NameWidget({super.key});

  static const _logoSize = 60;

  /// The logo is the first letter.
  static const _afterLogo = 'CRABBLE';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tileSize = min(
          (constraints.maxWidth - _logoSize) / _afterLogo.length - 3,
          50.0,
        );
        List<Widget> tiles(String text) => [
          for (final letter in text.split(''))
            ScrabbleTile(
              letter: letter,
              points: ScrabbleHelper.letters[letter]!,
              sideSize: tileSize,
              fontSize: tileSize * 0.34,
              smallFontSize: tileSize * 0.25,
            ),
        ];
        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [const Logo(), ...tiles(_afterLogo)],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: tiles('SCORE'),
            ),
          ],
        );
      },
    );
  }
}
