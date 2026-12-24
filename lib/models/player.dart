class Player {
  const Player(this.number, this.name, this.points);

  /// 1-based.
  final int number;
  final String name;
  final int points;

  /// Players ordered from the best score.
  static List<Player> ranking(List<String> names, List<int> points) =>
      [
        for (var i = 0; i < names.length; i++)
          Player(i + 1, names[i], points[i]),
      ]..sort((a, b) {
        final byPoints = b.points.compareTo(a.points);
        return byPoints != 0 ? byPoints : a.number.compareTo(b.number);
      });
}
