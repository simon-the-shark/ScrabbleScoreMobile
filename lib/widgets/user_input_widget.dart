import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'player_card.dart';

class UserInputWidget extends StatelessWidget {
  const UserInputWidget(
    this.number,
    this.controller, {
    super.key,
    this.onDelete,
  });

  final int number;
  final TextEditingController controller;

  /// Null if the player is required.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return PlayerCard(
      number: number,
      title: TextField(
        controller: controller,
        textCapitalization: TextCapitalization.words,
        maxLength: 40,
        decoration: InputDecoration(
          labelText: context.l10n.playerNameLabel(number),
          counterText: '',
        ),
      ),
      trailing: onDelete == null
          ? null
          : IconButton(
              icon: const Icon(Icons.close),
              iconSize: 20,
              onPressed: onDelete,
            ),
    );
  }
}
