import 'package:uuid/uuid.dart';

class Move {
  Move({String? id, required this.player, required this.points, this.word = ''})
    : id = id ?? newId();

  Move.fromJson(Map<String, dynamic> json)
    : id = json['id'] as String,
      player = json['player'] as int,
      points = json['points'] as int,
      word = json['word'] as String;

  static String newId() => const Uuid().v4();

  final String id;

  /// 1-based player number.
  final int player;
  final int points;
  final String word;

  String get description =>
      '+$points${word.isEmpty ? '' : ' (${word.toUpperCase()})'}';

  Map<String, dynamic> toJson() => {
    'id': id,
    'player': player,
    'points': points,
    'word': word,
  };
}
