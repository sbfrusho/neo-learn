class QuizModel{
  final int? id;
  final String subjectId;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;
  final String difficulty;
  final DateTime createdAt;

  QuizModel({
    this.id,
    required this.subjectId,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
    required this.difficulty,
    required this.createdAt,
});

  Map<String, dynamic> toMap() {
    return{
      'id' : id,
      'subjectId' : subjectId,
      'question' : question,
      'options' : options,
      'correctAnswerIndex' : correctAnswerIndex,
      'explanation' : explanation,
      'difficulty' : difficulty,
      'createdAt' : createdAt,
    };
  }

  factory QuizModel.fromMap(Map<String, dynamic> map) {
    return QuizModel(
      id : map['id']?.toInt(),
      subjectId: map['subjectId'] ?? '',
      options: map['options']?.split('|||') ?? [],
      question: map['question'] ?? '',
      correctAnswerIndex: map['correctAnswerIndex'] ?? '',
      explanation: map['explanation'] ?? '',
      difficulty: map['difficulty'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
    );
  }
}