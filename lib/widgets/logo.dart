import 'package:material_ui/material_ui.dart';

import 'scrabble_tile.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return const RotationTransition(
      turns: AlwaysStoppedAnimation(-10 / 360),
      child: ScrabbleTile(letter: 'S', points: 1),
    );
  }
}
