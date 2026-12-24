import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/word_tile.dart';
import '../styles.dart';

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
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      constraints: const BoxConstraints(minWidth: 340),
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
                contentPadding: const EdgeInsets.only(left: 10, right: 18),
                horizontalTitleGap: 0,
                title: Text(l10n.multiplier(multiplier)),
                secondary: _Swatch(multiplier),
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

/// Looks like a tile with the [multiplier].
class _Swatch extends StatelessWidget {
  const _Swatch(this.multiplier);

  final Multiplier multiplier;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 28,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Styles.multiplierColor(multiplier),
          borderRadius: BorderRadius.circular(4),
        ),
        child: multiplier == Multiplier.none
            ? null
            : Center(
                child: MediaQuery.withNoTextScaling(
                  child: Text(
                    '×${multiplier.value}',
                    style: Styles.tileText.copyWith(fontSize: 14),
                  ),
                ),
              ),
      ),
    );
  }
}
