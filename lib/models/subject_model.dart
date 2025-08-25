class SubjectModel {
  final int? id;
  final String title;

  SubjectModel({this.id, required this.title});

  Map<String, dynamic> toMap() => {'id': id, 'title': title};
  factory SubjectModel.fromMap(Map<String, dynamic> m) => SubjectModel(id: m['id'] as int?, title: m['title'] as String);
}
