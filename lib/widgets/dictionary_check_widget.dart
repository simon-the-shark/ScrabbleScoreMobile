import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../providers/scrabble_dictionary.dart';
import 'progress_chip.dart';

class DictionaryCheckWidget extends StatelessWidget {
  const DictionaryCheckWidget(this.language, this.word, {super.key});

  final Language language;
  final String word;

  /// Wiktionary finds words also when their accents are missing.
  Uri get _definitionUrl => switch (language) {
    Language.pl => Uri.https('sjp.pl', '/$word'),
    _ => Uri.https(
      '${language == Language.nb ? 'no' : language.code}.wiktionary.org',
      '/w/index.php',
      {'search': word},
    ),
  };

  @override
  Widget build(BuildContext context) {
    final dictionary = context.watch<ScrabbleDictionary>();
    if (!dictionary.isReady) {
      return _LoadingChip(context.l10n.dictionaryLoading);
    }
    return GestureDetector(
      onTap: () =>
          launchUrl(_definitionUrl, mode: LaunchMode.externalApplication),
      child: _Check(
        language,
        word,
        key: ValueKey((language, word, dictionary.sourceOf(language))),
      ),
    );
  }
}

/// Asks the dictionary once per key.
class _Check extends StatefulWidget {
  const _Check(this.language, this.word, {super.key});

  final Language language;
  final String word;

  @override
  State<_Check> createState() => _CheckState();
}

class _CheckState extends State<_Check> {
  late final _approved = context.read<ScrabbleDictionary>().isApproved(
    widget.language,
    widget.word,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FutureBuilder(
      future: _approved,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _ResultChip(l10n.dictionaryError, Icons.warning, _red);
        }
        return switch (snapshot.data) {
          null => _LoadingChip(l10n.dictionaryChecking),
          true => _ResultChip(l10n.wordFound, Icons.check, _green),
          false => _ResultChip(l10n.wordMissing, Icons.close, _red),
        };
      },
    );
  }
}

const _red = Color.fromRGBO(217, 83, 79, 1);
const _green = Color.fromRGBO(92, 184, 92, 1);

class _LoadingChip extends StatelessWidget {
  const _LoadingChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) =>
      ProgressChip(label, color: const Color.fromRGBO(240, 173, 78, 1));
}

class _ResultChip extends StatelessWidget {
  const _ResultChip(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: color,
      side: BorderSide.none,
      label: Text(label, style: const TextStyle(color: Colors.white)),
      avatar: Icon(icon, color: Colors.white),
    );
  }
}
