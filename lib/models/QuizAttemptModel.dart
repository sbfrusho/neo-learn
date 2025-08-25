class QuizAttemptModel {
  final int? id;
  final String quizId;
  final int selectedAnswer;
  final bool isCorrect;
  final int timeSpent; // in seconds
  final DateTime attemptedAt;

  QuizAttemptModel({
    this.id,
    required this.quizId,
    required this.selectedAnswer,
    required this.isCorrect,
    required this.timeSpent,
    required this.attemptedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'quizId': quizId,
      'selectedAnswer': selectedAnswer,
      'isCorrect': isCorrect ? 1 : 0,
      'timeSpent': timeSpent,
      'attemptedAt': attemptedAt.millisecondsSinceEpoch,
    };
  }

  factory QuizAttemptModel.fromMap(Map<String, dynamic> map) {
    return QuizAttemptModel(
      id: map['id']?.toInt(),
      quizId: map['quizId'] ?? '',
      selectedAnswer: map['selectedAnswer']?.toInt() ?? 0,
      isCorrect: map['isCorrect'] == 1,
      timeSpent: map['timeSpent']?.toInt() ?? 0,
      attemptedAt: DateTime.fromMillisecondsSinceEpoch(map['attemptedAt']),
    );
  }
}
