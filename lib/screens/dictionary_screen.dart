import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/game.dart';
import '../providers/scrabble_dictionary.dart';
import '../widgets/dictionary_sources_info_popup.dart';
import '../widgets/download_dialog.dart';
import '../widgets/fill_scroll_view.dart';
import 'game_menu_screen.dart';

/// Opened with a list of player names it starts a new game, otherwise it works
/// as the settings screen.
class DictionaryScreen extends StatelessWidget {
  const DictionaryScreen({super.key});

  static const routeName = '/dictionary-source';

  @override
  Widget build(BuildContext context) {
    final dictionary = context.watch<ScrabbleDictionary>();
    final names = ModalRoute.of(context)!.settings.arguments as List<String>?;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Źródło słownika')),
      body: !dictionary.isReady
          ? const Center(child: CircularProgressIndicator())
          : FillScrollView(
              padding: const EdgeInsets.all(20),
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wybierz źródło słownika słów dopuszczonych do gier scrabble, literaki itd.',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 15),
                    RadioGroup<DictionarySource>(
                      groupValue: dictionary.source,
                      onChanged: (source) => dictionary.setSource(source!),
                      child: Column(
                        children: [
                          for (final source in DictionarySource.values)
                            if (source == DictionarySource.local &&
                                !dictionary.isDownloaded)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const SizedBox(
                                  width: 48,
                                  child: Icon(Icons.cloud_download),
                                ),
                                horizontalTitleGap: 0,
                                iconColor: Colors.teal.shade700,
                                title: Text(dictionary.labelOf(source)),
                                titleTextStyle: textTheme.titleMedium,
                                onTap: () => showDialog<void>(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => const DownloadDialog(),
                                ),
                              )
                            else
                              RadioListTile(
                                contentPadding: EdgeInsets.zero,
                                horizontalTitleGap: 0,
                                value: source,
                                title: Text(
                                  dictionary.labelOf(source),
                                  style: textTheme.titleMedium,
                                ),
                              ),
                        ],
                      ),
                    ),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const SizedBox(width: 15),
                        const Text('Nie wiesz który wybrać?'),
                        TextButton(
                          onPressed: () => showDialog<void>(
                            context: context,
                            builder: (_) => const DictionarySourcesInfoPopup(),
                          ),
                          child: const Text(
                            'Dowiedz się więcej',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      horizontalTitleGap: 0,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: dictionary.remembered,
                      onChanged: (value) => dictionary.setRemembered(value!),
                      title: Text(
                        'Zapamiętaj mój wybór',
                        style: textTheme.titleMedium,
                      ),
                      subtitle: names == null
                          ? null
                          : const Text('Można potem zmienić w ustawieniach'),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: FilledButton(
                    onPressed: () {
                      if (names == null) return Navigator.of(context).pop();
                      context.read<Game>().startNewGame(names);
                      Navigator.of(context)
                          .pushReplacementNamed(GameMenuScreen.routeName);
                    },
                    child: Text(
                      names == null ? 'Zapisz' : 'Rozpocznij rozgrywkę',
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
