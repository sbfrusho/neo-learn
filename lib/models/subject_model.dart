class SubjectModel {
  final String id;
  final String name;
  final String description;
  final String color;
  final DateTime createdAt;
  final DateTime lastStudied;
  final int totalFlashcards;
  final int totalQuizzes;
  final double progress;

  SubjectModel({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
    required this.createdAt,
    required this.lastStudied,
    this.totalFlashcards = 0,
    this.totalQuizzes = 0,
    this.progress = 0.0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'color': color,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'lastStudied': lastStudied.millisecondsSinceEpoch,
      'totalFlashcards': totalFlashcards,
      'totalQuizzes': totalQuizzes,
      'progress': progress,
    };
  }

  factory SubjectModel.fromMap(Map<String, dynamic> map) {
    return SubjectModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      color: map['color'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      lastStudied: DateTime.fromMillisecondsSinceEpoch(map['lastStudied']),
      totalFlashcards: map['totalFlashcards']?.toInt() ?? 0,
      totalQuizzes: map['totalQuizzes']?.toInt() ?? 0,
      progress: map['progress']?.toDouble() ?? 0.0,
    );
  }
}