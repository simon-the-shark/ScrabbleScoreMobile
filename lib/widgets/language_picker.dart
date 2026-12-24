import 'package:material_ui/material_ui.dart';

import '../models/language.dart';

class LanguagePicker extends StatelessWidget {
  const LanguagePicker({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  }) : noneLabel = null;

  /// With an additional option, which stands for null.
  const LanguagePicker.optional({
    super.key,
    required this.label,
    required String this.noneLabel,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String? noneLabel;
  final Language? value;
  final void Function(Language?) onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Language?>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        icon: const Icon(Icons.language),
      ),
      items: [
        if (noneLabel case final label?) DropdownMenuItem(child: Text(label)),
        for (final language in Language.values)
          DropdownMenuItem(value: language, child: Text(language.nativeName)),
      ],
      onChanged: onChanged,
    );
  }
}
