class QuizModel {
  final int? id;
  final int subjectId;
  final String question;
  final List<String> options;
  final int correctIndex;
  final DateTime createdAt;

  QuizModel({
    this.id,
    required this.subjectId,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'subject_id': subjectId,
    'question': question,
    'options': options,
    'correct_index': correctIndex,
    'created_at': createdAt.millisecondsSinceEpoch,
  };

  factory QuizModel.fromMap(Map<String, dynamic> m) => QuizModel(
    id: m['id'] as int?,
    subjectId: m['subject_id'] as int,
    question: m['question'] as String,
    options: (m['options'] as List).map((e) => e.toString()).toList(),
    correctIndex: m['correct_index'] as int,
    createdAt: DateTime.fromMillisecondsSinceEpoch(m['created_at'] as int),
  );
}
