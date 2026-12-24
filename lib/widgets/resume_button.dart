import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/game.dart';
import '../providers/games.dart';
import '../screens/game_menu_screen.dart';

class ResumeButton extends StatelessWidget {
  const ResumeButton({super.key, required this.padding});

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    // Every saved change may change what can be resumed.
    context.watch<Game>();
    return FutureBuilder(
      future: context.watch<Games>().fetchLastUnfinished(),
      builder: (context, snapshot) {
        final game = snapshot.data;
        return FilledButton.icon(
          icon: const Icon(Icons.play_arrow),
          label: const Text('Wznów grę'),
          style: FilledButton.styleFrom(
            backgroundColor: Colors.purple,
            padding: padding,
          ),
          onPressed: game == null
              ? null
              : () {
                  context.read<Game>().loadGame(game);
                  Navigator.of(context).pushNamed(GameMenuScreen.routeName);
                },
        );
      },
    );
  }
}
