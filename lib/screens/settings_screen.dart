import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/scrabble_dictionary.dart';
import '../providers/settings.dart';
import '../widgets/dictionary_source_picker.dart';
import '../widgets/fill_scroll_view.dart';
import '../widgets/language_picker.dart';

/// Everything is saved right away.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = context.watch<Settings>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: !context.watch<ScrabbleDictionary>().isReady
          ? const Center(child: CircularProgressIndicator())
          : FillScrollView(
              padding: const EdgeInsets.all(20),
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LanguagePicker.optional(
                      label: l10n.appLanguage,
                      noneLabel: l10n.systemLanguage,
                      value: settings.appLanguage,
                      onChanged: settings.setAppLanguage,
                    ),
                    const SizedBox(height: 10),
                    LanguagePicker(
                      label: l10n.gameLanguage,
                      value: settings.gameLanguage,
                      onChanged: (value) => settings.setGameLanguage(value!),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      l10n.dictionary,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    DictionarySourcePicker(settings.gameLanguage),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.done),
                  ),
                ),
              ],
            ),
    );
  }
}
