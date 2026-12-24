import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/scrabble_dictionary.dart';

/// Asks for a confirmation and downloads the offline dictionary.
class DownloadDialog extends StatefulWidget {
  const DownloadDialog({super.key});

  @override
  State<DownloadDialog> createState() => _DownloadDialogState();
}

class _DownloadDialogState extends State<DownloadDialog> {
  /// Null when not downloading.
  double? _progress;
  bool _failed = false;

  Future<void> _download() async {
    final navigator = Navigator.of(context);
    setState(() {
      _progress = 0;
      _failed = false;
    });
    try {
      await context.read<ScrabbleDictionary>().download((progress) {
        if (mounted) setState(() => _progress = progress);
      });
      if (mounted) navigator.pop();
    } on Exception catch (error) {
      debugPrint('Dictionary download failed: $error');
      if (!mounted) return;
      setState(() {
        _progress = null;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _progress;
    if (progress != null) {
      final unpacking = progress >= 100;
      return PopScope(
        canPop: false,
        child: AlertDialog(
          title: Text(unpacking ? 'Odpakowywanie' : 'Pobieranie'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LinearProgressIndicator(
                value: unpacking ? null : progress / 100,
                minHeight: 6,
              ),
              if (!unpacking) ...[
                const SizedBox(height: 20),
                Text(
                  '${progress.toStringAsFixed(0)} %',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 20),
                Text(
                  'W przypadku zamknięcia aplikacji, postęp pobierania zostanie utracony',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      );
    }
    const bold = TextStyle(fontWeight: FontWeight.bold);
    return AlertDialog(
      title: const Text('Pobieranie słownika'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_failed)
            Text(
              'Nie udało się pobrać słownika. Sprawdź połączenie i wolne miejsce.\n',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Do pobrania: '),
                TextSpan(text: '45,6 MB\n', style: bold),
                TextSpan(text: 'Po wypakowaniu: ~'),
                TextSpan(text: '135 MB\n', style: bold),
                TextSpan(text: 'Wymagana wolna pamięć: ~'),
                TextSpan(text: '180 MB', style: bold),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Anuluj'),
        ),
        TextButton(onPressed: _download, child: const Text('Pobierz')),
      ],
    );
  }
}
