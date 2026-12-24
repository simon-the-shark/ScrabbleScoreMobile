import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';
import '../models/player.dart';
import 'player_card.dart';

class UserWidget extends StatelessWidget {
  const UserWidget(this.player, {super.key, this.onTap});

  final Player player;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PlayerCard(
      number: player.number,
      onTap: onTap,
      title: Text(player.name),
      trailing: Text(
        '${player.points}',
        style: ScrabbleHelper.textStyle.copyWith(
          color: ScrabbleHelper.playerColors[player.number],
          fontSize: 30,
        ),
      ),
    );
  }
}
