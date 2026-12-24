import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';

/// Pops with the chosen [Multiplier].
class MultipliersDialog extends StatefulWidget {
  const MultipliersDialog(this.letter, this.initial, {super.key});

  final String letter;
  final Multiplier initial;

  @override
  State<MultipliersDialog> createState() => _MultipliersDialogState();
}

class _MultipliersDialogState extends State<MultipliersDialog> {
  late var _selected = widget.initial;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Premia pod płytką ${widget.letter}'),
      contentPadding: const EdgeInsets.symmetric(vertical: 16),
      scrollable: true,
      content: RadioGroup<Multiplier>(
        groupValue: _selected,
        onChanged: (value) => setState(() => _selected = value!),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final multiplier in Multiplier.values)
              RadioListTile(value: multiplier, title: Text(multiplier.label)),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Anuluj'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_selected),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
