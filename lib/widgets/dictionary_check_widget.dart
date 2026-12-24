import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/scrabble_dictionary.dart';
import 'progress_chip.dart';

class DictionaryCheckWidget extends StatelessWidget {
  const DictionaryCheckWidget(this.word, {super.key});

  final String word;

  @override
  Widget build(BuildContext context) {
    final dictionary = context.watch<ScrabbleDictionary>();
    if (!dictionary.isReady) return const _LoadingChip('Ładowanie słownika');
    return GestureDetector(
      onTap: () => launchUrl(
        Uri.https('sjp.pl', '/$word'),
        mode: LaunchMode.externalApplication,
      ),
      child: _Check(word, key: ValueKey((word, dictionary.source))),
    );
  }
}

/// Asks the dictionary once per key.
class _Check extends StatefulWidget {
  const _Check(this.word, {super.key});

  final String word;

  @override
  State<_Check> createState() => _CheckState();
}

class _CheckState extends State<_Check> {
  late final _approved = context.read<ScrabbleDictionary>().isApproved(
    widget.word,
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _approved,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const _ResultChip('Błąd słownika', Icons.warning, _red);
        }
        return switch (snapshot.data) {
          null => const _LoadingChip('Sprawdzanie w słowniku'),
          true => const _ResultChip('Słowo dozwolone', Icons.check, _green),
          false => const _ResultChip('Słowo niedozwolone', Icons.close, _red),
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
