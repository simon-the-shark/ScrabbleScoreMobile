import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/scrabble_helper.dart';
import '../models/player.dart';
import '../models/saved_game.dart';
import '../providers/game.dart';
import '../widgets/podium_box.dart';

/// Results of the current game or of the [SavedGame] it is opened with.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  static const routeName = '/results';

  Widget _column(double height, int place, [Player? player]) {
    final style = ScrabbleHelper.textStyle.copyWith(
      color: ScrabbleHelper.playerColors[player?.number],
    );
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (player != null) ...[
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(player.name, style: style),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${player.points}',
                style: style.copyWith(fontSize: 35),
              ),
            ),
          ],
          PodiumBox(height, place),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final saved = ModalRoute.of(context)!.settings.arguments as SavedGame?;
    final game = context.watch<Game>();
    final players = saved?.ranking ?? game.players;
    final id = saved?.id ?? game.dbId;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Wyniki'), leading: const CloseButton()),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Names and points need some room above the podium.
            final height = (constraints.maxHeight - 90).clamp(
              0.0,
              constraints.maxWidth,
            );
            return Stack(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (id != null)
                          Text('#$id', style: textTheme.headlineMedium),
                        Text(
                          DateFormat.yMMMd('pl_PL')
                              .format(saved?.date ?? DateTime.now()),
                          style: textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _column(height, 2, players[1]),
                          _column(height, 1, players[0]),
                          _column(height, 3, players.elementAtOrNull(2)),
                          if (players.length > 3)
                            _column(height, 4, players[3]),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
