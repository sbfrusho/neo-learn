class ProgressModel {
  final int? id;
  final int subjectId;
  final int totalFlashcards;
  final int reviewedFlashcards;
  final int totalQuizzes;
  final int correctAnswers;

  ProgressModel({
    this.id,
    required this.subjectId,
    required this.totalFlashcards,
    required this.reviewedFlashcards,
    required this.totalQuizzes,
    required this.correctAnswers,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'subject_id': subjectId,
    'total_flashcards': totalFlashcards,
    'reviewed_flashcards': reviewedFlashcards,
    'total_quizzes': totalQuizzes,
    'correct_answers': correctAnswers,
  };

  factory ProgressModel.fromMap(Map<String, dynamic> m) => ProgressModel(
    id: m['id'] as int?,
    subjectId: m['subject_id'] as int,
    totalFlashcards: m['total_flashcards'] as int,
    reviewedFlashcards: m['reviewed_flashcards'] as int,
    totalQuizzes: m['total_quizzes'] as int,
    correctAnswers: m['correct_answers'] as int,
  );
}
