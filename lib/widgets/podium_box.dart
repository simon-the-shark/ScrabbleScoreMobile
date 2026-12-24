import 'package:material_ui/material_ui.dart';

import '../styles.dart';
import 'my_custom_icons_icons.dart';

class PodiumBox extends StatelessWidget {
  const PodiumBox(this.height, this.place, {super.key});

  /// Height of the whole podium.
  final double height;
  final int place;

  static const gold = Color.fromRGBO(214, 175, 54, 1);
  static const _silver = Color.fromRGBO(167, 167, 173, 1);
  static const _bronze = Color.fromRGBO(167, 112, 68, 1);
  static const _heightFactors = {1: 0.6, 2: 0.4, 3: 0.3, 4: 0.1};

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _heightFactors[place]! * height,
      width: double.infinity,
      child: Card(
        color: Styles.dirtyWhite,
        child: Padding(
          padding: EdgeInsets.all(place > 3 ? 5 : 10),
          child: FittedBox(
            child: switch (place) {
              1 => const Icon(MyCustomIcons.trophy, color: gold),
              2 => const Icon(MyCustomIcons.medal, color: _silver),
              3 => const Icon(MyCustomIcons.medal, color: _bronze),
              _ => Text(
                '$place',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black45,
                ),
              ),
            },
          ),
        ),
      ),
    );
  }
}
