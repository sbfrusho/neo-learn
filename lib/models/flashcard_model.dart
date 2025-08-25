class FlashcardModel {
  final int? id;
  final String subjectId;
  final String front;
  final String back;
  final String difficulty;
  final DateTime createdAt;
  final DateTime? lastReviewed;
  final int? reviewCount;
  final double? confidence;

  FlashcardModel({
    this.id,
    required this.subjectId,
    required this.front,
    required this.back,
    required this.difficulty,
    required this.createdAt,
    this.lastReviewed,
    this.reviewCount,
    this.confidence,
  });

  Map<String, dynamic> toMap() {
    return {
      'id' : id,
      'subjectId' : subjectId,
      'front' : front,
      'back' : back,
      'difficulty' : difficulty,
      'createdAt' : createdAt,
      'lastReviewed' : lastReviewed,
      'reviewCount' : reviewCount,
      'confidence' : confidence,
    };
  }

  factory FlashcardModel.fromMap(Map<String, dynamic> map) {
    return FlashcardModel(
      id: map['id']?.toInt(),
      subjectId: map['subjectId'] ?? '',
      front: map['front'] ?? '',
      back: map['back'] ?? '',
      difficulty: map['difficulty'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      lastReviewed: map['lastReviewed'] != null ? DateTime.fromMillisecondsSinceEpoch(map['lastReviewed']) : null,
      reviewCount: map['reviewCount']?.toint() ?? 0,
      confidence: map['confidence']?.toDouble() ?? 0.0,
    );
  }

  FlashcardModel copyWith({
     int? id,
     String? subjectId,
     String? front,
     String? back,
     String? difficulty,
     DateTime? createdAt,
     DateTime? lastReviewed,
     int? reviewCount,
     double? confidence,
}){
    return FlashcardModel(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      front: front ?? this.front,
      back: back ?? this.back,
      difficulty: difficulty ?? this.difficulty,
      createdAt: createdAt ?? this.createdAt,
      lastReviewed: lastReviewed ?? this.lastReviewed,
      reviewCount: reviewCount ?? this.reviewCount,
      confidence: confidence ?? this.confidence,
    );
  }

}