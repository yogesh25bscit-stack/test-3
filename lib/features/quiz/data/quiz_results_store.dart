class QuizAttempt {
  final int score;
  final int total;
  final DateTime completedAt;

  const QuizAttempt({
    required this.score,
    required this.total,
    required this.completedAt,
  });

  int get percentage => total == 0 ? 0 : ((score / total) * 100).round();
}

class QuizResultsStore {
  QuizResultsStore._();

  static final QuizResultsStore instance = QuizResultsStore._();

  final List<QuizAttempt> history = [];

  void saveAttempt(int score, int total) {
    history.insert(
      0,
      QuizAttempt(
        score: score,
        total: total,
        completedAt: DateTime.now(),
      ),
    );
  }
}
