class StatsModel {
  final String difficulty;
  final int allAnswers;
  final int wrongAnswers;
  final int correctAnswers;
  StatsModel(
      {required this.allAnswers,
      required this.correctAnswers,
      required this.wrongAnswers,
      required this.difficulty});
}
