import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../models/player.dart';
import '../styles.dart';
import 'cursor.dart';
import 'scrabble_tile.dart';

class UserFinalInput extends StatelessWidget {
  const UserFinalInput(
    this.player, {
    super.key,
    required this.language,
    required this.tiles,
    required this.hasFocus,
    required this.onTap,
  });

  static const maxTiles = 7;

  final Player player;
  final Language language;
  final List<String> tiles;
  final bool hasFocus;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Styles.playerColors[player.number]!;
    final borderColor = hasFocus ? color : Colors.white;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      color: Styles.dirtyWhite,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                player.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Styles.tileText.copyWith(color: color),
              ),
              const SizedBox(height: 8),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = min(constraints.maxWidth, 60.0 * maxTiles);
                  final tileSize = (width - 3) / maxTiles;
                  return Container(
                    width: width,
                    height: tileSize + 2,
                    decoration: BoxDecoration(
                      color: tiles.isEmpty ? null : Colors.white,
                      border: tiles.isEmpty
                          ? Border(bottom: BorderSide(color: borderColor))
                          : Border.all(color: borderColor),
                    ),
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        if (tiles.isEmpty)
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              context.l10n.enterUnusedTiles,
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        Row(
                          children: [
                            for (final tile in tiles)
                              ScrabbleTile(
                                letter: tile,
                                points: language.pointsOf(tile),
                                sideSize: tileSize,
                                fontSize: 15,
                                smallFontSize: 11,
                              ),
                            if (hasFocus && tiles.length < maxTiles)
                              Cursor(
                                key: ValueKey(tiles.length),
                                color: color,
                                height: tileSize - 13,
                              ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
