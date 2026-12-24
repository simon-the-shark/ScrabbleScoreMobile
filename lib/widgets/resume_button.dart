import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/db_helper.dart';
import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../providers/game.dart';
import '../providers/games.dart';
import '../screens/game_menu_screen.dart';

/// Resumes the unfinished game or, if there are more, lets the user pick one.
class ResumeButton extends StatelessWidget {
  const ResumeButton({super.key, required this.padding});

  final EdgeInsets padding;

  Future<void> _resume(BuildContext context, List<SavedGame> games) async {
    final navigator = Navigator.of(context);
    final currentGame = context.read<Game>();
    final game = games.length == 1
        ? games.single
        : await showModalBottomSheet<SavedGame>(
            context: context,
            showDragHandle: true,
            builder: (_) => _UnfinishedGames(games),
          );
    if (game == null) return;
    currentGame.loadGame(game);
    navigator.pushNamed(GameMenuScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    // Every saved change may change what can be resumed.
    context.watch<Game>();
    context.watch<Games>();
    return FutureBuilder(
      future: DatabaseHelper.fetchUnfinished(),
      builder: (context, snapshot) {
        final games = snapshot.data ?? [];
        return FilledButton.icon(
          icon: const Icon(Icons.play_arrow),
          label: Text(
            games.length > 1
                ? context.l10n.resumeGameCount(games.length)
                : context.l10n.resumeGame,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: Colors.purple,
            padding: padding,
          ),
          onPressed: games.isEmpty ? null : () => _resume(context, games),
        );
      },
    );
  }
}

/// Pops with the chosen [SavedGame].
class _UnfinishedGames extends StatelessWidget {
  const _UnfinishedGames(this.games);

  final List<SavedGame> games;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.l10n.unfinishedGames,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final game in games)
                  ListTile(
                    leading: const Icon(
                      Icons.play_circle_outline,
                      color: Colors.purple,
                      size: 40,
                    ),
                    title: Text(game.summary),
                    subtitle: Text(
                      [
                        context.l10n.dateTime(game.date),
                        game.language.nativeName,
                        if (game.sessionCode != null) context.l10n.sharedGame,
                      ].join(' · '),
                    ),
                    onTap: () => Navigator.of(context).pop(game),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
