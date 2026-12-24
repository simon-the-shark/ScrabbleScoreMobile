import 'language.dart';
import 'player.dart';

/// A row of the `games` table.
class SavedGame {
  SavedGame.fromRow(Map<String, Object?> row)
    : id = row['id'] as int,
      language = Language.byCode(row['language'] as String?) ?? Language.pl,
      names = [for (var i = 1; i <= 4; i++) ?row['player${i}Name'] as String?],
      points = [for (var i = 1; i <= 4; i++) row['player$i'] as int? ?? 0],
      finished = row['finished'] == 1,
      date = DateTime.fromMillisecondsSinceEpoch(row['date'] as int? ?? 0),
      sessionCode = row['sessionCode'] as String?;

  final int id;
  final Language language;
  final List<String> names;
  final List<int> points;
  final bool finished;
  final DateTime date;

  /// Set when the game is shared with other phones.
  final String? sessionCode;

  List<Player> get ranking => Player.ranking(names, points);

  /// E.g. "Ola 24 · Ala 10", breaking lines only between players.
  String get summary =>
      ranking.map((player) => '${player.name} ${player.points}').join(' · ');

  static Map<String, Object?> toRow({
    required Language language,
    required List<String> names,
    required List<int> points,
    required bool finished,
    required String? sessionCode,
  }) => {
    'language': language.code,
    for (var i = 0; i < 4; i++) ...{
      'player${i + 1}': i < points.length ? points[i] : 0,
      'player${i + 1}Name': i < names.length ? names[i] : null,
    },
    'finished': finished ? 1 : 0,
    'date': DateTime.now().millisecondsSinceEpoch,
    'sessionCode': sessionCode,
  };
}
