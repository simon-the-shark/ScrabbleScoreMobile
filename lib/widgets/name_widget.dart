import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';
import 'logo.dart';
import 'scrabble_tile.dart';

class NameWidget extends StatelessWidget {
  const NameWidget({super.key});

  static const _logoSize = 60;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tileSize = min((constraints.maxWidth - _logoSize) / 6 - 5, 50.0);
        List<Widget> tiles(String text) => [
          for (final letter in text.split(''))
            ScrabbleTile(
              letter: letter,
              points: ScrabbleHelper.letters[letter]!,
              sideSize: tileSize,
              fontSize: 16,
              smallFontSize: 12,
            ),
        ];
        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [const Logo(), ...tiles('RABBLE')],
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
