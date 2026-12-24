import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/word_tile.dart';

/// Pops with the chosen [Multiplier].
class MultipliersDialog extends StatefulWidget {
  const MultipliersDialog(this.tile, {super.key});

  final WordTile tile;

  @override
  State<MultipliersDialog> createState() => _MultipliersDialogState();
}

class _MultipliersDialogState extends State<MultipliersDialog> {
  late var _selected = widget.tile.multiplier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.multiplierTitle(widget.tile.label)),
      contentPadding: const EdgeInsets.symmetric(vertical: 16),
      scrollable: true,
      content: RadioGroup<Multiplier>(
        groupValue: _selected,
        onChanged: (value) => setState(() => _selected = value!),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final multiplier in Multiplier.values)
              RadioListTile(
                value: multiplier,
                title: Text(l10n.multiplier(multiplier)),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_selected),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
