import 'package:material_ui/material_ui.dart';

import '../models/player.dart';
import '../styles.dart';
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
        style: Styles.tileText.copyWith(
          color: Styles.playerColors[player.number],
          fontSize: 30,
        ),
      ),
    );
  }
}
