import 'package:material_ui/material_ui.dart';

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

  static const adjectives = {
    1: 'pierwszego',
    2: 'drugiego',
    3: 'trzeciego',
    4: 'czwartego',
  };

  @override
  Widget build(BuildContext context) {
    return PlayerCard(
      number: number,
      title: TextField(
        controller: controller,
        textCapitalization: TextCapitalization.words,
        maxLength: 40,
        decoration: InputDecoration(
          labelText: 'Imię ${adjectives[number]} gracza',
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
