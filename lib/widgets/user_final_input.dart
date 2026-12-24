import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';
import '../models/player.dart';
import 'cursor.dart';
import 'scrabble_tile.dart';

class UserFinalInput extends StatelessWidget {
  const UserFinalInput(
    this.player, {
    super.key,
    required this.tiles,
    required this.hasFocus,
    required this.onTap,
  });

  static const maxTiles = 7;

  final Player player;
  final List<String> tiles;
  final bool hasFocus;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = ScrabbleHelper.playerColors[player.number]!;
    final borderColor = hasFocus ? color : Colors.white;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      color: ScrabbleHelper.dirtyWhite,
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
                style: ScrabbleHelper.textStyle.copyWith(color: color),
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
                          const Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: Text(
                              'Wprowadź niewykorzystane płytki',
                              style: TextStyle(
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
                                points: ScrabbleHelper.letters[tile]!,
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
