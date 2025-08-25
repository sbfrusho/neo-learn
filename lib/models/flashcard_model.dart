import 'dart:convert';

class FlashcardModel {
  final int? id;
  final int subjectId;
  final String question;
  final String answer;
  final DateTime createdAt;
  final int ease; // 1-5

  FlashcardModel({
    this.id,
    required this.subjectId,
    required this.question,
    required this.answer,
    required this.createdAt,
    this.ease = 3,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'subject_id': subjectId,
    'question': question,
    'answer': answer,
    'created_at': createdAt.millisecondsSinceEpoch,
    'ease': ease,
  };

  factory FlashcardModel.fromMap(Map<String, dynamic> m) => FlashcardModel(
    id: m['id'] as int?,
    subjectId: m['subject_id'] as int,
    question: m['question'] as String,
    answer: m['answer'] as String,
    createdAt: DateTime.fromMillisecondsSinceEpoch(m['created_at'] as int),
    ease: m['ease'] as int,
  );

  String toJson() => jsonEncode(toMap());
  factory FlashcardModel.fromJson(String s) => FlashcardModel.fromMap(jsonDecode(s));
}
