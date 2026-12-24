import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../providers/scrabble_dictionary.dart';
import 'dictionary_sources_info_popup.dart';
import 'download_dialog.dart';

/// Settings of the dictionary of a [language]. Needs [ScrabbleDictionary] to be
/// ready.
class DictionarySourcePicker extends StatelessWidget {
  const DictionarySourcePicker(this.language, {super.key, this.rememberHint});

  final Language language;
  final String? rememberHint;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dictionary = context.watch<ScrabbleDictionary>();
    final isDownloaded = dictionary.isDownloaded(language);
    final textTheme = Theme.of(context).textTheme;

    Widget option(DictionarySource source, String label) => RadioListTile(
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 0,
      value: source,
      title: Text(label, style: textTheme.titleMedium),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RadioGroup<DictionarySource>(
          groupValue: dictionary.sourceOf(language),
          onChanged: (source) => dictionary.setSource(language, source!),
          child: Column(
            children: [
              option(DictionarySource.remote, l10n.dictionaryOnline),
              if (isDownloaded)
                option(DictionarySource.local, l10n.dictionaryDownloaded)
              else
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  // As wide as the radio buttons.
                  leading: const SizedBox(
                    width: 40,
                    child: Icon(Icons.cloud_download),
                  ),
                  horizontalTitleGap: 0,
                  iconColor: Colors.teal.shade700,
                  title: Text(l10n.dictionaryDownload),
                  titleTextStyle: textTheme.titleMedium,
                  onTap: () => showDialog<void>(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => DownloadDialog(language),
                  ),
                ),
              option(DictionarySource.none, l10n.dictionaryOff),
            ],
          ),
        ),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const SizedBox(width: 9),
            Text(l10n.notSureWhich),
            TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => DictionarySourcesInfoPopup(language),
              ),
              child: Text(
                l10n.learnMore,
                style: const TextStyle(decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          horizontalTitleGap: 0,
          controlAffinity: ListTileControlAffinity.leading,
          value: dictionary.isRemembered(language),
          onChanged: (value) => dictionary.setRemembered(language, value!),
          title: Text(l10n.rememberChoice, style: textTheme.titleMedium),
          subtitle: rememberHint == null ? null : Text(rememberHint!),
        ),
      ],
    );
  }
}
