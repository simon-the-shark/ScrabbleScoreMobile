import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/saved_game.dart';
import '../providers/game.dart';
import '../widgets/dialogs.dart';
import '../widgets/fill_scroll_view.dart';
import '../widgets/session_dialog.dart';
import '../widgets/user_widget.dart';
import 'final_screen.dart';
import 'result_screen.dart';
import 'word_screen.dart';

/// The current game or, when opened with a [SavedGame], a preview of it.
class GameMenuScreen extends StatelessWidget {
  const GameMenuScreen({super.key});

  static const routeName = '/game/menu';

  @override
  Widget build(BuildContext context) {
    final saved = ModalRoute.of(context)!.settings.arguments as SavedGame?;
    return saved == null ? const _CurrentGame() : _SavedGamePreview(saved);
  }
}

class _SavedGamePreview extends StatelessWidget {
  const _SavedGamePreview(this.game);

  final SavedGame game;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rozgrywka #${game.id}'),
        leading: const CloseButton(),
      ),
      body: FillScrollView(
        children: [
          Column(
            children: [for (final player in game.ranking) UserWidget(player)],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: FilledButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Wznów grę'),
              style: FilledButton.styleFrom(backgroundColor: Colors.purple),
              onPressed: () {
                context.read<Game>().loadGame(game);
                Navigator.of(context).pushNamedAndRemoveUntil(
                  GameMenuScreen.routeName,
                  (route) => route.isFirst,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrentGame extends StatefulWidget {
  const _CurrentGame();

  @override
  State<_CurrentGame> createState() => _CurrentGameState();
}

class _CurrentGameState extends State<_CurrentGame> {
  late final _game = context.read<Game>();
  late final AppLifecycleListener _lifecycle;
  bool _showingResults = false;

  @override
  void initState() {
    super.initState();
    _game.addListener(_showResultsWhenFinished);
    _lifecycle = AppLifecycleListener(onResume: _game.refreshConnection);
  }

  @override
  void dispose() {
    _game.removeListener(_showResultsWhenFinished);
    _lifecycle.dispose();
    super.dispose();
  }

  /// The game may be finished from any phone and with any screen on top.
  void _showResultsWhenFinished() {
    if (!_game.finished || _showingResults) return;
    _showingResults = true;
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(ResultScreen.routeName, (route) => route.isFirst);
  }

  Future<void> _askToLeave() async {
    final navigator = Navigator.of(context);
    final leave = await confirm(
      context,
      title: 'Przerwać rozgrywkę?',
      content: 'Czy chcesz wyjść? Wyjście oznacza przerwanie rozgrywki, lecz można ją następnie wznowić.',
      yes: 'Wyjdź',
      no: 'Gramy dalej!',
    );
    if (!leave || !mounted) return;
    _game.close();
    navigator.pop();
  }

  Future<void> _undo() async {
    final move = _game.lastMove;
    if (move == null) return;
    final confirmed = await confirm(
      context,
      title: 'Cofnięcie ruchu',
      content:
          'Czy chcesz cofnąć ostatni ruch?\n\n${_game.nameOf(move.player)}: ${move.description}',
      yes: 'Cofnij',
    );
    if (confirmed && mounted) {
      await tryGameAction(context, () => _game.undoMove(move));
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = context.watch<Game>();
    final lastMove = game.lastMove;
    final textTheme = Theme.of(context).textTheme;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askToLeave();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ScrabbleScore'),
          leading: const CloseButton(),
          actions: [
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                iconColor: Colors.white,
              ),
              icon: Icon(
                !game.isShared
                    ? Icons.group_add
                    : game.isConnected
                    ? Icons.cloud_done
                    : Icons.cloud_off,
              ),
              label: Text(game.sessionCode ?? 'Udostępnij'),
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const ShareGameDialog(),
              ),
            ),
          ],
        ),
        body: FillScrollView(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  child: Text(
                    'Wybierz gracza, aby doliczyć punkty',
                    style: textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
                for (final player in game.players)
                  UserWidget(
                    player,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        fullscreenDialog: true,
                        settings: const RouteSettings(
                          name: WordScreen.routeName,
                        ),
                        builder: (_) => WordScreen(player.number),
                      ),
                    ),
                  ),
                if (lastMove != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 8,
                    ),
                    child: Text(
                      'Ostatni ruch: ${game.nameOf(lastMove.player)} ${lastMove.description}',
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 5,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.yellow.shade300,
                        foregroundColor: Colors.black87,
                      ),
                      onPressed: lastMove == null ? null : _undo,
                      child: const Text('Cofnij ruch'),
                    ),
                    FilledButton(
                      onPressed: () =>
                          Navigator.of(context)
                              .pushNamed(FinalScreen.routeName),
                      child: const Text('Zakończ rozgrywkę'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
