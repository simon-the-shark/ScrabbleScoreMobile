import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../providers/game.dart';
import '../providers/scrabble_dictionary.dart';
import '../widgets/dictionary_source_picker.dart';
import '../widgets/fill_scroll_view.dart';
import 'game_menu_screen.dart';

/// The last step before a new game, unless the user has made it remember the
/// choice.
class DictionaryScreen extends StatelessWidget {
  const DictionaryScreen(this.language, this.names, {super.key});

  static const routeName = '/dictionary-source';

  final Language language;

  /// Of the players.
  final List<String> names;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.dictionarySource)),
      body: !context.watch<ScrabbleDictionary>().isReady
          ? const Center(child: CircularProgressIndicator())
          : FillScrollView(
              padding: const EdgeInsets.all(20),
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.chooseDictionary,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 15),
                    DictionarySourcePicker(
                      language,
                      rememberHint: l10n.changeLater,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: FilledButton(
                    onPressed: () {
                      context.read<Game>().startNewGame(language, names);
                      Navigator.of(context)
                          .pushReplacementNamed(GameMenuScreen.routeName);
                    },
                    child: Text(l10n.startGame),
                  ),
                ),
              ],
            ),
    );
  }
}
