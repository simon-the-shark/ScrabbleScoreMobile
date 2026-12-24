import 'language.dart';
import 'move.dart';

/// State of a shared game, as sent by the backend.
class SessionState {
  SessionState.fromJson(Map<String, dynamic> json)
    : code = json['code'] as String,
      language = Language.byCode(json['language'] as String?) ?? Language.pl,
      version = json['version'] as int,
      finished = json['finished'] as bool,
      names = [
        for (final player in json['players'] as List) player['name'] as String,
      ],
      points = [
        for (final player in json['players'] as List) player['points'] as int,
      ],
      moves = [
        for (final move in json['moves'] as List)
          Move.fromJson(move as Map<String, dynamic>),
      ];

  final String code;
  final Language language;
  final int version;
  final bool finished;
  final List<String> names;
  final List<int> points;
  final List<Move> moves;
}
