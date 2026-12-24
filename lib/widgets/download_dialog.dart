import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../providers/scrabble_dictionary.dart';

/// Asks for a confirmation and downloads the offline dictionary.
class DownloadDialog extends StatefulWidget {
  const DownloadDialog(this.language, {super.key});

  final Language language;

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
      await context.read<ScrabbleDictionary>().download(widget.language, (
        progress,
      ) {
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
    final l10n = context.l10n;
    final progress = _progress;
    if (progress != null) {
      final unpacking = progress >= 100;
      return PopScope(
        canPop: false,
        child: AlertDialog(
          title: Text(unpacking ? l10n.unpacking : l10n.downloading),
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
                  l10n.downloadWarning,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      );
    }
    final DictionaryInfo(:zippedMb, :unpackedMb) = widget.language.dictionary;
    const bold = TextStyle(fontWeight: FontWeight.bold);
    return AlertDialog(
      title: Text(l10n.downloadTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_failed)
            Text(
              '${l10n.downloadFailed}\n',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: l10n.downloadSize),
                TextSpan(text: '${l10n.megabytes(zippedMb)}\n', style: bold),
                TextSpan(text: l10n.unpackedSize),
                TextSpan(text: '${l10n.megabytes(unpackedMb)}\n', style: bold),
                TextSpan(text: l10n.requiredSpace),
                TextSpan(
                  text: l10n.megabytes((zippedMb + unpackedMb).ceil()),
                  style: bold,
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(onPressed: _download, child: Text(l10n.download)),
      ],
    );
  }
}
