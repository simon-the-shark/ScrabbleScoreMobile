import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';

class DictionarySourcesInfoPopup extends StatelessWidget {
  const DictionarySourcesInfoPopup(this.language, {super.key});

  final Language language;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dictionary = language.dictionary;
    return AlertDialog(
      title: Text('${l10n.dictionary}: ${language.nativeName}'),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.dictionaryInfo),
          const SizedBox(height: 5),
          Text(l10n.dictionaryUnofficial),
          const SizedBox(height: 5),
          Text(l10n.dictionaryCredits(dictionary.source, dictionary.license)),
          TextButton(
            onPressed: () => launchUrl(
              Uri.parse(dictionary.url),
              mode: LaunchMode.externalApplication,
            ),
            child: Text(l10n.openSourcePage),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
