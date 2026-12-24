import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/scrabble_helper.dart';
import '../providers/game.dart';
import '../widgets/dialogs.dart';
import '../widgets/fill_scroll_view.dart';
import '../widgets/scrabble_keyboard.dart';
import '../widgets/user_final_input.dart';

class FinalScreen extends StatefulWidget {
  const FinalScreen({super.key});

  static const routeName = '/final';

  @override
  State<FinalScreen> createState() => _FinalScreenState();
}

class _FinalScreenState extends State<FinalScreen> {
  /// Unused tiles by player number.
  final Map<int, List<String>> _tiles = {1: [], 2: [], 3: [], 4: []};

  /// Number of the player whose tiles are being entered.
  int? _focused;
  bool _saving = false;

  void _add(String tile) {
    final tiles = _tiles[_focused]!;
    if (tiles.length >= UserFinalInput.maxTiles ||
        !ScrabbleHelper.letters.containsKey(tile)) {
      return;
    }
    setState(() => tiles.add(tile));
  }

  void _focusNext() {
    final numbers = [
      for (final player in context.read<Game>().players) player.number,
    ];
    final next = numbers.indexOf(_focused!) + 1;
    setState(() => _focused = numbers.elementAtOrNull(next));
  }

  /// The results are opened by the game screen underneath, as they show up on
  /// every phone taking part in the game.
  Future<void> _finish() async {
    setState(() => _saving = true);
    await tryGameAction(context, () => context.read<Game>().finish(_tiles));
    if (mounted) setState(() => _saving = false);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _focused == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _focused = null);
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Niewykorzystane płytki')),
        body: Column(
          children: [
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => setState(() => _focused = null),
                child: FillScrollView(
                  children: [
                    Column(
                      children: [
                        for (final player in context.watch<Game>().players)
                          UserFinalInput(
                            player,
                            tiles: _tiles[player.number]!,
                            hasFocus: _focused == player.number,
                            onTap: () =>
                                setState(() => _focused = player.number),
                          ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: FilledButton(
                        onPressed: _saving ? null : _finish,
                        child: const Text('Zobacz wyniki'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_focused != null)
              ScrabbleKeyboard(
                onLetter: _add,
                onBlank: () => _add(' '),
                onBackspace: () => setState(() {
                  final tiles = _tiles[_focused]!;
                  if (tiles.isNotEmpty) tiles.removeLast();
                }),
                onEnter: _focusNext,
              ),
          ],
        ),
      ),
    );
  }
}
