import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';

/// Cream card with a colored circle, used wherever players are listed.
class PlayerCard extends StatelessWidget {
  const PlayerCard({
    super.key,
    required this.number,
    required this.title,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final int number;
  final Widget title;

  /// Player's number by default.
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = ScrabbleHelper.playerColors[number]!;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      color: ScrabbleHelper.dirtyWhite,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        onTap: onTap,
        minTileHeight: 72,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
          child:
              leading ??
              Text(
                '$number',
                style: ScrabbleHelper.textStyle.copyWith(color: color),
              ),
        ),
        title: title,
        trailing: trailing,
      ),
    );
  }
}
