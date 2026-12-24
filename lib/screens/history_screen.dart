import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../providers/games.dart';
import '../styles.dart';
import '../widgets/dialogs.dart';
import '../widgets/my_custom_icons_icons.dart';
import '../widgets/podium_box.dart';
import 'game_menu_screen.dart';
import 'result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  static const routeName = '/history';

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  /// Ids of games selected to be deleted.
  Set<int> _selected = {};
  late final Future<void> _fetched;

  @override
  void initState() {
    super.initState();
    _fetched = context.read<Games>().fetch();
  }

  void _toggle(int id) => setState(() {
    if (!_selected.remove(id)) _selected.add(id);
  });

  Future<void> _delete() async {
    final l10n = context.l10n;
    final confirmed = await confirm(
      context,
      title: l10n.deleteTitle(_selected.length),
      content: l10n.deleteContent,
      yes: l10n.delete,
      no: l10n.cancel,
    );
    if (!confirmed || !mounted) return;
    await context.read<Games>().delete(_selected);
    if (mounted) setState(() => _selected = {});
  }

  void _open(SavedGame game) => Navigator.of(context).pushNamed(
    game.finished ? ResultScreen.routeName : GameMenuScreen.routeName,
    arguments: game,
  );

  /// The winner stands out; lines break only between players.
  Widget _buildScores(SavedGame game) => Wrap(
    spacing: 12,
    children: [
      for (final (i, player) in game.ranking.indexed)
        Text(
          '${player.name} ${player.points}',
          style: i == 0 && game.finished
              ? const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                )
              : null,
        ),
    ],
  );

  Widget _buildGame(SavedGame game, int idLength) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      clipBehavior: Clip.antiAlias,
      color: _selected.contains(game.id)
          ? Colors.teal.shade100
          : Styles.dirtyWhite,
      child: ListTile(
        onTap: () => _selected.isEmpty ? _open(game) : _toggle(game.id),
        onLongPress: () => _toggle(game.id),
        leading: Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black54),
          ),
          child: FittedBox(
            child: Text(
              '#${'${game.id}'.padLeft(idLength, '0')}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),
        ),
        title: Text(
          context.l10n.date(game.date),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: _buildScores(game),
        trailing: game.finished
            ? const Icon(MyCustomIcons.trophy, color: PodiumBox.gold, size: 28)
            : const Icon(
                Icons.play_circle_outline,
                color: Colors.purple,
                size: 32,
              ),
      ),
    );
  }

  Widget _buildList(List<SavedGame> games) {
    final theme = Theme.of(context);
    if (games.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              const Icon(
                MyCustomIcons.trophy,
                size: 72,
                color: Color(0xFFCFC9A5),
              ),
              Text(
                context.l10n.historyEmpty,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      );
    }
    final idLength = games
        .map((game) => '${game.id}'.length)
        .reduce((a, b) => a > b ? a : b);
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 11),
      children: [for (final game in games) _buildGame(game, idLength)],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.historyTitle),
        leading: _selected.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => setState(() => _selected = {}),
              ),
        actions: [
          if (_selected.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: context.l10n.delete,
              onPressed: _delete,
            ),
        ],
      ),
      body: FutureBuilder(
        future: _fetched,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                context.l10n.historyError,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            );
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          return _buildList(context.watch<Games>().games ?? []);
        },
      ),
    );
  }
}
